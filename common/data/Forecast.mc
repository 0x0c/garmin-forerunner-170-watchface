import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.Weather;
import Toybox.WatchUi;

// 今日の天気予報。アイコン、最高気温、最低気温、降水確率。
//
// 予報の読み込みは画面の復帰を待たせるので、分が変わったときに refresh() で済ませ、
// draw() では用意したものを置くだけにする。予報そのものは持ち続けない
class Forecast {
    const LOW_COLOR = 0xB4B8BF; // 最低気温
    const NONE_COLOR = 0x8D9190; // 予報がないとき

    // 天気の番号ごとの、アイコンの番号。Weather.CONDITION_ の順。-は、アイコンなし
    private const ICONS = "01234865775363334455251033336773875788770884534545541-";
    private const CLOUD = 2;
    private const NO_ICON = -1;
    private const DROP_NUMBER = 9;

    private const INTERVAL = 15 * 60; // 予報を読み直す間隔(秒)
    private const ICON_GAP = 5;
    private const LOW_GAP = 6;
    private const DROP_GAP = 10;
    private const RAIN_GAP = 4;

    private var _readAt as Number? = null; // 最後に読んだ時刻(秒)
    private var _day as Number = 0; // そのときの日付
    private var _isMetric as Boolean = true;

    private var _icon as BitmapType? = null;
    private var _iconNumber as Number = NO_ICON;
    private var _drop as BitmapType? = null;
    private var _exists as Boolean = false;
    private var _high as String = "--";
    private var _low as String = "";
    private var _rain as String = "";
    private var _highWidth as Number = 0;
    private var _lowWidth as Number = 0;
    private var _rainWidth as Number = 0;
    private var _isMeasured as Boolean = false;

    // 出さない設定になったとき、画像を手放す
    function clear() as Void {
        _readAt = null;
        _icon = null;
        _iconNumber = NO_ICON;
        _drop = null;
    }

    // 読んでから時間がたったか、日付か単位が変わったか、前に読めなかったときだけ読む
    function refresh() as Void {
        var now = Time.now();
        var today = Gregorian.info(now, Time.FORMAT_SHORT);
        var isMetric = System.getDeviceSettings().temperatureUnits != System.UNIT_STATUTE;
        var last = _readAt;
        if (last != null && _exists && today.day == _day && isMetric == _isMetric
                && now.value() - last < INTERVAL && now.value() >= last) {
            return;
        }
        _readAt = now.value();
        _day = today.day;
        _isMetric = isMetric;
        read(today);
        _isMeasured = false;
    }

    private function read(today as Gregorian.Info) as Void {
        var days = Weather.getDailyForecast();
        if (days != null) {
            // 先頭が昨日のことがあるので、日付で探す
            for (var i = 0; i < days.size(); i++) {
                var day = days[i];
                if (isToday(day.forecastTime, today)) {
                    set(day.condition, day.highTemperature, day.lowTemperature, day.precipitationChance);
                    return;
                }
            }
        }
        var current = Weather.getCurrentConditions();
        if (current != null && isToday(current.observationTime, today)) {
            set(current.condition, current.highTemperature, current.lowTemperature,
                current.precipitationChance);
            return;
        }
        _exists = false;
        _high = "--";
        _low = "";
        _rain = "";
        loadIcon(CLOUD);
    }

    private function isToday(time as Time.Moment?, today as Gregorian.Info) as Boolean {
        if (time == null) {
            return false;
        }
        var info = Gregorian.info(time, Time.FORMAT_SHORT);
        return info.day == today.day && info.month == today.month && info.year == today.year;
    }

    private function set(condition as Number?, high as Numeric?, low as Numeric?, rain as Number?) as Void {
        _exists = true;
        _high = degrees(high);
        _low = degrees(low);
        // 3文字以上のときは、幅を抑えるため度の記号を付けない
        if (_high.length() < 3 && _low.length() < 3) {
            _high += high == null ? "" : "°";
            _low += low == null ? "" : "°";
        }
        _rain = rain == null ? "" : rain.toString() + "%";
        var number = NO_ICON;
        if (condition != null && condition >= 0 && condition < ICONS.length()) {
            var digit = (ICONS.substring(condition, condition + 1) as String).toNumber();
            number = digit == null ? NO_ICON : digit;
        }
        loadIcon(number);
        if (_drop == null) {
            _drop = WatchUi.loadResource(iconOf(DROP_NUMBER)) as BitmapType;
        }
    }

    // 気温は整数のことも小数のこともある
    private function degrees(celsius as Numeric?) as String {
        if (celsius == null) {
            return "--";
        }
        var value = celsius.toFloat();
        if (!_isMetric) {
            value = value * 9 / 5 + 32;
        }
        return Math.round(value).toNumber().toString();
    }

