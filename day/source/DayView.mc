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
    private const DATA_DISTANCES = [130, 140, 148]; // 画面の中央から、日付と電池の中心まで
    private const BRUSH_DATA_DISTANCES = [130, 140, 152];
    private const ROW_LIMITS = [390, 390, 164]; // 上と下の行が外周の目盛りに届かない幅
    private const BRUSH_STRIP = 4; // ナガレの時の数字に色を付ける帯の高さ

    private const TICKS_PER_HOUR = 4;
    private const TICK_MIDDLE = 185; // 目盛りの中ほどの半径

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
    private var _isRetrying as Boolean = false;
    private var _data as FaceData = new FaceData();

    // 今の分の表示に使うもの。分が変わったときに作る
    private var _minute as Number = -1; // 0時からの分
    private var _hourPair as Array<[BitmapType, Number]> = [];
    private var _minutePair as Array<[BitmapType, Number]> = [];
    private var _skyImage as BitmapType?;
    private var _brushHour as BufferedBitmap?; // ナガレの時の数字。色と、後ろの目盛りも描いてある
    private var _sky as Number = -1;
    private var _dotX as Number = 0;
    private var _dotY as Number = 0;

    // 外周の目盛り。[画像, x, y, 見せる範囲の上端, その高さ] の並び。全体を見せるなら高さは0
    private var _ring as Array<[BitmapType, Number, Number, Number, Number]> = [];
    private var _sun as [Float, Float] = [-1.0, -1.0];
    private var _sunHour as Number = -1; // 日の出入りを最後に調べた時

    function initialize() {
        WatchFace.initialize();
    }

    // 設定の画面から戻ったときも、ここを通る。設定が同じなら画像はそのまま使う
    function onShow() as Void {
        _data.reload();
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
            _skyImage = null;
            _hourPair = [];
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
        try {
            drawScreen(dc, System.getClockTime());
            _isRetrying = false;
        } catch (e) {
            if (!(e instanceof Graphics.OutOfGraphicsMemoryException)) {
                throw e;
            }
            // 画像用のメモリーに空きがない。持っている画像を手放して、1度だけやり直す
            dc.clearClip();
            _hourPair = [];
            _minutePair = [];
            _skyImage = null;
            _sky = -1;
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
            drawAwake(dc);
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
        var newSky = sky != _sky;
        _sky = sky;
        if (isBrush()) {
            if (newHour || newSky) {
                paintBrushHour(shownHour(clock.hour));
            }
        } else {
            if (newSky) {
                _skyImage = WatchUi.loadResource(Digits.SKIES[_size][sky]) as BitmapType;
            }
            if (newHour) {
                _hourPair = loadPair(HOUR, false, shownHour(clock.hour));
            }
        }
        _minutePair = loadPair(MINUTE, false, clock.min);
        var angle = angleOf(now);
        _dotX = Math.round(CENTER + Math.sin(angle) * 183).toNumber();
        _dotY = Math.round(CENTER - Math.cos(angle) * 183).toNumber();
    }

    private function drawAwake(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        drawRing(dc, 0, 0);

        if (isBrush()) {
            dc.drawBitmap(cellLeft(HOUR, 0), cellTop(HOUR, 1), _brushHour as BufferedBitmap);
            drawPair(dc, MINUTE, _minutePair, 0, 0);
        } else {
            drawHour(dc);
            drawMinute(dc);
        }
        dc.clearClip();

        dc.setAntiAlias(true);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(_dotX, _dotY, 7);
        var color = _palette == DigitSettings.ORIGINAL ? Sun.SKY_COLORS[_sky]
                                                       : Digits.PALETTE_COLORS[_palette - 1];
        var white = Graphics.COLOR_WHITE;
        _data.drawSide(dc, DataSettings.LEFT, HEART_X[_size], CENTER, CENTER, color, white);
        _data.drawSide(dc, DataSettings.RIGHT, STEPS_X[_size], CENTER, CENTER, color, white);
        var distance = (isBrush() ? BRUSH_DATA_DISTANCES : DATA_DISTANCES)[_size];
        var limit = ROW_LIMITS[_size];
        _data.drawRow(dc, DataSettings.UPPER, CENTER - rowShift(dc, DataSettings.UPPER), CENTER - distance, color,
                      white, limit);
        _data.drawRow(dc, DataSettings.LOWER, CENTER + rowShift(dc, DataSettings.LOWER), CENTER + distance, color,
                      white, limit);
    }

    // 傾いた数字では、天気の行の端が数字に触れるので、反対側へ寄せる
    private function rowShift(dc as Dc, place as Number) as Number {
        var items = _data.itemsAt(place);
        var isLong = items.size() > 0 && items[0] == DataSettings.WEATHER;
        return _skew > 0 && isLong && _data.rowWidth(dc, place) <= 172 ? 8 : 0;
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

    private function drawRing(dc as Dc, dx as Number, dy as Number) as Void {
        for (var i = 0; i < _ring.size(); i++) {
            var part = _ring[i];
            if (part[4] > 0) {
                dc.setClip(0, part[3] + dy, 2 * CENTER, part[4]);
                dc.drawBitmap(part[1] + dx, part[2] + dy, part[0]);
                dc.clearClip();
            } else {
                dc.drawBitmap(part[1] + dx, part[2] + dy, part[0]);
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

    // ナガレは、隣の字の枠と重なるので板を使えない。白い字を帯ごとの色で置く。
    // 帯の数だけ描くことになるので、時か色が変わったときに、後ろの目盛りごと1枚の絵にしておく
    private function paintBrushHour(hour as Number) as Void {
        var left = cellLeft(HOUR, 0);
        var top = cellTop(HOUR, 1);
        var height = cellTop(HOUR, 0) + cellHeight() - top;
        if (_brushHour == null) {
            // いちばん大きい数字に合わせる。大きさを変えて作り直すと、画像用のメモリーが細切れになり、やがて足りなくなる
            var at = Digits.BRUSH[DigitSettings.LARGE];
            _brushHour = Graphics.createBufferedBitmap({
                :width => at[4] + at[0] - at[2], :height => at[3] + at[1] - at[5]
            }).get() as BufferedBitmap;
        }
        var dc = (_brushHour as BufferedBitmap).getDc();
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        drawRing(dc, -left, -top);
        var pair = loadPair(HOUR, false, hour);
        var tens = pair[0];
        var ones = pair[1];
        var onesLeft = cellLeft(HOUR, 1) - left - ones[1];
        var tensTop = cellTop(HOUR, 0) - top;
        for (var row = 0; row < height; row += BRUSH_STRIP) {
            // 隣の字も同じ画像に並んでいるので、1文字ずつ見せる
            var tint = {:tintColor => skyColor((row + BRUSH_STRIP / 2.0) / (CENTER - top))};
            dc.setClip(0, row, cellWidth(), BRUSH_STRIP);
            dc.drawBitmap2(-tens[1], tensTop, tens[0], tint);
            dc.setClip(cellLeft(HOUR, 1) - left, row, cellWidth(), BRUSH_STRIP);
            dc.drawBitmap2(onesLeft, 0, ones[0], tint);
        }
        dc.clearClip();
    }

    // グラデーションの中の色。atは上の端が0、画面の中央が1
    private function skyColor(at as Float) as Number {
        var stops = Digits.SKY_STOPS[_sky];
        var t = at < 1 ? at * 2 : 2.0;
        var i = t < 1 ? 0 : 1;
        var color = 0;
        for (var shift = 16; shift >= 0; shift -= 8) {
            var a = (stops[i] >> shift) & 0xFF;
            var b = (stops[i + 1] >> shift) & 0xFF;
            color |= Math.round(a + (b - a) * (t - i)).toNumber() << shift;
        }
        return color;
    }

    // グラデーションを置き、数字の形に穴の開いた黒い板を重ねる
    private function drawHour(dc as Dc) as Void {
        for (var column = 0; column < 2; column++) {
            var x = cellLeft(HOUR, column);
            var y = cellTop(HOUR, column);
            dc.setClip(x, y, cellWidth(), cellHeight());
            dc.drawBitmap(x, CENTER - SKY_HEIGHTS[_size] - SKY_LEAD, _skyImage as BitmapType);
            drawDigit(dc, x, y, _hourPair[column]);
        }
    }

    // 白い四角に黒い板を重ねる。傾いていると、板の四隅が時の数字にかかる。
    // 縦の帯に分け、帯ごとに上下を詰めて、時の数字を消さないようにする
    private function drawMinute(dc as Dc) as Void {
        var width = cellWidth();
        var height = cellHeight();
        var strips = _skew > 0 ? SLANT_STRIPS : 1;
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_WHITE);
        for (var column = 0; column < 2; column++) {
            var x = cellLeft(MINUTE, column);
            var y = cellTop(MINUTE, column);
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
            var x = cellLeft(row, column) + dx;
            var y = cellTop(row, column) + dy;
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

    private function isBrush() as Boolean {
        return _shape == DigitSettings.NAGARE;
    }

    // 1文字の画像を置く左上
    private function cellLeft(row as Number, column as Number) as Number {
        return isBrush() ? Digits.BRUSH[_size][2 + (row * 2 + column) * 2] : digitLeft(column) - PAD;
    }

    private function cellTop(row as Number, column as Number) as Number {
        return isBrush() ? Digits.BRUSH[_size][3 + (row * 2 + column) * 2] : digitTop(row, column);
    }

    // 画像の中で1文字が占める幅と高さ
    private function cellWidth() as Number {
        if (isBrush()) {
            return Digits.BRUSH[_size][0];
        }
        return WIDTHS[_size] + 2 * PAD;
    }

    private function cellHeight() as Number {
        if (isBrush()) {
            return Digits.BRUSH[_size][1];
        }
        return HEIGHTS[_size] + Math.ceil(WIDTHS[_size] * _skew).toNumber() + 2 * PAD;
    }
}
