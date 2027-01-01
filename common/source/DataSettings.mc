import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

// 時刻のほかに何を出すかの設定。項目ごとに、出すか出さないかを文字盤ごとに保存する。
// 設定の画面には DigitSettings.mc が並べる。値の用意と描き方は common/data/FaceData.mc にある
module DataSettings {
    enum Item {
        HEART,
        STEPS,
        DATE,
        BATTERY,
        WEATHER
    }

    const COUNT = 5;
    const KEYS = ["showHeart", "showSteps", "showDate", "showBattery", "showWeather"] as Array<String>;

    // 選ぶ前の値。Itemの順。文字盤ごとに変えるときは、AppBaseのinitializeで書き換える
    var preset as Array<Boolean> = [true, true, false, false, false];

    // 偽にすると、天気予報を設定の画面に出さない。今の天気を見せる文字盤で使う
    var hasForecast as Boolean = true;

    function isShown(item as Number) as Boolean {
        var value = Application.Storage.getValue(KEYS[item]);
        return value instanceof Boolean ? value : preset[item];
    }

    function addItems(menu as Menu2) as Void {
        var titles = [Rez.Strings.DataHeartTitle, Rez.Strings.DataStepsTitle,
                      Rez.Strings.DataDateTitle, Rez.Strings.DataBatteryTitle,
                      Rez.Strings.DataWeatherTitle];
        for (var i = 0; i < COUNT; i++) {
            if (i == WEATHER && !hasForecast) {
                continue;
            }
            menu.addItem(new WatchUi.ToggleMenuItem(titles[i],
                {:enabled => Rez.Strings.DataShown, :disabled => Rez.Strings.DataHidden},
                KEYS[i], isShown(i), null));
        }
    }

    // 選ばれたのがこの設定の項目なら保存して、真を返す
    function onSelect(item as MenuItem) as Boolean {
        if (!(item instanceof WatchUi.ToggleMenuItem)) {
            return false;
        }
        Application.Storage.setValue(item.getId() as String, item.isEnabled());
        return true;
    }
}
