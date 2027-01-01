import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Timer;
import Toybox.WatchUi;

// 設定の1つの項目を、文字盤そのものを見ながら選ぶ画面。
//
// 選んでいる途中の値は保存せず、Trial に置く。DigitSettings などの読み出しは、保存した値より先に
// ここを見るので、文字盤のonShowを呼ぶだけで、その値での見た目になる
module Trial {
    var _key as String? = null;
    var _value as Number or Boolean = 0;

    function set(key as String, value as Number or Boolean) as Void {
        _key = key;
        _value = value;
    }

    function clear() as Void {
        _key = null;
    }

    // 保存した値。試している項目なら、その途中の値
    function read(key as String) as Application.Storage.ValueType {
        return key.equals(_key) ? _value : Application.Storage.getValue(key);
    }
}

module Preview {
    // 画面に出ている文字盤。画像用のメモリーに2つ分は入らないので、あれば使い回す
    var _face as WatchFace? = null;

    // 文字盤を作ったら、ここを通してから返す
    function keep(face as WatchFace) as WatchFace {
        _face = face;
        return face;
    }

    // 置ける場所の枠。左上と大きさ。DataSettings.Place の順で、場所を選ぶ間だけ、文字盤が描くたびに入れる
    var frames as Array<Array<Number>?> = [null, null, null, null, null];

    function setFrame(place as Number, x as Number, y as Number, width as Number, height as Number) as Void {
        if (Trial._key != null) {
            frames[place] = [x - width / 2, y - height / 2, width, height];
        }
    }

    // 設定だけが起動されたときは、文字盤がまだないので作る
    function face() as WatchFace {
        if (_face == null) {
            Application.getApp().getInitialView();
        }
        return _face as WatchFace;
    }
}

// 1つの項目の選択肢。titlesは選択肢ごとの、名前の下に出す言葉
class Choices {
    var key as String;
    var titles as Array<String or ResourceId>;
    var labels as Array<ResourceId>;
    var values as Array<Number or Boolean>;
    var index as Number;
    var places as Array<Number>? = null; // 場所を選ぶときの、選べる場所。名前の札の代わりに枠を出す

    function initialize(key as String, title as String or ResourceId, labels as Array<ResourceId>,
                        index as Number) {
        self.key = key;
        self.labels = labels;
        self.index = index;
        titles = [];
        values = [];
        for (var i = 0; i < labels.size(); i++) {
            titles.add(title);
            values.add(i);
        }
    }

    function value() as Number or Boolean {
        return values[index];
    }

    function move(step as Number) as Void {
        index = (index + step + labels.size()) % labels.size();
    }
}

class PreviewView extends WatchUi.View {
    private const CENTER = 195;
    private const LABEL_Y = 325; // 名前の札の中心
    private const LABEL_TIME = 1500; // 札を出しておく時間(ミリ秒)。下に隠れる所も見えるように、そのあと消す

    private var _choices as Choices;
    private var _face as WatchFace;
    private var _timer as Timer.Timer = new Timer.Timer();
    private var _hasLabel as Boolean = true;

    function initialize(choices as Choices) {
        View.initialize();
        _choices = choices;
        _face = Preview.face();
    }

    function onShow() as Void {
        _face.onExitSleep();
        refresh();
    }

    // 戻るときのほか、通知などで隠れるときも通る。文字盤には、いつも保存した値を見せる
    function onHide() as Void {
        _timer.stop();
        Trial.clear();
    }

    // 今の選択肢で文字盤を描き直す
    function refresh() as Void {
        Trial.set(_choices.key, _choices.value());
        _face.onShow();
        _hasLabel = true;
        _timer.stop();
        _timer.start(method(:hideLabel), LABEL_TIME, false);
        WatchUi.requestUpdate();
    }

    function hideLabel() as Void {
        _hasLabel = false;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        _face.onUpdate(dc);
        if (_hasLabel) {
            dc.clearClip();
            dc.setAntiAlias(true);
            var places = _choices.places;
            if (places == null) {
                drawLabel(dc);
            } else {
                drawFrames(dc, places);
            }
        }
    }

    // 置ける場所の枠。選んでいる場所は白く太く、ほかは灰色で細く描く
    private function drawFrames(dc as Dc, places as Array<Number>) as Void {
        for (var i = 0; i < places.size(); i++) {
            var frame = Preview.frames[places[i]];
            if (frame != null) {
                var isChosen = i == _choices.index;
                dc.setColor(isChosen ? Graphics.COLOR_WHITE : Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
                dc.setPenWidth(isChosen ? 3 : 1);
                dc.drawRoundedRectangle(frame[0], frame[1], frame[2], frame[3], 8);
            }
        }
        dc.setPenWidth(1);
    }

    private function drawLabel(dc as Dc) as Void {
        var font = Graphics.FONT_XTINY;
        var index = _choices.index;
        var name = WatchUi.loadResource(_choices.labels[index]) as String;
        var title = _choices.titles[index];
        title = Lang.format("$1$ $2$/$3$", [title instanceof String ? title : WatchUi.loadResource(title),
                                            index + 1, _choices.labels.size()]);
        var line = dc.getFontHeight(font);
        var nameWidth = dc.getTextWidthInPixels(name, font);
        var titleWidth = dc.getTextWidthInPixels(title, font);
        var width = (nameWidth > titleWidth ? nameWidth : titleWidth) + 44;
        var height = 2 * line + 8;
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(CENTER - width / 2, LABEL_Y - height / 2, width, height, 24);
        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawRoundedRectangle(CENTER - width / 2, LABEL_Y - height / 2, width, height, 24);
        var justify = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(CENTER, LABEL_Y - line / 2, font, name, justify);
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(CENTER, LABEL_Y + line / 2, font, title, justify);
    }
}

// 上下のボタンか上下のスワイプで選び、右上のボタンかタップで決める。戻るボタンなら変えない
class PreviewDelegate extends WatchUi.BehaviorDelegate {
    private var _choices as Choices;
    private var _view as PreviewView;
    private var _item as MenuItem;

    function initialize(choices as Choices, view as PreviewView, item as MenuItem) {
        BehaviorDelegate.initialize();
        _choices = choices;
        _view = view;
        _item = item;
    }

    function onNextPage() as Boolean {
        _choices.move(1);
        _view.refresh();
        return true;
    }

    function onPreviousPage() as Boolean {
        _choices.move(-1);
        _view.refresh();
        return true;
    }

    function onSelect() as Boolean {
        Application.Storage.setValue(_choices.key, _choices.value());
        _item.setSubLabel(_choices.labels[_choices.index]);
        return onBack();
    }

    function onBack() as Boolean {
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
        return true;
    }
}
