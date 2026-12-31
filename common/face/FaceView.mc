import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

// 時と分を2段に並べる文字盤の土台。違うところは、各文字盤の Face.View が上書きする。
//
// 画面の復帰と、ほかの画面からの戻りを待たせないように、onUpdateでは画像を置くだけにする。
// 重い用意は、分が変わったときに onMinute で済ませる。眠っている間もそうする。
class FaceView extends WatchUi.WatchFace {

    protected const CENTER = 195;
    private const PAD = 1; // 画像の1文字の周りの余白
    private const DATA_SPACE = 20; // 数字の端から、上下に置く値の中心まで

    protected const HOUR = 0;
    protected const MINUTE = 1;

    // 太さの設定ごとの、時と分の太さ。DigitSettings.Weight の順。0が細字、1が中字、2が太字
    private const WEIGHTS = [[0, 0], [1, 1], [2, 2], [2, 0]] as Array<Array<Number>>;

    protected var _size as Number = -1;
    protected var _weight as Number = -1;
    protected var _palette as Number = DigitSettings.ORIGINAL;
    protected var _dx as Number = 0; // 数字全体を画面の中央からずらす量
    protected var _dy as Number = 0;
    protected var _tint as Number? = null; // 白い数字を別の色で置くときの色
    private var _asleep as Boolean = false;

    private var _minute as Number = -1; // 用意が済んでいる時刻。0時からの分
    private var _hourPair as Array<BitmapType> = [];
    private var _minutePair as Array<BitmapType> = [];

    protected var _data as FaceData = new FaceData(); // 心拍数、歩数、日付、電池

    function initialize() {
        WatchFace.initialize();
    }

    // ---- 文字盤ごとに上書きするもの ----

