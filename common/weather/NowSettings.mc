import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

// 今の天気の8つの値を、1つずつ出すか隠すかの設定
module NowSettings {
    enum Value {
        CONDITION,
        TEMP,
        FEELS,
        HUMIDITY,
        WIND,
        RAIN,
        PRESSURE,
        UV
    }

    const COUNT = 8;
    const KEYS = ["showNowCondition", "showNowTemp", "showNowFeels", "showNowHumidity", "showNowWind",
                  "showNowRain", "showNowPressure", "showNowUv"] as Array<String>;

    function isShown(value as Number) as Boolean {
        var stored = Application.Storage.getValue(KEYS[value]);
        return stored instanceof Boolean ? stored : true;
    }

    // 選ばれたときの保存は、DataSettings.onSelect がほかの項目と同じように済ませる
    function addItems(menu as Menu2) as Void {
        var titles = [Rez.Strings.NowConditionTitle, Rez.Strings.NowTempTitle, Rez.Strings.NowFeelsTitle,
                      Rez.Strings.NowHumidityTitle, Rez.Strings.NowWindTitle, Rez.Strings.NowRainTitle,
                      Rez.Strings.NowPressureTitle, Rez.Strings.NowUvTitle];
        for (var i = 0; i < COUNT; i++) {
            menu.addItem(new WatchUi.ToggleMenuItem(titles[i],
                {:enabled => Rez.Strings.DataShown, :disabled => Rez.Strings.DataHidden},
                KEYS[i], isShown(i), null));
        }
    }
}

class NowSettingsMenu extends DigitSettingsMenu {

    function initialize() {
        DigitSettingsMenu.initialize();
        NowSettings.addItems(self);
    }
}
