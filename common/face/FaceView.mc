import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

// 時と分を2段に並べる文字盤の土台。違うところは、各文字盤の Face.View が上書きする。
//
// 画面の復帰と、ほかの画面からの戻りを待たせないように、onUpdateでは画像を置くだけにする。
// 重い用意は、分が変わったときに onMinute と paintDigits で済ませる。眠っている間もそうする。
//
// 数字は、分が変わるたびに _digits へ1枚の絵として作っておく。色と白を置き、数字の形に穴の
// 開いた黒い板を4枚重ねる。板の画像と置き場所は tools/make_faces.py が書き出す
class FaceView extends WatchUi.WatchFace {

    protected const CENTER = 195;

    protected const HOUR = 0;
    protected const MINUTE = 1;

    // 太さの設定ごとの、時と分の太さ。DigitSettings.Weight の順。0が細字、1が中字、2が太字
    private const WEIGHTS = [[0, 0], [1, 1], [2, 2], [2, 0]] as Array<Array<Number>>;

    private const LAYOUTS = 9; // 数字の並べ方の数の上限。Digits.block は、ない番号には最後の並べ方を返す
    private const SKEW = 0.21256; // 12度。tools/make_digits.py と同じ
    protected var _shape as Number = DigitSettings.STANDARD;
    protected var _slant as Number = DigitSettings.SLANTED;
    protected var _size as Number = -1;
    protected var _weight as Number = -1;
    protected var _palette as Number = DigitSettings.ORIGINAL;
    protected var _dx as Number = 0; // 数字全体を画面の中央からずらす量
    protected var _dy as Number = 0;
    protected var _asleep as Boolean = false;

    private var _isRetrying as Boolean = false;
    private var _minute as Number = -1; // 用意が済んでいる時刻。0時からの分
    // 2桁の数字の、画像とその中での左端のずれ
    protected var _hourPair as Array<[BitmapType, Number]> = [];
    protected var _minutePair as Array<[BitmapType, Number]> = [];

    protected var _layout as Number = 0; // 数字の並べ方の番号。Digits.cells などに渡す
    private var _cells as Array<Number> = [];
    private var _blits as Array<Array<Number>> = [];
    protected var _block as Array<Number> = [0, 0, 0, 0]; // 4つの数字を覆う範囲の、左上と大きさ
    protected var _digits as BufferedBitmap?; // その範囲の、今の分の絵

    protected var _data as FaceData = new FaceData(); // 心拍数、歩数、日付、電池

    function initialize() {
        WatchFace.initialize();
    }

    // ---- 文字盤ごとに上書きするもの ----

