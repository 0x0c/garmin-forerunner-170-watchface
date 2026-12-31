import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

// 画面の復帰と、ほかの画面からの戻りを待たせないように、onUpdateでは画像を置くだけにする。
// 重い仕事は外周の目盛りだけで、一度描いたら日の出入りが変わるまで使い回す。
class DayView extends WatchUi.WatchFace {

    private const CENTER = 195;
    private const SKEW = 0.21256; // tan(12度)
    private const PAD = 1; // 画像の1文字の周りの余白

    // 大きさ(小、中、大)ごとの寸法。数字の幅と高さは tools/make_digits.py と同じにする
    private const WIDTHS = [68, 84, 96];
    private const HEIGHTS = [81, 100, 114];
    private const GAPS = [6, 8, 8];
    private const SKY_HEIGHTS = [89, 110, 125]; // グラデーションの上の端から画面の中央まで
    private const SKY_LEAD = 20; // その上に足してある行数
    private const HEART_X = [63, 63, 56];
    private const STEPS_X = [328, 328, 336];

    private const TICKS = 96; // 15分ごと
    private const TICK_OUTER = 191;

    private const HOUR = 0;
    private const MINUTE = 1;

    private var _size as Number = DigitSize.MEDIUM;
    private var _asleep as Boolean = false;
    private var _heart as BitmapType?;
    private var _steps as BitmapType?;
    private var _dataFont as FontType = Graphics.FONT_XTINY;

    // 今の分の表示に使うもの。分が変わったときに作る
    private var _minute as Number = -1; // 0時からの分
    private var _hourPair as Array<BitmapType> = [];
    private var _minutePair as Array<BitmapType> = [];
    private var _skyImage as BitmapType?;
    private var _sky as Number = -1;
    private var _dotX as Number = 0;
    private var _dotY as Number = 0;

    // 外周の目盛りの画像と、それを描いたときの日の出入り。画像を作れなければnullで、毎回描く
    private var _ring as BufferedBitmapReference?;
    private var _sun as [Float, Float] = [-1.0, -1.0];
    private var _sunHour as Number = -1; // 日の出入りを最後に調べた時

    function initialize() {
        WatchFace.initialize();
    }

    function onLayout(dc as Dc) as Void {
        _heart = WatchUi.loadResource(Rez.Drawables.Heart) as BitmapType;
        _steps = WatchUi.loadResource(Rez.Drawables.Steps) as BitmapType;
        try {
            _ring = Graphics.createBufferedBitmap({:width => 2 * CENTER, :height => 2 * CENTER});
        } catch (e) {
            _ring = null;
        }
        var font = Graphics.getVectorFont({:face => "RobotoCondensedBold", :size => 23});
        if (font != null) {
            _dataFont = font;
        }
    }

    // 設定の画面から戻ったときも、ここを通る。大きさが同じなら画像はそのまま使う
    function onShow() as Void {
        var size = DigitSize.load();
        if (size != _size) {
            _size = size;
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
        if (_asleep) {
            drawAsleep(dc, clock);
        }
        // 眠っている間も用意しておき、復帰したらすぐ出せるようにする
        prepare(clock);
        if (!_asleep) {
            drawAwake(dc);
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
                var ring = _ring;
                if (ring != null) {
                    drawRing((ring.get() as BufferedBitmap).getDc());
                }
            }
        }
        var now = minute / 60.0;
        var sky = Sun.sky(now, _sun[0], _sun[1]);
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
        var ring = _ring;
        if (ring != null) {
            dc.drawBitmap(0, 0, ring);
        } else {
            drawRing(dc);
        }

        // グラデーションを置き、数字の形に穴の開いた黒い板を重ねる
        var width = WIDTHS[_size] + 2 * PAD;
        for (var column = 0; column < 2; column++) {
            var x = digitLeft(column) - PAD;
            var y = digitTop(HOUR, column);
            var plate = _hourPair[column];
            dc.setClip(x, y, width, plateHeight());
            dc.drawBitmap(x, CENTER - SKY_HEIGHTS[_size] - SKY_LEAD, _skyImage as BitmapType);
            dc.drawBitmap(x, y, plate);
        }
        dc.clearClip();
        drawPair(dc, MINUTE, _minutePair, 0, 0);

        dc.setAntiAlias(true);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(_dotX, _dotY, 7);
        var color = Sun.SKY_COLORS[_sky];
        drawData(dc, HEART_X[_size], _heart as BitmapType, heartRate(), color);
        drawData(dc, STEPS_X[_size], _steps as BitmapType, steps(), color);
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

    // 一日を1周で表す。正午が真上で、昼は長く明るい目盛り
    private function drawRing(dc as Dc) as Void {
        var day = [0xFF9F4A, 0xFFE08A, 0xFF6A5A];
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        dc.setAntiAlias(true);
        dc.setPenWidth(3);
        for (var i = 0; i < TICKS; i++) {
            var hour = i * 24.0 / TICKS;
            var length = 7;
            var color = 0x4D55A8;
            if (hour >= _sun[0] && hour < _sun[1]) {
                length = 13;
                color = Sun.mix(day, (hour - _sun[0]) / (_sun[1] - _sun[0]));
            }
            var angle = angleOf(hour);
            var x = Math.sin(angle);
            var y = -Math.cos(angle);
            dc.setColor(color, Graphics.COLOR_TRANSPARENT);
            dc.drawLine(CENTER + x * TICK_OUTER, CENTER + y * TICK_OUTER,
                        CENTER + x * (TICK_OUTER - length), CENTER + y * (TICK_OUTER - length));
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

    // 2桁の数字の画像。rowはHOURかMINUTE、lineは常時表示の輪郭
    private function loadPair(row as Number, line as Boolean, value as Number) as Array<BitmapType> {
        var images = Digits.IMAGES[_size * 4 + row * 2 + (line ? 1 : 0)];
        return [WatchUi.loadResource(images[value / 10]) as BitmapType,
                WatchUi.loadResource(images[value % 10]) as BitmapType];
    }

    private function drawPair(dc as Dc, row as Number, pair as Array<BitmapType>,
                              dx as Number, dy as Number) as Void {
        dc.drawBitmap(digitLeft(0) - PAD + dx, digitTop(row, 0) + dy, pair[0]);
        dc.drawBitmap(digitLeft(1) - PAD + dx, digitTop(row, 1) + dy, pair[1]);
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
        return Math.round(top - (right - CENTER) * SKEW).toNumber() - PAD;
    }

    // 時の画像の高さ
    private function plateHeight() as Number {
        return HEIGHTS[_size] + Math.ceil(WIDTHS[_size] * SKEW).toNumber() + 2 * PAD;
    }

    private function drawData(dc as Dc, x as Number, icon as BitmapType, text as String,
                              color as Number) as Void {
        dc.drawBitmap2(x - 12, 170, icon, {:tintColor => color});
        dc.drawText(x, 207, _dataFont, text,
                    Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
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