    private function loadIcon(number as Number) as Void {
        if (number != _iconNumber) {
            _iconNumber = number;
            _icon = number == NO_ICON ? null : WatchUi.loadResource(iconOf(number)) as BitmapType;
        }
    }

    private function iconOf(number as Number) as ResourceId {
        switch (number) {
            case 0: return Rez.Drawables.WeatherSun;
            case 1: return Rez.Drawables.WeatherPartly;
            case 2: return Rez.Drawables.WeatherCloud;
            case 3: return Rez.Drawables.WeatherRain;
            case 4: return Rez.Drawables.WeatherSnow;
            case 5: return Rez.Drawables.WeatherSleet;
            case 6: return Rez.Drawables.WeatherThunder;
            case 7: return Rez.Drawables.WeatherFog;
            case 8: return Rez.Drawables.WeatherWind;
            default: return Rez.Drawables.WeatherDrop;
        }
    }

    // 表示に切り替えた直後は、分が変わるのを待たずに読む
    private function ready(dc as Dc, font as FontType) as Void {
        if (_readAt == null) {
            refresh();
        }
        if (!_isMeasured) {
            _isMeasured = true;
            _highWidth = dc.getTextWidthInPixels(_high, font);
            _lowWidth = dc.getTextWidthInPixels(_low, font);
            _rainWidth = dc.getTextWidthInPixels(_rain, font);
        }
    }

    // hasRainを偽にすると、降水確率を除いた幅
    function width(dc as Dc, font as FontType, hasRain as Boolean) as Number {
        ready(dc, font);
        var icon = _icon;
        var drop = _drop;
        var sum = _highWidth;
        if (icon != null) {
            sum += icon.getWidth() + ICON_GAP;
        }
        if (_lowWidth > 0) {
            sum += LOW_GAP + _lowWidth;
        }
        if (hasRain && _rainWidth > 0 && drop != null) {
            sum += DROP_GAP + drop.getWidth() + RAIN_GAP + _rainWidth;
        }
        return sum;
    }

    // 1行に並べる。leftは左の端、yは上下の中央
    function draw(dc as Dc, font as FontType, left as Number, y as Number, color as Number,
                  textColor as Number, hasRain as Boolean) as Void {
        ready(dc, font);
        var x = left;
        var icon = _icon;
        if (icon != null) {
            place(dc, icon, x, y, color);
            x += icon.getWidth() + ICON_GAP;
        }
        write(dc, font, x, y, _high, _exists ? textColor : NONE_COLOR);
        x += _highWidth;
        if (_lowWidth > 0) {
            x += LOW_GAP;
            write(dc, font, x, y, _low, LOW_COLOR);
            x += _lowWidth;
        }
        var drop = _drop;
        if (hasRain && _rainWidth > 0 && drop != null) {
            x += DROP_GAP;
            place(dc, drop, x, y, color);
            write(dc, font, x + drop.getWidth() + RAIN_GAP, y, _rain, textColor);
        }
    }

    // 天気のアイコンの下に、最高気温と最低気温を置く。x, yは全体の中心
    function drawTemperatures(dc as Dc, font as FontType, x as Number, y as Number, color as Number,
                              textColor as Number, lowColor as Number) as Void {
        ready(dc, font);
        var icon = _icon;
        if (icon != null) {
            place(dc, icon, x - icon.getWidth() / 2, y - 14, _exists ? color : textColor);
        }
        var gap = _lowWidth > 0 ? ICON_GAP : 0;
        var left = x - (_highWidth + gap + _lowWidth) / 2;
        write(dc, font, left, y + 12, _high, textColor);
        write(dc, font, left + _highWidth + gap, y + 12, _low, lowColor);
    }

    // 水滴の下に、降水確率を置く
    function drawRain(dc as Dc, font as FontType, x as Number, y as Number, color as Number,
                      textColor as Number) as Void {
        ready(dc, font);
        var drop = _drop;
        if (_rainWidth > 0 && drop != null) {
            place(dc, drop, x - drop.getWidth() / 2, y - 12, color);
            write(dc, font, x - _rainWidth / 2, y + 12, _rain, textColor);
        }
    }

    private function place(dc as Dc, image as BitmapType, left as Number, y as Number,
                           color as Number) as Void {
        dc.drawBitmap2(left, y - image.getHeight() / 2, image, {:tintColor => _exists ? color : NONE_COLOR});
    }

    private function write(dc as Dc, font as FontType, left as Number, y as Number, text as String,
                           color as Number) as Void {
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(left, y, font, text, Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER);
    }
}
