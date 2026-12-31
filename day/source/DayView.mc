import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

// 画面の復帰と、ほかの画面からの戻りを待たせないように、onUpdateでは画像を置くだけにする。
// 時計は線の端を整数の座標に丸めるので、斜めの線が要る目盛りも画像で持つ。
class DayView extends WatchUi.WatchFace {

    private const CENTER = 195;
    // 傾けるときに、右へ1画素進むごとに上がる量。tan(12度)
    private const SLANT_SKEW = 0.21256;
    // 傾いた分の数字を描くときの、縦の帯の数。帯の中での傾きが、時と分のすき間に収まる
    private const SLANT_STRIPS = 5;
    private const PAD = 1; // 画像の1文字の周りの余白

    // 大きさ(小、中、大)ごとの寸法。数字の幅と高さは tools/make_digits.py と同じにする
    private const WIDTHS = [68, 84, 96];
    private const HEIGHTS = [81, 100, 114];
    private const GAPS = [6, 8, 8];
    private const SKY_HEIGHTS = [89, 110, 125]; // グラデーションの上の端から画面の中央まで
    private const SKY_LEAD = 20; // その上に足してある行数
    private const HEART_X = [63, 63, 56];
    private const STEPS_X = [328, 328, 336];

    private const TICKS_PER_HOUR = 4;
    private const TICK_MIDDLE = 185; // 目盛りの中ほどの半径
    private const DATA_INTERVAL = 900; // 心拍数と歩数を調べ直す間隔(ミリ秒)

    private const HOUR = 0;
    private const MINUTE = 1;
    // 太さの設定ごとの、時と分の太さ。DigitSettings.Weight の順
    private const WEIGHTS = [
        [Digits.LIGHT, Digits.LIGHT],
        [Digits.REGULAR, Digits.REGULAR],
        [Digits.BOLD, Digits.BOLD],
        [Digits.BOLD, Digits.LIGHT]
    ] as Array<Array<Digits.Weight>>;

    private var _shape as Number = DigitSettings.STANDARD;
    private var _skew as Float = SLANT_SKEW;
    private var _palette as Number = DigitSettings.ORIGINAL;
    private var _size as Number = DigitSettings.MEDIUM;
    private var _weight as Number = DigitSettings.BOLD_LIGHT;
    private var _asleep as Boolean = false;
    private var _heart as BitmapType?;
    private var _steps as BitmapType?;
    private var _dataFont as FontType = Graphics.FONT_XTINY;

    // 今の分の表示に使うもの。分が変わったときに作る
    private var _minute as Number = -1; // 0時からの分
    private var _hourPair as Array<[BitmapType, Number]> = [];
    private var _minutePair as Array<[BitmapType, Number]> = [];
    private var _skyImage as BitmapType?;
    private var _sky as Number = -1;
    private var _dotX as Number = 0;
    private var _dotY as Number = 0;

    // 外周の目盛り。[画像, x, y, 見せる範囲の上端, その高さ] の並び。全体を見せるなら高さは0
    private var _ring as Array<[BitmapType, Number, Number, Number, Number]> = [];
    private var _sun as [Float, Float] = [-1.0, -1.0];
    private var _sunHour as Number = -1; // 日の出入りを最後に調べた時

    private var _heartText as String = "";
    private var _stepsText as String = "";
    private var _dataTime as Number? = null; // 最後に調べた時刻

    function initialize() {
        WatchFace.initialize();
    }

    function onLayout(dc as Dc) as Void {
        _heart = WatchUi.loadResource(Rez.Drawables.Heart) as BitmapType;
        _steps = WatchUi.loadResource(Rez.Drawables.Steps) as BitmapType;
        var font = Graphics.getVectorFont({:face => "RobotoCondensedBold", :size => 23});
        if (font != null) {
            _dataFont = font;
        }
    }

