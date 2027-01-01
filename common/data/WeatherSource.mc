import Toybox.Lang;
import Toybox.Math;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.Weather;
import Toybox.WatchUi;

// 時計が持つ天気の読み取りと、天気の番号に合うアイコン。今日の予報(Forecast.mc)と、
// 今の天気(common/weather/Now.mc)が使う
module WeatherSource {
    const NO_ICON = -1;
    const SUN = 0;
    const PARTLY = 1;
    const CLOUD = 2;
    const DROP = 9;

    // 天気の番号ごとの、アイコンの番号。Weather.CONDITION_ の順。-は、アイコンなし
    const ICONS = "01234865775363334455251033336773875788770884534545541-";

    function iconNumber(condition as Number?) as Number {
        if (condition == null || condition < 0 || condition >= ICONS.length()) {
            return NO_ICON;
        }
        var digit = (ICONS.substring(condition, condition + 1) as String).toNumber();
        return digit == null ? NO_ICON : digit;
    }

    function iconOf(number as Number) as ResourceId {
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

    // 今日の天気の番号、最高気温、最低気温、降水確率。今日の分がなければnull
    function today(now as Gregorian.Info) as [Number?, Numeric?, Numeric?, Number?]? {
        var days = Weather.getDailyForecast();
        if (days != null) {
            // 先頭が昨日のことがあるので、日付で探す
            for (var i = 0; i < days.size(); i++) {
                var day = days[i];
                if (isSameDay(day.forecastTime, now)) {
                    return [day.condition, day.highTemperature, day.lowTemperature, day.precipitationChance];
                }
            }
        }
        var current = Weather.getCurrentConditions();
        if (current != null && isSameDay(current.observationTime, now)) {
            return [current.condition, current.highTemperature, current.lowTemperature,
                    current.precipitationChance];
        }
        return null;
    }

    function isSameDay(time as Time.Moment?, now as Gregorian.Info) as Boolean {
        if (time == null) {
            return false;
        }
        var info = Gregorian.info(time, Time.FORMAT_SHORT);
        return info.day == now.day && info.month == now.month && info.year == now.year;
    }

    // 気温は整数のことも小数のこともある
    function degrees(celsius as Numeric, isMetric as Boolean) as Number {
        var value = celsius.toFloat();
        if (!isMetric) {
            value = value * 9 / 5 + 32;
        }
        return Math.round(value).toNumber();
    }
}
