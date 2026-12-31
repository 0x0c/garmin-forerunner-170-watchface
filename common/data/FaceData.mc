import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.WatchUi;

// 心拍数、歩数、日付、電池の、アイコンと値。出す設定の項目だけを用意する。
// 日付では、曜日がアイコンの代わりになる。
//
// ViewのonShowで reload() を呼び、onUpdateで draw() か drawInline() を呼ぶ。
// 出さない項目を描こうとしても何もしない
class FaceData {
    private const INTERVAL = 900; // 値を調べ直す間隔(ミリ秒)
    private const GAP = 5; // 横に並べるときの、アイコンと値の間

    // 真にすると、下にある絵を黒く隠してから描く
    var isBacked as Boolean = false;

    private var _shown as Array<Boolean> = [false, false, false, false];
    private var _icons as Array<BitmapType?> = [null, null, null, null];
    private var _texts as Array<String> = ["", "", "", ""];
    private var _font as FontType = Graphics.FONT_XTINY;
    private var _time as Number? = null; // 最後に値を調べた時刻
    private var _weekday as Number = 0; // 読んである曜日の画像。1が日曜

    function initialize() {
        var font = Graphics.getVectorFont({:face => "RobotoCondensedBold", :size => 23});
        if (font != null) {
            _font = font;
        }
    }

    // 設定を読み直す。変わった項目の画像だけを読む
    function reload() as Void {
        for (var i = 0; i < DataSettings.COUNT; i++) {
            var shown = DataSettings.isShown(i);
            if (shown != _shown[i]) {
                _shown[i] = shown;
                _icons[i] = null;
                if (i == DataSettings.DATE) {
                    _weekday = 0;
                }
                if (shown && i != DataSettings.DATE) {
                    _icons[i] = WatchUi.loadResource(iconOf(i)) as BitmapType;
                }
            }
        }
        _time = null;
    }

    function isShown(item as Number) as Boolean {
        return _shown[item];
    }

    function text(item as Number) as String {
        refresh();
        return _texts[item];
    }

    function icon(item as Number) as BitmapType? {
        refresh();
        return _icons[item];
    }

    // アイコンの下に値を置く。x, yは全体の中心
    function draw(dc as Dc, item as Number, x as Number, y as Number, color as Number,
                  textColor as Number) as Void {
        var image = icon(item);
        if (image == null) {
            return;
        }
        if (isBacked) {
            var half = dc.getTextWidthInPixels(_texts[item], _font) / 2 + 4;
            half = half < 18 ? 18 : half;
            hide(dc, x - half, y - 28, 2 * half, 55);
        }
        dc.drawBitmap2(x - image.getWidth() / 2, y - 25, image, {:tintColor => color});
        drawText(dc, x, y + 12, _texts[item], textColor, Graphics.TEXT_JUSTIFY_CENTER);
    }

    // アイコンと値を横に並べる。日付は「1/1 金」のように、値が先
    function drawInline(dc as Dc, item as Number, x as Number, y as Number, color as Number,
                        textColor as Number) as Void {
        var image = icon(item);
        if (image == null) {
            return;
        }
        var textWidth = dc.getTextWidthInPixels(_texts[item], _font);
        var width = image.getWidth() + GAP + textWidth;
        var left = x - width / 2;
        if (isBacked) {
            hide(dc, left - 6, y - 14, width + 12, 28);
        }
        var isDate = item == DataSettings.DATE;
        dc.drawBitmap2(isDate ? left + textWidth + GAP : left, y - image.getHeight() / 2, image,
                       {:tintColor => color});
        drawText(dc, isDate ? left : left + image.getWidth() + GAP, y, _texts[item], textColor,
                 Graphics.TEXT_JUSTIFY_LEFT);
    }

    private function drawText(dc as Dc, x as Number, y as Number, value as String, color as Number,
                              justify as Number) as Void {
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x, y, _font, value, justify | Graphics.TEXT_JUSTIFY_VCENTER);
    }

    private function hide(dc as Dc, x as Number, y as Number, width as Number, height as Number) as Void {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.fillRoundedRectangle(x, y, width, height, 8);
    }

    // 画面の切り替え中は続けて描かれることがあるので、毎回は調べない
    private function refresh() as Void {
        var now = System.getTimer();
        var last = _time;
        if (last != null && now - last < INTERVAL && now >= last) {
            return;
        }
        _time = now;
        if (_shown[DataSettings.HEART]) {
            var info = Activity.getActivityInfo();
            var rate = info == null ? null : info.currentHeartRate;
            _texts[DataSettings.HEART] = rate == null ? "--" : (rate as Number).toString();
        }
        if (_shown[DataSettings.STEPS]) {
            _texts[DataSettings.STEPS] = grouped(ActivityMonitor.getInfo().steps);
        }
        if (_shown[DataSettings.DATE]) {
            var today = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
            _texts[DataSettings.DATE] = Lang.format("$1$/$2$", [today.month, today.day]);
            var weekday = today.day_of_week as Number;
            if (weekday != _weekday) {
                _weekday = weekday;
                _icons[DataSettings.DATE] = WatchUi.loadResource(weekdayOf(weekday)) as BitmapType;
            }
        }
        if (_shown[DataSettings.BATTERY]) {
            _texts[DataSettings.BATTERY] =
                Math.round(System.getSystemStats().battery).toNumber().toString() + "%";
        }
    }

    private function grouped(value as Number?) as String {
        if (value == null) {
            return "--";
        }
        if (value < 1000) {
            return value.toString();
        }
        return Lang.format("$1$,$2$", [value / 1000, (value % 1000).format("%03d")]);
    }

    private function iconOf(item as Number) as ResourceId {
        switch (item) {
            case DataSettings.HEART: return Rez.Drawables.DataHeart;
            case DataSettings.STEPS: return Rez.Drawables.DataSteps;
            default: return Rez.Drawables.DataBattery;
        }
    }

    private function weekdayOf(weekday as Number) as ResourceId {
        switch (weekday) {
            case 1: return Rez.Drawables.DataSunday;
            case 2: return Rez.Drawables.DataMonday;
            case 3: return Rez.Drawables.DataTuesday;
            case 4: return Rez.Drawables.DataWednesday;
            case 5: return Rez.Drawables.DataThursday;
            case 6: return Rez.Drawables.DataFriday;
            default: return Rez.Drawables.DataSaturday;
        }
    }
}
