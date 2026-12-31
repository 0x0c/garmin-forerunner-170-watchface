import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Complications;
import Toybox.Lang;
import Toybox.System;

// 7本の筋に割り当てる値。筋を増減したり入れ替えたりするときは、COUNTと read() と、
// tools/make_faces.py の STREAK_ICONS を直す
module Streaks {
    const COUNT = 7;

    const LOWEST_RATE = 40; // 心拍数の筋が伸び始める値
    const RATE_RANGE = 140;

    // 上の筋から順の、いっぱいを1とした値。わからない値はnull
    function read(body as Number?) as Array<Float?> {
        var info = ActivityMonitor.getInfo();
        var active = info.activeMinutesWeek;
        var current = Activity.getActivityInfo();
        var rate = current == null ? null : current.currentHeartRate;
        return [
            ratio(System.getSystemStats().battery, 100),
            ratio(info.stressScore as Number?, 100),
            ratio(rate == null ? null : (rate as Number) - LOWEST_RATE, RATE_RANGE),
            ratio(info.floorsClimbed, info.floorsClimbedGoal),
            ratio(active == null ? null : active.total, info.activeMinutesWeekGoal),
            ratio(info.steps, info.stepGoal),
            ratio(body, 100)
        ];
    }

    function bodyBattery() as Number? {
        try {
            var id = new Complications.Id(Complications.COMPLICATION_TYPE_BODY_BATTERY);
            var value = Complications.getComplication(id).value;
            if (value instanceof Number) {
                return value;
            }
        } catch (e instanceof Complications.ComplicationNotFoundException) {
            // この時計にない項目
        }
        return null;
    }

    function ratio(value as Numeric?, full as Number?) as Float? {
        if (value == null || full == null || full <= 0) {
            return null;
        }
        var share = value.toFloat() / full;
        return share < 0 ? 0.0 : share > 1 ? 1.0 : share;
    }
}