    // 分が変わったとき。設定が変わったときも、newHourを真にして呼ぶ
    protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
    }

    // 色のついた数字の下に敷くもの。1桁ごとに、その範囲だけを描けるようにして呼ぶ
    protected function drawColor(dc as Dc) as Void {
    }

    protected function drawBack(dc as Dc) as Void {
    }

    protected function drawFront(dc as Dc) as Void {
    }

    // ---- 画面の流れ ----

    // 設定の画面から戻ったときも、ここを通る。設定が同じなら画像はそのまま使う
    function onShow() as Void {
        var size = DigitSettings.size();
        var weight = DigitSettings.weight();
        var palette = DigitSettings.palette();
        if (size != _size || weight != _weight || palette != _palette) {
            _size = size;
            _weight = weight;
            _palette = palette;
            _minute = -1;
        }
        _data.reload();
    }

    function onEnterSleep() as Void {
        _asleep = true;
        WatchUi.requestUpdate();
    }

    function onExitSleep() as Void {
        _asleep = false;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        var clock = System.getClockTime();
        Timing.begin();
        if (_asleep) {
            drawAsleep(dc, clock);
        }
        // 眠っている間も用意しておき、復帰したらすぐ出せるようにする
        prepare(clock);
        if (!_asleep) {
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
            dc.clear();
            drawBack(dc);
            drawDigits(dc);
            drawFront(dc);
            Timing.end(dc);
        }
    }

    private function prepare(clock as ClockTime) as Void {
        var minute = clock.hour * 60 + clock.min;
        if (minute == _minute) {
            return;
        }
        var newHour = _minute < 0 || minute / 60 != _minute / 60;
        _minute = minute;
        if (newHour) {
            _hourPair = loadPair(HOUR, false, shownHour(clock.hour));
        }
        _minutePair = loadPair(MINUTE, false, clock.min);
        onMinute(clock.hour, clock.min, newHour);
    }

    // 色を置き、数字の形に穴の開いた黒い板を重ねる。白い数字はそのまま置く。
    // 傾いた文字盤では上下の段の板が重なり合うので、板は両方の段の色を置いてから重ねる
    protected function drawDigits(dc as Dc) as Void {
        var width = Digits.WIDTHS[_size] + 2 * PAD;
        for (var column = 0; column < 2; column++) {
            var x = digitLeft(column) - PAD + _dx;
            var top = digitTop(HOUR, column) + _dy;
            var lower = digitTop(Digits.MINUTE_COLORED ? MINUTE : HOUR, column) + _dy;
            dc.setClip(x, top, width, lower + cellHeight() - top);
            drawColor(dc);
            dc.drawBitmap(x, top, _hourPair[column]);
            if (Digits.MINUTE_COLORED) {
                dc.drawBitmap(x, lower, _minutePair[column]);
                // 傾いていない文字盤では、段の間がどちらの板にも覆われない
                var bottom = top + cellHeight();
                if (bottom < lower) {
                    dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
                    dc.fillRectangle(x, bottom, width, lower - bottom);
                }
            }
        }
        dc.clearClip();
        if (!Digits.MINUTE_COLORED) {
            drawPair(dc, MINUTE, _minutePair, _dx, _dy);
        }
    }

    // 用意した数字を、板ではなく白い数字として両方の段に置く
    protected function drawPlain(dc as Dc) as Void {
        drawPair(dc, HOUR, _hourPair, _dx, _dy);
        drawPair(dc, MINUTE, _minutePair, _dx, _dy);
    }

    // 常時表示。焼き付きを防ぐため、灰色の輪郭だけを毎分少しずらして描く
    private function drawAsleep(dc as Dc, clock as ClockTime) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        var angle = clock.min * 2.4; // 毎分およそ138度。続けて近い場所に来ない
        var dx = Math.round(4 * Math.sin(angle)).toNumber();
        var dy = Math.round(4 * Math.cos(angle)).toNumber();
        drawPair(dc, HOUR, loadPair(HOUR, true, shownHour(clock.hour)), dx, dy);
        drawPair(dc, MINUTE, loadPair(MINUTE, true, clock.min), dx, dy);
    }

    // ---- 数字 ----

    protected function shownHour(hour as Number) as Number {
        if (System.getDeviceSettings().is24Hour) {
            return hour;
        }
        return hour % 12 == 0 ? 12 : hour % 12;
    }

    // 配色を選んでいればその色、選んでいなければ元の色
    protected function accent(original as Number) as Number {
        return pick(Digits.PALETTE_COLORS, original);
    }

    protected function pick(colors as Array<Number>, original as Number) as Number {
        return _palette == DigitSettings.ORIGINAL ? original : colors[_palette - 1];
    }

    protected function isHourBold() as Boolean {
        return WEIGHTS[_weight][HOUR] == 2;
    }

    // 2桁の数字の画像。rowはHOURかMINUTE、lineは常時表示の輪郭
    private function loadPair(row as Number, line as Boolean, value as Number) as Array<BitmapType> {
        var kind = line ? Digits.LINE_KIND : row == HOUR ? Digits.HOUR_KIND : Digits.MINUTE_KIND;
        var first = ((_size * 3 + WEIGHTS[_weight][row]) * Digits.KINDS + kind) * 10;
        return [WatchUi.loadResource(Digits.digit(first + value / 10)) as BitmapType,
                WatchUi.loadResource(Digits.digit(first + value % 10)) as BitmapType];
    }

    private function drawPair(dc as Dc, row as Number, pair as Array<BitmapType>,
                              dx as Number, dy as Number) as Void {
        for (var column = 0; column < 2; column++) {
            var x = digitLeft(column) - PAD + dx;
            var y = digitTop(row, column) + dy;
            if (_tint == null) {
                dc.drawBitmap(x, y, pair[column]);
            } else {
                dc.drawBitmap2(x, y, pair[column], {:tintColor => _tint as Number});
            }
        }
    }

    protected function digitLeft(column as Number) as Number {
        var half = Digits.GAPS[_size] / 2;
        return column == 0 ? CENTER - half - Digits.WIDTHS[_size] : CENTER + half;
    }

    // 傾いた文字盤では、右の桁は左の桁より上に来る。画像の余白の分も引いてある
    protected function digitTop(row as Number, column as Number) as Number {
        var half = Digits.ROW_GAPS[_size] / 2;
        var top = row == HOUR ? CENTER - half - Digits.HEIGHTS[_size] : CENTER + half;
        var right = digitLeft(column) + Digits.WIDTHS[_size];
        return Math.round(top - (right - CENTER) * Digits.SKEW).toNumber() - PAD;
    }

    protected function cellHeight() as Number {
        return Digits.HEIGHTS[_size] + Math.ceil(Digits.WIDTHS[_size] * Digits.SKEW).toNumber()
            + 2 * PAD;
    }

    // ---- 心拍数、歩数、日付、電池 ----

    // 心拍数は左、歩数は右、日付は数字の上、電池は数字の下に置く。出さない設定のものは描かれない
    protected function drawData(dc as Dc, sideY as Number, color as Number) as Void {
        _data.draw(dc, DataSettings.HEART, 46, sideY, color, Graphics.COLOR_WHITE);
        _data.draw(dc, DataSettings.STEPS, 344, sideY, color, Graphics.COLOR_WHITE);
        drawDateAndBattery(dc, color);
    }

    protected function drawDateAndBattery(dc as Dc, color as Number) as Void {
        // 傾いた文字盤では、値の幅の中でも数字の端の高さが変わる分だけ離す
        var space = Digits.ROW_GAPS[_size] / 2 + Digits.HEIGHTS[_size] + DATA_SPACE
            + Math.round(40 * Digits.SKEW).toNumber();
        _data.drawInline(dc, DataSettings.DATE, CENTER + _dx, CENTER + _dy - space, color,
                         Graphics.COLOR_WHITE);
        _data.drawInline(dc, DataSettings.BATTERY, CENTER + _dx, CENTER + _dy + space, color,
                         Graphics.COLOR_WHITE);
    }
}