    // 設定の画面から戻ったときも、ここを通る。設定が同じなら画像はそのまま使う
    function onShow() as Void {
        var shape = DigitSettings.shape();
        var skew = DigitSettings.slant() == DigitSettings.SLANTED ? SLANT_SKEW : 0.0;
        var palette = DigitSettings.palette();
        var size = DigitSettings.size();
        var weight = DigitSettings.weight();
        if (shape != _shape || skew != _skew || palette != _palette ||
            size != _size || weight != _weight) {
            _shape = shape;
            _skew = skew;
            _palette = palette;
            _size = size;
            _weight = weight;
            _minute = -1;
            _sky = -1;
        }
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
            drawAwake(dc);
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
        if (clock.hour != _sunHour) {
            _sunHour = clock.hour;
            var sun = Sun.times();
            if (sun[0] != _sun[0] || sun[1] != _sun[1]) {
                _sun = sun;
                loadRing();
            }
        }
        var now = minute / 60.0;
        // 標準の配色は時間帯で変わる。ほかは一日中同じ
        var sky = _palette == DigitSettings.ORIGINAL ? Sun.sky(now, _sun[0], _sun[1])
                                                     : Sun.SKY_COLORS.size() + _palette - 1;
        if (sky != _sky) {
            _sky = sky;
            _skyImage = WatchUi.loadResource(Digits.SKIES[_size][sky]) as BitmapType;
        }
        if (newHour) {
            _hourPair = loadPair(HOUR, false, shownHour(clock.hour));
        }
        _minutePair = loadPair(MINUTE, false, clock.min);
        var angle = angleOf(now);
        _dotX = Math.round(CENTER + Math.sin(angle) * 183).toNumber();
        _dotY = Math.round(CENTER - Math.cos(angle) * 183).toNumber();
    }

    private function drawAwake(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        drawRing(dc);

        // グラデーションを置き、数字の形に穴の開いた黒い板を重ねる
        for (var column = 0; column < 2; column++) {
            var x = digitLeft(column) - PAD;
            var y = digitTop(HOUR, column);
            dc.setClip(x, y, cellWidth(), cellHeight());
            dc.drawBitmap(x, CENTER - SKY_HEIGHTS[_size] - SKY_LEAD, _skyImage as BitmapType);
            drawDigit(dc, x, y, _hourPair[column]);
        }
        drawMinute(dc);
        dc.clearClip();

        dc.setAntiAlias(true);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(_dotX, _dotY, 7);
        updateData();
        var color = _palette == DigitSettings.ORIGINAL ? Sun.SKY_COLORS[_sky]
                                                       : Digits.PALETTE_COLORS[_palette - 1];
        drawData(dc, HEART_X[_size], _heart as BitmapType, _heartText, color);
        drawData(dc, STEPS_X[_size], _steps as BitmapType, _stepsText, color);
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
        dc.clearClip();
    }

    // 一日を1周で表す。正午が真上で、昼は長く明るい目盛り。
    // 左右それぞれ、日の出(日の入り)の高さより上を昼の画像、下を夜の画像にする
    private function loadRing() as Void {
        // 昼の最初の目盛りと最後の目盛りの、半目盛り外側で分ける
        var first = Math.ceil(_sun[0] * TICKS_PER_HOUR) - 0.5;
        var last = Math.ceil(_sun[1] * TICKS_PER_HOUR) - 0.5;
        var borders = [borderY((first / TICKS_PER_HOUR).toFloat()),
                       borderY((last / TICKS_PER_HOUR).toFloat())];
        _ring = [];
        for (var side = 0; side < 2; side++) {
            var border = borders[side];
            for (var i = 0; i < Digits.RING_BANDS.size(); i++) {
                var band = Digits.RING_BANDS[i];
                var top = band[0];
                var bottom = top + band[1];
                var x = band[2 + side];
                var split = top < border && border < bottom;
                if (top < border) {
                    _ring.add([ringImage(side, 0, i), x, top, top, split ? border - top : 0]);
                }
                if (border < bottom) {
                    _ring.add([ringImage(side, 1, i), x, top, split ? border : top,
                               split ? bottom - border : 0]);
                }
            }
        }
    }

    private function ringImage(side as Number, night as Number, band as Number) as BitmapType {
        return WatchUi.loadResource(Digits.RINGS[side * 2 + night][band]) as BitmapType;
    }

    private function borderY(hour as Float) as Number {
        return Math.round(CENTER - Math.cos(angleOf(hour)) * TICK_MIDDLE).toNumber();
    }

    private function drawRing(dc as Dc) as Void {
        for (var i = 0; i < _ring.size(); i++) {
            var part = _ring[i];
            if (part[4] > 0) {
                dc.setClip(0, part[3], 2 * CENTER, part[4]);
                dc.drawBitmap(part[1], part[2], part[0]);
                dc.clearClip();
            } else {
                dc.drawBitmap(part[1], part[2], part[0]);
            }
        }
    }

    private function angleOf(hour as Float) as Float {
        return ((hour - 12) * Math.PI / 12).toFloat();
    }

    private function shownHour(hour as Number) as Number {
        if (System.getDeviceSettings().is24Hour) {
            return hour;
        }
        return hour % 12 == 0 ? 12 : hour % 12;
    }

