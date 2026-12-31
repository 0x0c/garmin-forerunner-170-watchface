import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

// 数字の大きさの設定。時計の中に保存する
module DigitSize {
    enum Value {
        SMALL,
        MEDIUM,
        LARGE
    }

    const KEY = "digitSize";

    function load() as Number {
        var size = Application.Storage.getValue(KEY);
        if (size instanceof Number && size >= SMALL && size <= LARGE) {
            return size;
        }
        return MEDIUM;
    }

    function save(size as Number) as Void {
        Application.Storage.setValue(KEY, size);
    }
}

class SizeMenu extends WatchUi.Menu2 {

    function initialize() {
        Menu2.initialize({:title => Rez.Strings.SizeTitle});
        var labels = [Rez.Strings.SizeSmall, Rez.Strings.SizeMedium, Rez.Strings.SizeLarge];
        var current = DigitSize.load();
        for (var i = 0; i < labels.size(); i++) {
            addItem(new WatchUi.MenuItem(
                labels[i], i == current ? Rez.Strings.Selected : null, i, null));
        }
        setFocus(current);
    }
}

class SizeMenuDelegate extends WatchUi.Menu2InputDelegate {

    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item as MenuItem) as Void {
        DigitSize.save(item.getId() as Number);
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
    }
}
