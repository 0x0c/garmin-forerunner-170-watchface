import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.System;
import Toybox.WatchUi;

// 設定の1つの項目を、文字盤そのものを見ながら選ぶ画面。
//
// 選んでいる途中の値は保存せず、Trial に置く。DigitSettings などの読み出しは、保存した値より先に
// ここを見るので、文字盤のonShowを呼ぶだけで、その値での見た目になる
module Trial {
    var _key as String? = null;
    var _value as Number or Boolean = 0;
    var _changes as Number = 0; // 途中の値が変わった回数

    const REVISION_KEY = "settingsRevision";

    function set(key as String, value as Number or Boolean) as Void {
        _key = key;
        _value = value;
        touch();
    }

    function clear() as Void {
        if (_key != null) {
            _key = null;
            touch();
        }
    }

    // 設定を読み直させる
    function touch() as Void {
        _changes++;
    }

    // 決めた値を保存する
    function save(key as String, value as Number or Boolean) as Void {
        Application.Storage.setValue(key, value);
        Application.Storage.setValue(REVISION_KEY, saved() + 1);
    }

    function saved() as Number {
        var count = Application.Storage.getValue(REVISION_KEY);
        return count instanceof Number ? count : 0;
    }

    // 設定の版。前と同じなら、どの設定も変わっていない。設定を全部読むのは遅いので、これだけを確かめる
    function revision() as Number {
        return saved() * 4096 + _changes;
    }

    // 保存した値。試している項目なら、その途中の値
    function read(key as String) as Application.Storage.ValueType {
        return key.equals(_key) ? _value : Application.Storage.getValue(key);
    }
}

module Preview {
    // 画面に出ている文字盤。画像用のメモリーに2つ分は入らないので、あれば使い回す
    var _face as FrameView? = null;

    // 文字盤を作ったら、ここを通してから返す
    function keep(face as FrameView) as FrameView {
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
    function face() as FrameView {
        if (_face == null) {
            Application.getApp().getInitialView();
        }
        return _face as FrameView;
    }
}

// 1つの項目の選択肢
class Choices {
    var key as String;
    var labels as Array<ResourceId>;
    var values as Array<Number or Boolean>;
    var index as Number;
    var colors as Array<Number>? = null; // 配色を選ぶときの、点の色。最初の選択肢は元の色なので含まない
    var places as Array<Number>? = null; // 場所を選ぶときの、選べる場所。名前の代わりに枠を出す

