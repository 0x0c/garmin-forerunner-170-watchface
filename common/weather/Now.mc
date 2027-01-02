import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.Weather;

// 今の天気。わからない値はnull。気温はどれも摂氏で持ち、見せるときに単位を合わせる
class Now {
    private const INTERVAL = 15 * 60; // 読み直す間隔(秒)
    private const OLDEST = 3 * 3600; // これより古い観測は使わない(秒)

    var version as Number = 0; // 見せる内容が変わったかもしれないとき、1つ増える
    var exists as Boolean = false;
    var icon as Number = WeatherSource.NO_ICON;
    var isNight as Boolean = false;
    var temp as Float?;
    var feels as Float?;
    var humidity as Float?;
    var wind as Float?; // 秒速(m)
    var bearing as Float?; // 風が来る方角
    var rain as Float?;
    var pressure as Float?; // hPa
    var uv as Float?;
    var cloud as Float?;
    var high as Float?;
    var low as Float?;

    private var _readAt as Number? = null;
    private var _observedAt as Number = 0;
    private var _day as Number = 0;
    private var _units as Array<Number> = [-1, -1]; // 前に見た、時計の気温と距離の単位
    private var _hour as Number = -1;
    private var _sun as [Float, Float] = [Sun.DEFAULT_RISE, Sun.DEFAULT_SET];

    // 分が変わったときに呼ぶ
    function refresh(hour as Number, minute as Number) as Void {
        if (hour != _hour) {
            _hour = hour;
            _sun = Sun.times();
        }
        var time = hour + minute / 60.0;
        var wasNight = isNight;
        isNight = time < _sun[0] || time >= _sun[1];
        var settings = System.getDeviceSettings();
        if (isNight != wasNight || settings.temperatureUnits != _units[0] || settings.distanceUnits != _units[1]) {
            _units = [settings.temperatureUnits, settings.distanceUnits];
            version++;
        }
        if (Sample.fill(self)) {
            version++;
            return;
        }
        var now = Time.now();
        var today = Gregorian.info(now, Time.FORMAT_SHORT);
        var last = _readAt;
        var isOld = now.value() - _observedAt > OLDEST;
        if (last != null && exists && !isOld && today.day == _day
                && now.value() - last < INTERVAL && now.value() >= last) {
            return;
        }
        _readAt = now.value();
        _day = today.day;
        version++;
        read(now.value(), today);
    }

    private function read(now as Number, today as Gregorian.Info) as Void {
        var current = Weather.getCurrentConditions();
        var observed = current == null ? null : current.observationTime;
        if (current == null || observed == null || now - observed.value() > OLDEST) {
            clear();
            return;
        }
        exists = true;
        _observedAt = observed.value();
        icon = WeatherSource.iconNumber(current.condition);
        temp = float(current.temperature);
        feels = float(current.feelsLikeTemperature);
        humidity = float(current.relativeHumidity);
        wind = float(current.windSpeed);
        bearing = float(current.windBearing);
        rain = float(current.precipitationChance);
        uv = float(current.uvIndex);
        cloud = float(current.cloudCover);
        var pascals = float(current.pressure);
        pressure = pascals == null ? null : pascals / 100;
        var day = WeatherSource.today(today);
        high = day == null ? null : float(day[1]);
        low = day == null ? null : float(day[2]);
    }

    function clear() as Void {
        exists = false;
        icon = WeatherSource.NO_ICON;
        temp = null;
        feels = null;
        humidity = null;
        wind = null;
        bearing = null;
        rain = null;
        pressure = null;
        uv = null;
        cloud = null;
        high = null;
        low = null;
    }

    // 整数のことも小数のこともある
    private function float(value as Numeric?) as Float? {
        return value == null ? null : value.toFloat();
    }

    // 画面に出す文字。天気そのものは絵で見せるので、ここにはない
    function text(value as Number) as String {
        switch (value) {
            case NowSettings.TEMP: return degrees(temp);
            case NowSettings.FEELS: return degrees(feels);
            case NowSettings.HUMIDITY: return whole(humidity, "%");
            case NowSettings.RAIN: return whole(rain, "%");
            case NowSettings.PRESSURE: return whole(pressure, "");
            case NowSettings.UV: return whole(uv, "");
            default: return whole(shownWind(), "");
        }
    }

    // 時計の単位に合わせた風速。メートル法なら秒速(m)、ヤードポンド法なら時速(マイル)
    private function shownWind() as Float? {
        var speed = wind;
        if (speed == null || System.getDeviceSettings().distanceUnits != System.UNIT_STATUTE) {
            return speed;
        }
        return speed * 2.23694;
    }

    private function whole(value as Float?, unit as String) as String {
        return value == null ? "--" : Math.round(value).toNumber().toString() + unit;
    }

    function degrees(celsius as Float?) as String {
        var number = shownDegrees(celsius);
        return number == null ? "--" : number.toString() + "°";
    }

    function shownDegrees(celsius as Float?) as Number? {
        return celsius == null ? null : WeatherSource.degrees(
            celsius, System.getDeviceSettings().temperatureUnits != System.UNIT_STATUTE);
    }
}

// 気温の色。決まった目盛りなので、同じ色はいつも同じ気温を表す
module TempColor {
    const UNKNOWN = 0x9A9EA3;
    const STOPS = [[-15, 0xB48CFF], [-5, 0x6B7BFF], [4, 0x38B2FF], [13, 0x36DCC0], [20, 0x8BE85A],
                   [26, 0xFFD53A], [32, 0xFF8A2B], [38, 0xFF3D4D]] as Array<[Number, Number]>;

    function of(celsius as Float?) as Number {
        if (celsius == null) {
            return UNKNOWN;
        }
        for (var i = 1; i < STOPS.size(); i++) {
            var from = STOPS[i - 1];
            var to = STOPS[i];
            if (celsius <= to[0]) {
                return Sun.mix([from[1], to[1]], (celsius - from[0]) / (to[0] - from[0]).toFloat());
            }
        }
        return STOPS[STOPS.size() - 1][1];
    }

    // 上が最高気温、下が最低気温の色になる並び
    function between(high as Float?, low as Float?) as Array<Number> {
        if (high == null || low == null) {
            return [0xC9CED4, 0x6B7076];
        }
        var colors = [] as Array<Number>;
        for (var i = 0; i <= 8; i++) {
            colors.add(of(high + (low - high) * i / 8));
        }
        return colors;
    }
}
