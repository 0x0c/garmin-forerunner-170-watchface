import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

// 今の天気を見せる文字盤の土台。天気の値、アイコン、目盛りも分が変わるまで動かないので、paintBack で
// 数字と同じ絵に描いておく。
// 心拍数と電池は、隠した値の場所があればそこに出す。残りの項目は、drawRows の行に並べる
class WeatherFaceView extends FaceView {
    protected const WHITE = Graphics.COLOR_WHITE;
    protected const HUMIDITY_COLOR = 0x7FD6FF;
    protected const RAIN_COLOR = 0x4DB4FF;
    protected const UV_COLOR = 0xFFD53A;
    protected const PLAIN_COLOR = 0xC9CED4;

    private const ASLEEP_ICON = 0x8D9298;
    private const ASLEEP_TEXT = 0xB5BABF;
    private const GAP = 5; // 横に並べるときの、アイコンと値の間
    private const ITEM_GAP = 12; // 横に並べるときの、項目の間
    private const STRIP_WIDTH = 32;
    private const STRIP_HEIGHT = 256; // 時の数字の高さと、上下の余白が入る高さ

    protected var _now as Now = new Now();
    protected var _asleepY as Number = 336; // 常時表示で、天気と気温を置く高さ
    protected var _valueFont as FontType;
    private var _uvFont as FontType;
    private var _asleepFont as FontType;
    private var _dataFont as FontType;
    private var _shownValues as Array<Boolean> = [];
    protected var _free as Array<[Number, Number]> = []; // 隠した値の場所
    private var _shownTime as [Number, Number] = [0, 0]; // 数字にする時と分
    private var _rows as Array<Array<Number>> = [];
    private var _backKey as Number = -1; // 絵に描いてある天気の版
    private var _strip as BufferedBitmap?; // 数字のグラデーションの帯
    private var _stripKey as Array<Number> = []; // 帯の高さと色

    function initialize(valueSize as Number) {
        _valueFont = font(valueSize);
        _uvFont = font(16);
        _asleepFont = font(26);
        _dataFont = font(23);
        FaceView.initialize();
    }

    protected function font(size as Number) as FontType {
        var font = Graphics.getVectorFont({:face => "RobotoCondensedBold", :size => size});
        return font == null ? Graphics.FONT_XTINY : font;
    }

    // 動かない絵を描く。描き始める前は黒い
    protected function paintBack(dc as Dc) as Void {
    }

    protected function clockTime() as ClockTime {
        return Sample.clock(System.getClockTime());
    }

    protected function loadSettings() as Void {
        FaceView.loadSettings();
        _backKey = -1;
        _shownValues = [];
        for (var i = 0; i < NowSettings.COUNT; i++) {
            _shownValues.add(NowSettings.isShown(i));
        }
    }

    // 数字の画像は5つずつ並んでいて大きい。画像用のメモリーが足りなくならないよう、読んで描いたら手放す
    protected function keepsImages() as Boolean {
        return false;
    }

    function onUpdate(dc as Dc) as Void {
        Sample.begin(self);
        FaceView.onUpdate(dc);
        Sample.end();
    }

    // 設定を読み直して、次の更新で描き直す。試し用のビルドだけが使う
    (:sample)
    function restart(asleep as Boolean) as Void {
        Trial.touch();
        onShow();
        invalidate();
        _asleep = asleep;
    }

    protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
        _now.refresh(hour, minute);
    }

    protected function frameUse() as FrameUse {
        return ALWAYS;
    }

    // 天気と設定が前のままなら、値やアイコンは描き直さない
    protected function isBackSame() as Boolean {
        return _backKey == _now.version;
    }

    protected function drawBack(dc as Dc) as Void {
        _backKey = _now.version;
        _free = [];
        dc.setAntiAlias(true);
        paintBack(dc);
    }

    // 数字の画像は5つずつ並んでいて大きい。画像用のメモリーが足りなくならないよう、先には読まず、
    // 1段ずつ読んで描き、すぐに手放す
    protected function loadDigits(hour as Number, minute as Number, newHour as Boolean) as Void {
        _shownTime = [hour, minute];
    }

    protected function drawPlain(dc as Dc, dx as Number, dy as Number, tint as Number?) as Void {
        drawPair(dc, HOUR, loadPair(HOUR, false, _shownTime[0]), dx, dy, tint);
        drawPair(dc, MINUTE, loadPair(MINUTE, false, _shownTime[1]), dx, dy, tint);
    }

    protected function isShown(value as Number) as Boolean {
        return _shownValues[value];
    }

    // ---- 色 ----

    // 数字のグラデーション。上から順。元の色では、今日の最高気温と最低気温の色をつなぐ
    protected function gradientColors() as Array<Number> {
        return _palette == DigitSettings.ORIGINAL ? TempColor.between(_now.high, _now.low)
                                                  : Digits.PALETTE_STOPS[_palette - 1];
    }

    // topからbottomまでを、横の線を並べて塗る。その外は、端の色を margin だけ延ばす
    protected function fillGradient(dc as Dc, x as Number, width as Number, top as Number, bottom as Number,
                                    margin as Number) as Void {
        // 色は天気か設定が変わるまで同じなので、縦の帯を1本だけ描いておき、横に並べる
        var height = bottom - top + 2 * margin;
        var colors = gradientColors();
        var key = [height, margin] as Array<Number>;
        key.addAll(colors);
        if (_strip == null) {
            _strip = Graphics.createBufferedBitmap({:width => STRIP_WIDTH, :height => STRIP_HEIGHT}).get()
                as BufferedBitmap;
        }
        var strip = _strip as BufferedBitmap;
        if (!isSame(key, _stripKey)) {
            _stripKey = key;
            var stripDc = strip.getDc();
            for (var y = 0; y < height; y++) {
                stripDc.setColor(Sun.mix(colors, (y - margin + 0.5) / (bottom - top)), Graphics.COLOR_TRANSPARENT);
                stripDc.fillRectangle(0, y, STRIP_WIDTH, 1);
            }
        }
        dc.setClip(x, top - margin, width, height);
        for (var left = x; left < x + width; left += STRIP_WIDTH) {
            dc.drawBitmap(left, top - margin, strip);
        }
        dc.clearClip();
    }

    protected function tempColor(celsius as Float?) as Number {
        return celsius == null ? TempColor.UNKNOWN : accent(TempColor.of(celsius));
    }

    protected function valueColor(value as Number) as Number {
        if (!_now.exists) {
            return TempColor.UNKNOWN;
        }
        switch (value) {
            case NowSettings.CONDITION: return WHITE;
            case NowSettings.TEMP: return tempColor(_now.temp);
            case NowSettings.FEELS: return tempColor(_now.feels);
            case NowSettings.HUMIDITY: return accent(HUMIDITY_COLOR);
            case NowSettings.RAIN: return accent(RAIN_COLOR);
            case NowSettings.UV: return accent(UV_COLOR);
            default: return accent(PLAIN_COLOR);
        }
    }

    // ---- 値とアイコン ----

    protected function write(dc as Dc, x as Numeric, y as Numeric, font as FontType, text as String,
                             color as Number, justify as Number) as Void {
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x, y, font, text, justify | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    protected function drawCentered(dc as Dc, image as BitmapType, x as Numeric, y as Numeric,
                                    color as Number) as Void {
        dc.drawBitmap2(Math.round(x - image.getWidth() / 2.0).toNumber(),
                       Math.round(y - image.getHeight() / 2.0).toNumber(), image, {:tintColor => color});
    }

    // 天気のアイコン。わからないときは「--」
    protected function drawCondition(dc as Dc, x as Numeric, y as Numeric, color as Number) as Void {
        if (_now.icon == WeatherSource.NO_ICON) {
            write(dc, x, y, _valueFont, "--", TempColor.UNKNOWN, Graphics.TEXT_JUSTIFY_CENTER);
            return;
        }
        drawCentered(dc, WatchUi.loadResource(conditionImage()) as BitmapType, x, y, color);
    }

    private function conditionImage() as ResourceId {
        switch (_now.icon) {
            case 0: return _now.isNight ? Rez.Drawables.BigMoon : Rez.Drawables.BigSun;
            case 1: return _now.isNight ? Rez.Drawables.BigPartlyNight : Rez.Drawables.BigPartly;
            case 2: return Rez.Drawables.BigCloud;
            case 3: return Rez.Drawables.BigRain;
            case 4: return Rez.Drawables.BigSnow;
            case 5: return Rez.Drawables.BigSleet;
            case 6: return Rez.Drawables.BigThunder;
            case 7: return Rez.Drawables.BigFog;
            default: return Rez.Drawables.BigWind;
        }
    }

    // 値のアイコンを、(x, y) を中心に置く
    protected function drawGlyph(dc as Dc, value as Number, x as Numeric, y as Numeric) as Void {
        var color = valueColor(value);
        if (value == NowSettings.UV) {
            write(dc, x, y, _uvFont, "UV", color, Graphics.TEXT_JUSTIFY_CENTER);
        } else if (value == NowSettings.WIND) {
            drawArrow(dc, x, y, color);
        } else {
            drawCentered(dc, WatchUi.loadResource(glyphImage(value)) as BitmapType, x, y, color);
        }
    }

    private function glyphImage(value as Number) as ResourceId {
        switch (value) {
            case NowSettings.TEMP: return Rez.Drawables.NowTemp;
            case NowSettings.FEELS: return Rez.Drawables.NowFeels;
            case NowSettings.HUMIDITY: return Rez.Drawables.NowHumidity;
            case NowSettings.RAIN: return Rez.Drawables.NowRain;
            default: return Rez.Drawables.NowPressure;
        }
    }

    // 風が吹いていく向きを指す矢印
    private function drawArrow(dc as Dc, x as Numeric, y as Numeric, color as Number) as Void {
        var bearing = _now.bearing;
        var angle = Math.toRadians((bearing == null ? 0 : bearing) + 180);
        var sin = Math.sin(angle) * 0.92;
        var cos = Math.cos(angle) * 0.92;
        var shape = [[0, -9.5], [6.8, 8], [0, 4.2], [-6.8, 8]];
        var points = [] as Array<[Numeric, Numeric]>;
        for (var i = 0; i < shape.size(); i++) {
            var px = shape[i][0];
            var py = shape[i][1];
            points.add([x + px * cos - py * sin, y + px * sin + py * cos]);
        }
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        dc.fillPolygon(points);
    }

    // アイコンと値を縦に step ずつ離して並べる。隠した値の場所は _free に残す
    protected function drawColumn(dc as Dc, values as Array<Number>, x as Number, y as Number,
                                  step as Number) as Void {
        for (var i = 0; i < values.size(); i++) {
            var at = y + i * step;
            if (isShown(values[i])) {
                drawGlyph(dc, values[i], x, at);
                write(dc, x + 12, at, _valueFont, _now.text(values[i]), WHITE, Graphics.TEXT_JUSTIFY_LEFT);
            } else {
                _free.add([x, at]);
            }
        }
    }

    // ---- 今日の最高気温と最低気温 ----

    // 心拍数などが同じ行を使うときは描かない
    protected function drawHighAndLow(dc as Dc, y as Number, font as FontType) as Void {
        planRows();
        if (_rows.size() > 0 || _now.high == null && _now.low == null) {
            return;
        }
        drawLimit(dc, 144, y, font, _now.high, -1);
        drawLimit(dc, 204, y, font, _now.low, 1);
    }

    // wayが-1なら上向き、1なら下向きの三角を付ける
    private function drawLimit(dc as Dc, x as Number, y as Number, font as FontType, celsius as Float?,
                               way as Number) as Void {
        dc.setColor(tempColor(celsius), Graphics.COLOR_TRANSPARENT);
        dc.fillPolygon([[x - 5, y - 4 * way], [x + 5, y - 4 * way], [x, y + 5 * way]]);
        write(dc, x + 8, y, font, _now.degrees(celsius), WHITE, Graphics.TEXT_JUSTIFY_LEFT);
    }

    // ---- 心拍数、歩数、日付、電池 ----

    // _free に置けないものを、心拍数と歩数、日付と電池の2行に分ける
    private function planRows() as Void {
        var places = _free.size();
        _rows = [];
        var first = [] as Array<Number>;
        var second = [] as Array<Number>;
        var hasHeart = _data.isShown(DataSettings.HEART);
        if (hasHeart && places < 1) {
            first.add(DataSettings.HEART);
        }
        if (_data.isShown(DataSettings.STEPS)) {
            first.add(DataSettings.STEPS);
        }
        if (_data.isShown(DataSettings.DATE)) {
            second.add(DataSettings.DATE);
        }
        if (_data.isShown(DataSettings.BATTERY) && places < (hasHeart ? 2 : 1)) {
            second.add(DataSettings.BATTERY);
        }
        if (first.size() > 0) {
            _rows.add(first);
        }
        if (second.size() > 0) {
            _rows.add(second);
        }
    }

    // 隠した値の場所に、心拍数と電池を置く
    protected function drawInFree(dc as Dc) as Void {
        var items = [DataSettings.HEART, DataSettings.BATTERY];
        var next = 0;
        for (var i = 0; i < items.size() && next < _free.size(); i++) {
            var image = _data.icon(items[i]);
            if (image != null) {
                var at = _free[next];
                next++;
                drawCentered(dc, image, at[0], at[1], dataColor());
                write(dc, at[0] + 14, at[1], _valueFont, _data.text(items[i]), WHITE,
                      Graphics.TEXT_JUSTIFY_LEFT);
            }
        }
    }

    // 1行ならyに、2行ならその上下に分けて置く
    protected function drawRows(dc as Dc, y as Number, upper as Number, lower as Number) as Void {
        for (var i = 0; i < _rows.size(); i++) {
            drawRow(dc, _rows[i], _rows.size() == 1 ? y : i == 0 ? upper : lower);
        }
    }

    private function drawRow(dc as Dc, items as Array<Number>, y as Number) as Void {
        var width = -ITEM_GAP;
        for (var i = 0; i < items.size(); i++) {
            var image = _data.icon(items[i]);
            if (image != null) {
                width += ITEM_GAP + image.getWidth() + GAP
                    + dc.getTextWidthInPixels(_data.text(items[i]), _dataFont);
            }
        }
        var x = CENTER - width / 2;
        for (var i = 0; i < items.size(); i++) {
            var image = _data.icon(items[i]);
            if (image == null) {
                continue;
            }
            var text = _data.text(items[i]);
            var textWidth = dc.getTextWidthInPixels(text, _dataFont);
            // 日付は「1/1 金」のように、値が先
            var isDate = items[i] == DataSettings.DATE;
            dc.drawBitmap2(isDate ? x + textWidth + GAP : x, y - image.getHeight() / 2, image,
                           {:tintColor => dataColor()});
            write(dc, isDate ? x : x + image.getWidth() + GAP, y, _dataFont, text, WHITE,
                  Graphics.TEXT_JUSTIFY_LEFT);
            x += image.getWidth() + GAP + textWidth + ITEM_GAP;
        }
    }

    protected function dataColor() as Number {
        return accent(PLAIN_COLOR);
    }

    // ---- 常時表示 ----

    protected function drawAsleepMore(dc as Dc, dx as Number, dy as Number) as Void {
        var clock = clockTime();
        _now.refresh(clock.hour, clock.min);
        var hasIcon = isShown(NowSettings.CONDITION) && _now.icon != WeatherSource.NO_ICON;
        var hasTemp = isShown(NowSettings.TEMP) && _now.temp != null;
        var x = CENTER + dx;
        var y = _asleepY + dy;
        if (hasIcon) {
            drawCondition(dc, hasTemp ? x - 26 : x, y, ASLEEP_ICON);
        }
        if (hasTemp) {
            write(dc, hasIcon ? x + 20 : x, y, _asleepFont, _now.text(NowSettings.TEMP), ASLEEP_TEXT,
                  Graphics.TEXT_JUSTIFY_CENTER);
        }
    }
}
