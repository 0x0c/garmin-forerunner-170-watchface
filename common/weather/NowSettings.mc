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
        var stored = Trial.read(KEYS[value]);
        return stored instanceof Boolean ? stored : true;
    }

    // 選ばれたときの選択肢は、DataSettings.choices がほかの項目と同じように用意する
    function addItems(menu as Menu2) as Void {
        var titles = [Rez.Strings.NowConditionTitle, Rez.Strings.NowTempTitle, Rez.Strings.NowFeelsTitle,
                      Rez.Strings.NowHumidityTitle, Rez.Strings.NowWindTitle, Rez.Strings.NowRainTitle,
                      Rez.Strings.NowPressureTitle, Rez.Strings.NowUvTitle];
        for (var i = 0; i < COUNT; i++) {
            DataSettings.addItem(menu, titles[i], KEYS[i], isShown(i));
        }
    }
}

class NowSettingsMenu extends DigitSettingsMenu {

    function initialize() {
        DigitSettingsMenu.initialize();
        NowSettings.addItems(self);
    }
}
