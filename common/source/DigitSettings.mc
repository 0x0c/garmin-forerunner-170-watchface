import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

// 数字の大きさと太さの設定。時計の中に、文字盤ごとに保存する。
// 使う文字盤は、getSettingsViewで [new DigitSettingsMenu(), new DigitSettingsDelegate()] を返し、
// ViewのonShowで size() と weight() を読み直す
module DigitSettings {
    enum Size {
        SMALL,
        MEDIUM,
        LARGE
    }

    enum Weight {
        LIGHT,
        REGULAR,
        BOLD,
        BOLD_LIGHT // 時は太字、分は細字
    }

    const SIZE_KEY = "digitSize";
    const WEIGHT_KEY = "digitWeight";

    // 選ぶ前の値。文字盤ごとに変えるときは、AppBaseのinitializeで書き換える
    var sizePreset as Number = MEDIUM;
    var weightPreset as Number = BOLD_LIGHT;

    function size() as Number {
        return load(SIZE_KEY, LARGE, sizePreset);
    }

    function weight() as Number {
        return load(WEIGHT_KEY, BOLD_LIGHT, weightPreset);
    }

    function load(key as String, last as Number, preset as Number) as Number {
        var value = Application.Storage.getValue(key);
        if (value instanceof Number && value >= 0 && value <= last) {
            return value;
        }
        return preset;
    }

    function sizeLabels() as Array<ResourceId> {
        return [Rez.Strings.SizeSmall, Rez.Strings.SizeMedium, Rez.Strings.SizeLarge];
    }

    function weightLabels() as Array<ResourceId> {
        return [Rez.Strings.WeightLight, Rez.Strings.WeightRegular, Rez.Strings.WeightBold,
                Rez.Strings.WeightBoldLight];
    }
}

// 設定の入口。項目の下に今の値を出す
class DigitSettingsMenu extends WatchUi.Menu2 {

    function initialize() {
        Menu2.initialize({:title => Rez.Strings.SettingsTitle});
        addItem(new WatchUi.MenuItem(Rez.Strings.SizeTitle,
            DigitSettings.sizeLabels()[DigitSettings.size()], DigitSettings.SIZE_KEY, null));
        addItem(new WatchUi.MenuItem(Rez.Strings.WeightTitle,
            DigitSettings.weightLabels()[DigitSettings.weight()], DigitSettings.WEIGHT_KEY, null));
    }
}

class DigitSettingsDelegate extends WatchUi.Menu2InputDelegate {

    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item as MenuItem) as Void {
        var key = item.getId() as String;
        var isSize = key.equals(DigitSettings.SIZE_KEY);
        var title = isSize ? Rez.Strings.SizeTitle : Rez.Strings.WeightTitle;
        var labels = isSize ? DigitSettings.sizeLabels() : DigitSettings.weightLabels();
        var current = isSize ? DigitSettings.size() : DigitSettings.weight();
        WatchUi.pushView(new DigitChoiceMenu(title, labels, current),
                         new DigitChoiceDelegate(item, labels), WatchUi.SLIDE_LEFT);
    }
}

// 1つの項目の選択肢
class DigitChoiceMenu extends WatchUi.Menu2 {

    function initialize(title as ResourceId, labels as Array<ResourceId>, current as Number) {
        Menu2.initialize({:title => title});
        for (var i = 0; i < labels.size(); i++) {
            addItem(new WatchUi.MenuItem(
                labels[i], i == current ? Rez.Strings.Selected : null, i, null));
        }
        setFocus(current);
    }
}

class DigitChoiceDelegate extends WatchUi.Menu2InputDelegate {

    private var _parent as MenuItem;
    private var _labels as Array<ResourceId>;

    function initialize(parent as MenuItem, labels as Array<ResourceId>) {
        Menu2InputDelegate.initialize();
        _parent = parent;
        _labels = labels;
    }

    // 選んだら保存し、入口の画面に戻って新しい値を見せる
    function onSelect(item as MenuItem) as Void {
        var value = item.getId() as Number;
        Application.Storage.setValue(_parent.getId() as String, value);
        _parent.setSubLabel(_labels[value]);
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
    }
}