    function initialize(key as String, labels as Array<ResourceId>, index as Number) {
        self.key = key;
        self.labels = labels;
        self.index = index;
        values = [];
        for (var i = 0; i < labels.size(); i++) {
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

// 文字盤を縮めて中央に置き、まわりに案内を出す。ボタンの横に働きの印、上に選択肢の数と今の位置を
// 示す点、下に選択肢の名前を置く。文字盤には何も重ならない
class PreviewView extends WatchUi.View {
    enum Button {
        UP,
        DOWN,
        START,
        BACK
    }

    private const CENTER = 195;
    private const SCALE = 0.7; // 文字盤を縮める割合
    private const ANGLES = [180, 209, 29, 331] as Array<Number>; // ボタンのある向き。Buttonの順で、右が0の反時計回り
    private const GUIDE_RADIUS = 165; // 印、点、名前を置く円
    private const START_COLOR = 0x4BE07A;
    private const DOT_STEP = 6.3; // 点の間隔(度)

    private var _choices as Choices;
    private var _face as FrameView;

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
        Trial.clear();
        _face.releasePicture();
    }

    // 今の選択肢で文字盤を描き直す
    function refresh() as Void {
        Trial.set(_choices.key, _choices.value());
        _face.onShow();
        WatchUi.requestUpdate();
    }

    // タップした所にある印のボタン。印から離れていれば null
    function buttonAt(x as Number, y as Number) as Button? {
        for (var i = 0; i < ANGLES.size(); i++) {
            var at = pointAt(ANGLES[i], GUIDE_RADIUS);
            var dx = x - at[0];
            var dy = y - at[1];
            if (dx * dx + dy * dy < 45 * 45) {
                return i as Button;
            }
        }
        return null;
    }

    function onUpdate(dc as Dc) as Void {
        var picture = _face.picture();
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();
        if (picture != null) {
            var shrink = new Graphics.AffineTransform();
            shrink.scale(SCALE, SCALE);
            dc.drawBitmap2(CENTER * (1 - SCALE), CENTER * (1 - SCALE), picture,
                           {:transform => shrink, :filterMode => Graphics.FILTER_MODE_BILINEAR});
        }
        // 丸い画面の外になる四隅を隠す
        dc.setAntiAlias(true);
        var edge = CENTER * SCALE;
        dc.setPenWidth(60);
        dc.drawCircle(CENTER, CENTER, edge + 30);
        dc.setPenWidth(1);
        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(CENTER, CENTER, edge + 3);

        var places = _choices.places;
        if (places == null) {
            drawName(dc);
        } else {
            drawFrames(dc, places);
        }
        drawDots(dc);
        for (var i = 0; i < ANGLES.size(); i++) {
            drawButton(dc, i as Button);
        }
        dc.setPenWidth(1);
    }

    private function pointAt(degrees as Numeric, radius as Number) as [Float, Float] {
        var angle = Math.toRadians(degrees);
        return [(CENTER + radius * Math.cos(angle)).toFloat(), (CENTER - radius * Math.sin(angle)).toFloat()];
    }

    // ボタンに沿う弧と、その内側の印。上と下は矢印、決定はチェック、戻るは曲がった矢印
    private function drawButton(dc as Dc, button as Button) as Void {
        var angle = ANGLES[button];
        dc.setColor(button == START ? START_COLOR : Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.setPenWidth(5);
        dc.drawArc(CENTER, CENTER, 191, Graphics.ARC_COUNTER_CLOCKWISE, angle - 11, angle + 11);
        var at = pointAt(angle, GUIDE_RADIUS);
        var x = at[0];
        var y = at[1];
        dc.setPenWidth(4);
        if (button == UP) {
            drawLines(dc, x, y, [-11, 6, 0, -6, 11, 6]);
        } else if (button == DOWN) {
            drawLines(dc, x, y, [-11, -6, 0, 6, 11, -6]);
        } else if (button == START) {
            drawLines(dc, x, y, [-11, 1, -3, 9, 12, -8]);
        } else {
            drawLines(dc, x, y, [-4, -11, -11, -4, -4, 3]);
            drawLines(dc, x, y, [-11, -4, 5, -4]);
            dc.drawArc(x + 5, y + 2.5, 6.5, Graphics.ARC_CLOCKWISE, 90, 270);
            drawLines(dc, x, y, [5, 9, -3, 9]);
        }
    }

    // (x, y) からの位置を交互に並べた点を、角と端を丸くしてつなぐ
    private function drawLines(dc as Dc, x as Float, y as Float, flat as Array<Number>) as Void {
        for (var i = 0; i < flat.size(); i += 2) {
            dc.fillCircle(x + flat[i], y + flat[i + 1], 1.5);
            if (i > 0) {
                dc.drawLine(x + flat[i - 2], y + flat[i - 1], x + flat[i], y + flat[i + 1]);
            }
        }
    }

    // 選択肢の数だけ並べた点。今の選択肢を大きくする。配色なら、その色で塗る
    private function drawDots(dc as Dc) as Void {
        var count = _choices.labels.size();
        var colors = _choices.colors;
        for (var i = 0; i < count; i++) {
            var at = pointAt(90 + ((count - 1) / 2.0 - i) * DOT_STEP, GUIDE_RADIUS + 2);
            var isChosen = i == _choices.index;
            if (colors == null) {
                dc.setColor(isChosen ? Graphics.COLOR_WHITE : Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
                dc.fillCircle(at[0], at[1], isChosen ? 7 : 5);
                continue;
            }
            if (isChosen) {
                dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
                dc.fillCircle(at[0], at[1], 11);
                dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
                dc.fillCircle(at[0], at[1], 9);
            }
            var radius = isChosen ? 7 : 6;
            dc.setColor(i == 0 ? Graphics.COLOR_LT_GRAY : colors[i - 1], Graphics.COLOR_TRANSPARENT);
            if (i == 0) { // 元の色は文字盤ごとに違うので、輪にする
                dc.setPenWidth(2);
                dc.drawCircle(at[0], at[1], radius - 1);
            } else {
                dc.fillCircle(at[0], at[1], radius);
            }
        }
    }

    // 選択肢の名前を、下の縁に沿って置く
    private function drawName(dc as Dc) as Void {
        var name = WatchUi.loadResource(_choices.labels[_choices.index]) as String;
        var isJapanese = System.getDeviceSettings().systemLanguage == System.LANGUAGE_JPN;
        var font = Graphics.getVectorFont({:face => isJapanese ? "KosugiRegular" : "RobotoRegular", :size => 26});
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        if (font == null) {
            dc.drawText(CENTER, CENTER + GUIDE_RADIUS, Graphics.FONT_XTINY, name,
                        Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
        } else {
            dc.drawRadialText(CENTER, CENTER, font, name,
                              Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER, 270, GUIDE_RADIUS,
                              Graphics.RADIAL_TEXT_DIRECTION_COUNTER_CLOCKWISE);
        }
    }

    // 置ける場所の枠を、縮めた文字盤に合わせて描く。選んでいる場所は白く太く、ほかは灰色で細くする
    private function drawFrames(dc as Dc, places as Array<Number>) as Void {
        for (var i = 0; i < places.size(); i++) {
            var frame = Preview.frames[places[i]];
            if (frame != null) {
                var isChosen = i == _choices.index;
                dc.setColor(isChosen ? Graphics.COLOR_WHITE : Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
                dc.setPenWidth(isChosen ? 4 : 1);
                dc.drawRoundedRectangle(CENTER + (frame[0] - CENTER) * SCALE, CENTER + (frame[1] - CENTER) * SCALE,
                                        frame[2] * SCALE, frame[3] * SCALE, 6);
            }
        }
    }
}

// 上下のボタンか上下のスワイプで選び、右上のボタンで決める。戻るボタンなら変えない。
// 印をタップしたら、そのボタンと同じ働きをする。ほかの所のタップでは何もしない。
// onSelectはボタンとタップのどちらでも先に呼ばれて区別できないので、使わない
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

    function onTap(event as ClickEvent) as Boolean {
        var at = event.getCoordinates();
        var button = _view.buttonAt(at[0], at[1]);
        if (button == PreviewView.UP) {
            return onPreviousPage();
        } else if (button == PreviewView.DOWN) {
            return onNextPage();
        } else if (button == PreviewView.BACK) {
            return onBack();
        }
        return button == null || choose();
    }

    function onKey(event as KeyEvent) as Boolean {
        return event.getKey() == WatchUi.KEY_ENTER && choose();
    }

    private function choose() as Boolean {
        Trial.save(_choices.key, _choices.value());
        _item.setSubLabel(_choices.labels[_choices.index]);
        return onBack();
    }

    function onBack() as Boolean {
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
        return true;
    }
}