    // 2桁の数字の、画像とその中での左端のずれ。rowはHOURかMINUTE、lineは常時表示の輪郭
    private function loadPair(row as Number, line as Boolean, value as Number) as Array<[BitmapType, Number]> {
        var kind = line ? Digits.LINE : Digits.PLATE;
        var slant = _skew > 0 ? DigitSettings.SLANTED : DigitSettings.UPRIGHT;
        var images = Digits.images(_shape, slant, _size, WEIGHTS[_weight][row], kind);
        var count = Digits.PER_IMAGE[kind];
        return [loadDigit(images, count, value / 10), loadDigit(images, count, value % 10)];
    }

    private function loadDigit(images as Array<ResourceId>, count as Number,
                               digit as Number) as [BitmapType, Number] {
        return [WatchUi.loadResource(images[digit / count]) as BitmapType,
                digit % count * cellWidth()];
    }

    // 白い四角に黒い板を重ねる。傾いていると、板の四隅が時の数字にかかる。
    // 縦の帯に分け、帯ごとに上下を詰めて、時の数字を消さないようにする
    private function drawMinute(dc as Dc) as Void {
        var width = cellWidth();
        var height = cellHeight();
        var strips = _skew > 0 ? SLANT_STRIPS : 1;
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_WHITE);
        for (var column = 0; column < 2; column++) {
            var x = digitLeft(column) - PAD;
            var y = digitTop(MINUTE, column);
            for (var i = 0; i < strips; i++) {
                var left = width * i / strips;
                var right = width * (i + 1) / strips;
                // この帯で、数字の枠の上に空く行数
                var skip = Math.floor((width - right) * _skew).toNumber();
                dc.setClip(x + left, y + skip, right - left, height - skip);
                dc.clear();
                drawDigit(dc, x, y, _minutePair[column]);
            }
        }
    }

    // 画面を切り抜いたままにするので、呼んだ側で clearClip する
    private function drawPair(dc as Dc, row as Number, pair as Array<[BitmapType, Number]>,
                              dx as Number, dy as Number) as Void {
        for (var column = 0; column < 2; column++) {
            var x = digitLeft(column) - PAD + dx;
            var y = digitTop(row, column) + dy;
            dc.setClip(x, y, cellWidth(), cellHeight());
            drawDigit(dc, x, y, pair[column]);
        }
    }

    private function drawDigit(dc as Dc, x as Number, y as Number, digit as [BitmapType, Number]) as Void {
        dc.drawBitmap(x - digit[1], y, digit[0]);
    }

    private function digitLeft(column as Number) as Number {
        var half = GAPS[_size] / 2;
        return column == 0 ? CENTER - half - WIDTHS[_size] : CENTER + half;
    }

    // 傾いているので、右の桁は左の桁より上に来る
    private function digitTop(row as Number, column as Number) as Number {
        var half = GAPS[_size] / 2;
        var top = row == HOUR ? CENTER - half - HEIGHTS[_size] : CENTER + half;
        var right = digitLeft(column) + WIDTHS[_size];
        return Math.round(top - (right - CENTER) * _skew).toNumber() - PAD;
    }

    // 画像の中で1文字が占める幅と高さ
    private function cellWidth() as Number {
        return WIDTHS[_size] + 2 * PAD;
    }

    private function cellHeight() as Number {
        return HEIGHTS[_size] + Math.ceil(WIDTHS[_size] * _skew).toNumber() + 2 * PAD;
    }

    private function drawData(dc as Dc, x as Number, icon as BitmapType, text as String,
                              color as Number) as Void {
        dc.drawBitmap2(x - 12, 170, icon, {:tintColor => color});
        dc.drawText(x, 207, _dataFont, text,
                    Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    // 画面の切り替え中は続けて描かれることがあるので、毎回は調べない
    private function updateData() as Void {
        var now = System.getTimer();
        var last = _dataTime;
        if (last == null || now - last >= DATA_INTERVAL || now < last) {
            _dataTime = now;
            _heartText = heartRate();
            _stepsText = steps();
        }
    }

    private function heartRate() as String {
        var info = Activity.getActivityInfo();
        var rate = info == null ? null : info.currentHeartRate;
        return rate == null ? "--" : (rate as Number).toString();
    }

    private function steps() as String {
        var steps = ActivityMonitor.getInfo().steps;
        if (steps == null) {
            return "--";
        }
        if (steps < 1000) {
            return steps.toString();
        }
        return Lang.format("$1$,$2$", [steps / 1000, (steps % 1000).format("%03d")]);
    }
}