    // 分が変わったとき。設定が変わったときも、newHourを真にして呼ぶ
    protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
    }

    // 数字の色を敷く。画面の座標に (dx, dy) を足した所に描く。1分に1度だけ呼ぶ
    protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
    }

    protected function drawBack(dc as Dc) as Void {
    }

    protected function drawFront(dc as Dc) as Void {
    }

    // 常時表示で、数字の輪郭に足すもの。焼き付きを防ぐため、(dx, dy) だけずらして描く
    protected function drawAsleepMore(dc as Dc, dx as Number, dy as Number) as Void {
    }

    // 今の時刻。試し用のビルドだけが差し替える
    protected function clockTime() as ClockTime {
        return System.getClockTime();
    }

    // 段ごとの、数字の画像。段によって数字の大きさが違う文字盤だけが上書きする
    protected function imageOf(row as Number, index as Number) as ResourceId {
        return Digits.digit(index);
    }

    // 段ごとの、1文字の幅と高さ、続けて4つの数字の左上
    protected function cellsOf(row as Number) as Array<Number> {
        return _cells;
    }

    // 分が変わるのを待たずに、次の更新で用意し直す
    protected function invalidate() as Void {
        _minute = -1;
    }

    // ---- 画面の流れ ----

    // 設定の画面から戻ったときも、ここを通る。設定が同じなら画像はそのまま使う
    function onShow() as Void {
        var shape = DigitSettings.shape();
        var slant = DigitSettings.slant();
        var size = DigitSettings.size();
        var weight = DigitSettings.weight();
        var palette = DigitSettings.palette();
        if (shape != _shape || slant != _slant || size != _size || weight != _weight ||
            palette != _palette) {
            _shape = shape;
            _slant = slant;
            _size = size;
            _weight = weight;
            _palette = palette;
            _layout = (shape == DigitSettings.NAGARE ? slants() : Digits.HAS_SLANTS ? slant : 0) * 3 + size;
            _cells = Digits.cells(_layout);
            _blits = Digits.blits(_layout);
            _block = Digits.block(_layout);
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
        try {
            drawScreen(dc, clockTime());
            _isRetrying = false;
        } catch (e) {
            if (!(e instanceof Graphics.OutOfGraphicsMemoryException)) {
                throw e;
            }
            // 画像用のメモリーに空きがない。持っている画像を手放して、1度だけやり直す
            dc.clearClip();
            _hourPair = [];
            _minutePair = [];
            _minute = -1;
            if (!_isRetrying) {
                _isRetrying = true;
                WatchUi.requestUpdate();
            }
        }
    }

    private function drawScreen(dc as Dc, clock as ClockTime) as Void {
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
        _data.onMinute();
        var newHour = _minute < 0 || minute / 60 != _minute / 60;
        _minute = minute;
        loadDigits(shownHour(clock.hour), clock.min, newHour);
        onMinute(clock.hour, clock.min, newHour);
        paintDigits();
    }

    // 今の分の数字の画像を読む
    protected function loadDigits(hour as Number, minute as Number, newHour as Boolean) as Void {
        if (newHour) {
            _hourPair = loadPair(HOUR, false, hour);
        }
        _minutePair = loadPair(MINUTE, false, minute);
    }

    // 今の分の数字を _digits に作る
    protected function paintDigits() as Void {
        if (_digits == null) {
            _digits = newBlock();
        }
        var dc = (_digits as BufferedBitmap).getDc();
        var dx = -_block[0];
        var dy = -_block[1];
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();
        drawColor(dc, dx, dy);
        if (!Digits.MINUTE_COLORED) {
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_WHITE);
            fill(dc, Digits.minuteArea(_layout));
        }
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        var outside = Digits.outside(_layout);
        for (var i = 0; i < outside.size(); i++) {
            fill(dc, outside[i]);
        }
        drawPlain(dc, dx, dy, null);
    }

    // どの大きさや形の数字でも入る絵。設定のたびに大きさを変えて作り直すと、
    // 画像用のメモリーが細切れになり、やがて足りなくなる
    protected function newBlock() as BufferedBitmap {
        var width = 0;
        var height = 0;
        for (var i = 0; i < LAYOUTS; i++) {
            var block = Digits.block(i);
            width = block[2] > width ? block[2] : width;
            height = block[3] > height ? block[3] : height;
        }
        return Graphics.createBufferedBitmap({:width => width, :height => height}).get() as BufferedBitmap;
    }

    // xとyを交互に並べた多角形を塗る
    private function fill(dc as Dc, flat as Array<Number>) as Void {
        var points = [] as Array<[Numeric, Numeric]>;
        for (var i = 0; i < flat.size(); i += 2) {
            points.add([flat[i], flat[i + 1]]);
        }
        dc.fillPolygon(points);
    }

    // 作っておいた絵の、数字のある所だけを写す
    protected function drawDigits(dc as Dc) as Void {
        for (var i = 0; i < _blits.size(); i++) {
            var part = _blits[i];
            dc.setClip(part[0] + _dx, part[1] + _dy, part[2], part[3]);
            dc.drawBitmap(_block[0] + _dx, _block[1] + _dy, _digits as BufferedBitmap);
        }
        dc.clearClip();
    }

    // 用意した4つの数字の画像を置く。tintを渡すと、その色にする
    protected function drawPlain(dc as Dc, dx as Number, dy as Number, tint as Number?) as Void {
        drawPair(dc, HOUR, _hourPair, dx, dy, tint);
        drawPair(dc, MINUTE, _minutePair, dx, dy, tint);
    }

    // 常時表示。焼き付きを防ぐため、灰色の輪郭だけを毎分少しずらして描く
    private function drawAsleep(dc as Dc, clock as ClockTime) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        var angle = clock.min * 2.4; // 毎分およそ138度。続けて近い場所に来ない
        var dx = Math.round(4 * Math.sin(angle)).toNumber();
        var dy = Math.round(4 * Math.cos(angle)).toNumber();
        drawPair(dc, HOUR, loadPair(HOUR, true, shownHour(clock.hour)), dx, dy, null);
        drawPair(dc, MINUTE, loadPair(MINUTE, true, clock.min), dx, dy, null);
        drawAsleepMore(dc, dx, dy);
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

    // 0が細字、1が中字、2が太字
    protected function weightOf(row as Number) as Number {
        return WEIGHTS[_weight][row];
    }

    protected function isHourBold() as Boolean {
        return weightOf(HOUR) == 2;
    }

    // 今の数字の傾き。横へ1画素進むごとに上がる量。ナガレは0とみなす
    protected function skew() as Float {
        var slant = Digits.HAS_SLANTS ? _slant : Digits.SLANT;
        return slant == DigitSettings.SLANTED && _shape != DigitSettings.NAGARE ? SKEW : 0.0;
    }

    // 選べる傾きの数
    private function slants() as Number {
        return Digits.HAS_SLANTS ? 2 : 1;
    }

    // rowはHOURかMINUTE、lineは常時表示の輪郭
    protected function loadPair(row as Number, line as Boolean,
                                value as Number) as Array<[BitmapType, Number]> {
        var slant = Digits.HAS_SLANTS && _shape != DigitSettings.NAGARE ? _slant : 0;
        var first = (((_shape * slants() + slant) * 3 + _size) * 3 + weightOf(row))
            * (10 / Digits.PLATES + 10 / Digits.LINES);
        return [loadDigit(row, first, line, value / 10), loadDigit(row, first, line, value % 10)];
    }

    private function loadDigit(row as Number, first as Number, line as Boolean,
                               digit as Number) as [BitmapType, Number] {
        var count = line ? Digits.LINES : Digits.PLATES;
        var index = first + (line ? 10 / Digits.PLATES : 0) + digit / count;
        return [WatchUi.loadResource(imageOf(row, index)) as BitmapType, digit % count * cellsOf(row)[0]];
    }

    // 1つの画像に数字が並んでいるので、1文字分だけを見せる
    protected function drawPair(dc as Dc, row as Number, pair as Array<[BitmapType, Number]>,
                                dx as Number, dy as Number, tint as Number?) as Void {
        var cells = cellsOf(row);
        for (var column = 0; column < 2; column++) {
            var at = 2 + (row * 2 + column) * 2;
            var x = cells[at] + dx + rowShift(row);
            var y = cells[at + 1] + dy;
            dc.setClip(x, y, cells[0], cells[1]);
            if (tint == null) {
                dc.drawBitmap(x - pair[column][1], y, pair[column][0]);
            } else {
                dc.drawBitmap2(x - pair[column][1], y, pair[column][0], {:tintColor => tint as Number});
            }
        }
        dc.clearClip();
    }

    // 段ごとに横へずらす量。段をずらして並べる文字盤だけが上書きする
    protected function rowShift(row as Number) as Number {
        return 0;
    }

    // ---- 心拍数、歩数、日付、電池、天気 ----

    // 数字の上と下の行を、左右へずらす量。傾いた数字では、上の行は右の端、下の行は左の端が
    // 数字に触れるので、長い行は反対側へ寄せる
    protected function upperShift(dc as Dc) as Number {
        return -rowShiftAt(dc, DataSettings.UPPER);
    }

    protected function lowerShift(dc as Dc) as Number {
        return rowShiftAt(dc, DataSettings.LOWER);
    }

    private function rowShiftAt(dc as Dc, place as Number) as Number {
        var items = _data.itemsAt(place);
        var isLong = items.size() > 0 && items[0] == DataSettings.WEATHER;
        return skew() > 0 && isLong && _data.rowWidth(dc, place) <= 172 ? 8 : 0;
    }

    // 左右の項目は高さsideYに、2つ並べるときはpairYを中心に置く。出さない設定のものは描かれない
    protected function drawData(dc as Dc, sideY as Number, pairY as Number, color as Number) as Void {
        drawSideData(dc, DataSettings.LEFT, 46, 50, sideY, pairY, color);
        drawSideData(dc, DataSettings.RIGHT, 344, 340, sideY, pairY, color);
        drawDataRows(dc, color);
    }

    // 2つ並べるときは、外周に届かないよう内側に寄せる
    protected function drawSideData(dc as Dc, place as Number, x as Number, pairX as Number, y as Number,
                                  pairY as Number, color as Number) as Void {
        _data.drawSide(dc, place, _data.itemsAt(place).size() > 1 ? pairX : x, y, pairY, color,
                       Graphics.COLOR_WHITE);
    }

    protected function drawDataRows(dc as Dc, color as Number) as Void {
        var space = Digits.DATA_DISTANCES[_layout];
        _data.drawRow(dc, DataSettings.UPPER, CENTER + _dx + upperShift(dc), CENTER + _dy - space, color,
                      Graphics.COLOR_WHITE, 2 * CENTER);
        _data.drawRow(dc, DataSettings.LOWER, CENTER + _dx + lowerShift(dc), CENTER + _dy + space, color,
                      Graphics.COLOR_WHITE, 2 * CENTER);
    }
}
