import Toybox.Activity;
import Toybox.ActivityMonitor;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;
import Toybox.WatchUi;

// 心拍数、歩数、日付、電池、天気の、アイコンと値。出す設定の項目だけを用意する。
// 日付では、曜日がアイコンの代わりになる。
//
// ViewのonShowで reload()、分が変わったときに onMinute() を呼び、onUpdateで描く。
// 出さない項目を描こうとしても何もしない
class FaceData {
    private const INTERVAL = 900; // 値を調べ直す間隔(ミリ秒)
    private const GAP = 5; // 横に並べるときの、アイコンと値の間
    private const ITEM_GAP = 12; // 横に並べるときの、項目の間

    // 真にすると、下にある絵を黒く隠してから描く
    var isBacked as Boolean = false;

    private var _shown as Array<Boolean> = [false, false, false, false, false];
    private var _icons as Array<BitmapType?> = [null, null, null, null, null];
    private var _texts as Array<String> = ["", "", "", "", ""];
    private var _font as FontType = Graphics.FONT_XTINY;
    private var _forecast as Forecast = new Forecast();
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
                if (i == DataSettings.WEATHER) {
                    _forecast.clear();
                } else if (shown && i != DataSettings.DATE) {
                    _icons[i] = WatchUi.loadResource(iconOf(i)) as BitmapType;
                }
            }
        }
        _time = null;
    }

    // 予報は読むのに時間がかかるので、眠っている間も分ごとに用意しておく
    function onMinute() as Void {
        if (_shown[DataSettings.WEATHER]) {
            _forecast.refresh();
        }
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

    // 数字の上の行。日付を出す。天気が下の行を使うときは、電池もその隣に置く。
    // 幅がlimitを超えるときは、電池のアイコンを省く
    function drawUpper(dc as Dc, x as Number, y as Number, color as Number, textColor as Number,
                       limit as Number) as Void {
        var width = upperWidth(dc);
        if (width == 0) {
            return;
        }
        var hasIcon = width <= limit;
        if (!hasIcon) {
            width -= batteryIconWidth();
        }
        var left = x - width / 2;
        hideRow(dc, left, y, width);
        if (icon(DataSettings.DATE) != null) {
            left += drawItem(dc, DataSettings.DATE, left, y, color, textColor, true) + ITEM_GAP;
        }
        if (_shown[DataSettings.WEATHER] && icon(DataSettings.BATTERY) != null) {
            drawItem(dc, DataSettings.BATTERY, left, y, color, textColor, hasIcon);
        }
    }

    // 上の行の幅。何も出さないなら0
    function upperWidth(dc as Dc) as Number {
        var date = itemWidth(dc, DataSettings.DATE);
        var battery = _shown[DataSettings.WEATHER] ? itemWidth(dc, DataSettings.BATTERY) : 0;
        return date + battery + (date > 0 && battery > 0 ? ITEM_GAP : 0);
    }

    // 数字の下の行。天気を出す。出さない設定なら電池を置く
    function drawLower(dc as Dc, x as Number, y as Number, color as Number, textColor as Number) as Void {
        var width = lowerWidth(dc);
        if (width == 0) {
            return;
        }
        var left = x - width / 2;
        hideRow(dc, left, y, width);
        if (_shown[DataSettings.WEATHER]) {
            _forecast.draw(dc, _font, left, y, color, textColor, true);
        } else {
            drawItem(dc, DataSettings.BATTERY, left, y, color, textColor, true);
        }
    }

    function lowerWidth(dc as Dc) as Number {
        return _shown[DataSettings.WEATHER] ? _forecast.width(dc, _font, true)
                                            : itemWidth(dc, DataSettings.BATTERY);
    }

    // 天気を、アイコンの下に値を置く形で2つに分けて描く。x, yはそれぞれの中心
    function drawTemperatures(dc as Dc, x as Number, y as Number, color as Number, textColor as Number,
                              lowColor as Number) as Void {
        _forecast.drawTemperatures(dc, _font, x, y, color, textColor, lowColor);
    }

    // 降水確率を除いた天気を、横に並べる。x, yは全体の中心
    function drawShortForecast(dc as Dc, x as Number, y as Number, color as Number,
                               textColor as Number) as Void {
        var width = _forecast.width(dc, _font, false);
        hideRow(dc, x - width / 2, y, width);
        _forecast.draw(dc, _font, x - width / 2, y, color, textColor, false);
    }

    function drawRain(dc as Dc, x as Number, y as Number, color as Number, textColor as Number) as Void {
        _forecast.drawRain(dc, _font, x, y, color, textColor);
    }

    // アイコンと値を横に並べる。x, yは全体の中心
    function drawInline(dc as Dc, item as Number, x as Number, y as Number, color as Number,
                        textColor as Number) as Void {
        var width = itemWidth(dc, item);
        if (width > 0) {
            hideRow(dc, x - width / 2, y, width);
            drawItem(dc, item, x - width / 2, y, color, textColor, true);
        }
    }

    private function itemWidth(dc as Dc, item as Number) as Number {
        var image = icon(item);
        return image == null ? 0 : image.getWidth() + GAP + dc.getTextWidthInPixels(_texts[item], _font);
    }

    private function batteryIconWidth() as Number {
        var image = icon(DataSettings.BATTERY);
        return image == null || !_shown[DataSettings.WEATHER] ? 0 : image.getWidth() + GAP;
    }

    // 1つの項目を左の端から描いて、使った幅を返す。日付は「1/1 金」のように、値が先
    private function drawItem(dc as Dc, item as Number, left as Number, y as Number, color as Number,
                              textColor as Number, hasIcon as Boolean) as Number {
        var image = icon(item) as BitmapType;
        var textWidth = dc.getTextWidthInPixels(_texts[item], _font);
        var isDate = item == DataSettings.DATE;
        var iconWidth = hasIcon ? image.getWidth() + GAP : 0;
        if (hasIcon) {
            dc.drawBitmap2(isDate ? left + textWidth + GAP : left, y - image.getHeight() / 2, image,
                           {:tintColor => color});
        }
        drawText(dc, isDate ? left : left + iconWidth, y, _texts[item], textColor,
                 Graphics.TEXT_JUSTIFY_LEFT);
        return iconWidth + textWidth;
    }

    private function hideRow(dc as Dc, left as Number, y as Number, width as Number) as Void {
        if (isBacked) {
            hide(dc, left - 6, y - 14, width + 12, 28);
        }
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
