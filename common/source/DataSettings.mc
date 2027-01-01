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
        var value = Trial.read(KEYS[item]);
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
            addItem(menu, titles[i], KEYS[i], isShown(i));
        }
    }

    // 出すか隠すかを選ぶ項目
    function addItem(menu as Menu2, title as ResourceId, key as String, shown as Boolean) as Void {
        menu.addItem(new WatchUi.MenuItem(title, shown ? Rez.Strings.DataShown : Rez.Strings.DataHidden,
                                          key, null));
    }

    // 選ばれた項目の選択肢。切り替えるために開くので、今とは逆の方から見せる
    function choices(item as MenuItem) as Choices {
        var key = item.getId() as String;
        var index = KEYS.indexOf(key);
        // ここにない項目は NowSettings のもので、選ぶ前は出す
        var stored = Application.Storage.getValue(key);
        var wasShown = index >= 0 ? isShown(index) : !(stored instanceof Boolean) || stored;
        var choices = new Choices(key, item.getLabel(), [Rez.Strings.DataShown, Rez.Strings.DataHidden],
                                  wasShown ? 1 : 0);
        choices.values = [true, false];
        return choices;
    }
}
