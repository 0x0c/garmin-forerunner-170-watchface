import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

// 時刻のほかに何をどこに出すかの設定。項目ごとに、置く場所か、隠すことを文字盤ごとに保存する。
// 設定の画面には DigitSettings.mc が並べる。値の用意と描き方は common/data/FaceData.mc にある
module DataSettings {
    enum Item {
        HEART,
        STEPS,
        DATE,
        BATTERY,
        WEATHER
    }

    enum Place {
        HIDDEN,
        LEFT,
        RIGHT,
        UPPER,
        LOWER
    }

    const COUNT = 5;
    const KEYS = ["showHeart", "showSteps", "showDate", "showBattery", "showWeather"] as Array<String>;

    // 項目ごとの、選ぶ前の場所。Itemの順
    const HOMES = [LEFT, RIGHT, UPPER, LOWER, LOWER] as Array<Number>;

    // 選ぶ前に出すかどうか。Itemの順。文字盤ごとに変えるときは、AppBaseのinitializeで書き換える
    var preset as Array<Boolean> = [true, true, false, false, false];

    // 左、右、上、下に置ける数。0の場所は選べない。全部が0なら、出すか隠すかだけを選ぶ
    var rooms as Array<Number> = [2, 2, 2, 2];

    // 偽にすると、天気予報を設定の画面に出さない。今の天気を見せる文字盤で使う
    var hasForecast as Boolean = true;

    function isShown(item as Number) as Boolean {
        return place(item) != HIDDEN;
    }

    // 選んである場所。保存した値が真偽なら、出すか隠すかだけを選んだもの
    function place(item as Number) as Number {
        var value = Trial.read(KEYS[item]);
        if (value instanceof Number) {
            return value;
        }
        return (value instanceof Boolean ? value : preset[item]) ? home(item) : HIDDEN;
    }

    // 最初の場所がこの文字盤にないときは、左と右は反対側、上は左、下は右にする
    function home(item as Number) as Number {
        var place = HOMES[item];
        if (item == WEATHER || rooms[place - 1] > 0) {
            return place;
        }
        return place == LEFT || place == LOWER ? RIGHT : LEFT;
    }

    // 場所ごとの項目。Placeの順。天気は横に長いので、上か下の場所を1つで使う。
    // 選んだ場所に空きがない項目は、空いている場所へ移す。exceptの項目は数えない
    function arrange(except as Number?) as Array<Array<Number>> {
        var lists = [[], [], [], [], []] as Array<Array<Number>>;
        for (var i = WEATHER as Number; i < WEATHER + COUNT; i++) {
            var item = i % COUNT; // 天気を先に置く
            var at = item == except ? HIDDEN : place(item);
            if (at == HIDDEN) {
                continue;
            }
            if (item != WEATHER && !hasRoom(lists, at)) {
                at = HIDDEN;
                var others = [UPPER, LOWER, RIGHT, LEFT];
                for (var k = 0; k < others.size() && at == HIDDEN; k++) {
                    at = hasRoom(lists, others[k]) ? others[k] : HIDDEN;
                }
            }
            lists[at].add(item);
        }
        return lists;
    }

    function hasRoom(lists as Array<Array<Number>>, place as Number) as Boolean {
        var list = lists[place];
        return list.size() < rooms[place - 1] && list.indexOf(WEATHER) < 0;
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

    // 選ばれた項目の選択肢。置ける場所が2つ以上あれば場所も選ぶ
    function choices(item as MenuItem) as Choices {
        var key = item.getId() as String;
        var index = KEYS.indexOf(key);
        // ここにない項目は NowSettings のもので、選ぶ前は出す
        var stored = Application.Storage.getValue(key);
        var wasShown = index >= 0 ? isShown(index) : !(stored instanceof Boolean) || stored;
        var places = index >= 0 ? placesFor(index) : [] as Array<Number>;
        if (places.size() > 1) {
            var labels = [] as Array<ResourceId>;
            for (var i = 0; i < places.size(); i++) {
                labels.add(Rez.Strings.DataShown);
            }
            labels.add(Rez.Strings.DataHidden);
            // 出している項目は今の場所から、隠している項目は最初の場所から見せる
            var now = wasShown ? placeOf(index) : home(index);
            var at = places.indexOf(now);
            var choices = new Choices(key, item.getLabel(), labels, at < 0 ? 0 : at);
            choices.places = places;
            choices.values = [] as Array<Number or Boolean>;
            choices.values.addAll(places);
            choices.values.add(HIDDEN);
            return choices;
        }
        // 切り替えるために開くので、今とは逆の方から見せる
        var choices = new Choices(key, item.getLabel(), [Rez.Strings.DataShown, Rez.Strings.DataHidden],
                                  wasShown ? 1 : 0);
        choices.values = [true, false];
        return choices;
    }

    // ほかの項目で埋まっていない場所
    function placesFor(item as Number) as Array<Number> {
        var lists = arrange(item);
        var places = [] as Array<Number>;
        for (var place = LEFT as Number; place <= LOWER; place++) {
            if (item == WEATHER ? place >= UPPER && rooms[place - 1] > 0 : hasRoom(lists, place)) {
                places.add(place);
            }
        }
        return places;
    }

    // 空きがなくて移された先も含めた、今の場所
    function placeOf(item as Number) as Number {
        var lists = arrange(null);
        for (var place = LEFT as Number; place <= LOWER; place++) {
            if (lists[place].indexOf(item) >= 0) {
                return place;
            }
        }
        return HIDDEN;
    }
}
