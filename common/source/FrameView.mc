import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

// 分が変わるまで動かないものを、画面と同じ大きさの絵に描いておくか
enum FrameUse {
    NO_FRAME, // 使わず、毎回描く
    FROM_SECOND, // 変わった直後は画面に直接描き、同じものをもう1度描くときに絵にする
    ALWAYS // 変わるたびに絵にする
}

// すべての文字盤の土台。画面の復帰と、ほかの画面からの戻りを待たせないための流れを受け持つ。
//
// 分が変わるまで動かないものは、画面と同じ大きさの1枚の絵(_frame)に描いておける。onUpdateでは、
// その絵を置き、心拍数などの値を重ねるだけになる。絵は、眠っている間も分ごとに用意する。
// 絵を置くのにも時間がかかるので、描くものが少ない文字盤では使わない。使うかどうかは frameUse() が決める
class FrameView extends WatchUi.WatchFace {

    protected const CENTER = 195;

    protected var _asleep as Boolean = false;
    protected var _isWaking as Boolean = false; // 復帰してから最初の1枚を出すまで真
    protected var _data as FaceData = new FaceData(); // 心拍数、歩数、日付、電池、天気

    private var _isRetrying as Boolean = false;
    private var _minute as Number = -1; // 用意が済んでいる時刻。0時からの分
    private var _revision as Number? = null; // 読んである設定の版
    private var _frame as BufferedBitmap?;
    private var _isPainted as Boolean = false; // 絵が今の分のものか
    private var _wasShown as Boolean = false; // 今の分のものを、画面に直接描いたか
    private var _isWhole as Boolean = false; // 絵に、数字のほかのものが正しく残っているか

    // 前に読んだ数字の画像と、その番号。同じ画像を続けて使う分では、読み直さない
    private var _keys as Array<Number> = [-1, -1, -1, -1, -1, -1, -1, -1];
    private var _images as Array<BitmapType?> = [null, null, null, null, null, null, null, null];

    function initialize() {
        WatchFace.initialize();
    }

    // ---- 上書きするもの ----

    // 設定を読む。最初と、設定が変わったときだけ呼ぶ
    protected function loadSettings() as Void {
    }

    // 分が変わったとき。invalidate() の後は、newHourを真にして呼ぶ
    protected function prepare(hour as Number, minute as Number, newHour as Boolean) as Void {
    }

    // 描く直前に毎回呼ぶ。分のほかにも変わるものを絵に入れる文字盤は、変わっていたら repaint() を呼ぶ
    protected function check() as Void {
    }

    // 画面と同じ大きさの絵を使うかどうか
    protected function frameUse() as FrameUse {
        return NO_FRAME;
    }

    // 数字のほかは、絵に描いたときのままか。真なら、数字だけを描き直す
    protected function isBackSame() as Boolean {
        return false;
    }

    protected function drawDigits(dc as Dc) as Void {
    }

    // 分が変わるまで動かないものを描く。描き始める前は黒い
    protected function paint(dc as Dc) as Void {
    }

    // 値など、いつ変わるかわからないものを描く
    protected function drawFront(dc as Dc) as Void {
    }

    // 常時表示
    protected function drawAsleep(dc as Dc, clock as ClockTime) as Void {
    }

    // 画像用のメモリーが足りないとき、持っている画像を手放す
    protected function releaseImages() as Void {
        for (var i = 0; i < _keys.size(); i++) {
            _keys[i] = -1;
            _images[i] = null;
        }
    }

    // ---- 子のクラスが呼ぶもの ----

    // 今の時刻。試し用のビルドだけが差し替える
    protected function clockTime() as ClockTime {
        return System.getClockTime();
    }

    // 分が変わるのを待たずに、次の更新で用意し直す
    protected function invalidate() as Void {
        _minute = -1;
    }

    // 2つの配列の中身が同じか。配列の equals は、同じ配列そのものかどうかしか見ない。
    // 配列の型は要素の型ごとに別なので、型は書けない
    (:typecheck(false))
    protected function isSame(a, b) as Boolean {
        if (a.size() != b.size()) {
            return false;
        }
        for (var i = 0; i < a.size(); i++) {
            if (a[i] != b[i]) {
                return false;
            }
        }
        return true;
    }

    // 用意はそのままで、次の更新で絵を描き直す
    protected function repaint() as Void {
        _isPainted = false;
        _wasShown = false;
    }

    // 数字の画像。slotは置き場所の番号(0から7)、keyは設定も含めた画像の番号。なければnull
    protected function keptImage(slot as Number, key as Number) as BitmapType? {
        for (var i = slot / 4 * 4; i < slot / 4 * 4 + 4; i++) {
            if (_keys[i] == key) {
                keepImage(slot, key, _images[i] as BitmapType);
                return _images[i];
            }
        }
        return null;
    }

    protected function keepImage(slot as Number, key as Number, image as BitmapType) as Void {
        _keys[slot] = key;
        _images[slot] = image;
    }

    protected function shownHour(hour as Number) as Number {
        if (System.getDeviceSettings().is24Hour) {
            return hour;
        }
        return hour % 12 == 0 ? 12 : hour % 12;
    }

    // ---- 画面の流れ ----

    // 設定の画面から戻ったときも、ここを通る。設定が同じなら何も読まない
    function onShow() as Void {
        var revision = Trial.revision();
        if (revision != _revision) {
            _revision = revision;
            releaseImages();
            loadSettings();
            _data.reload();
        }
        _data.expire();
    }

    function onEnterSleep() as Void {
        _asleep = true;
        WatchUi.requestUpdate();
    }

    function onExitSleep() as Void {
        _asleep = false;
        _isWaking = true;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        try {
            var clock = clockTime();
            Timing.begin();
            if (_asleep) {
                drawAsleep(dc, clock);
            }
            // 眠っている間も用意しておき、復帰したらすぐ出せるようにする
            update(clock);
            if (_asleep) {
                if (frameUse() != NO_FRAME) {
                    paintFrame();
                }
            } else {
                show(dc);
                drawFront(dc);
                _isWaking = false;
                Timing.end(dc);
            }
            _isRetrying = false;
        } catch (e) {
            dc.clearClip();
            recover(e);
        }
    }

    // 値まで描き込んだ、今の画面の絵。設定の画面が縮めて見せる。用意できなければnull
    function picture() as BufferedBitmap? {
        try {
            update(clockTime());
            var frame = paintFrame();
            // 値を描き込むので、次は描き直す
            repaint();
            _isWhole = false;
            drawFront(frame.getDc());
            _isRetrying = false;
            return frame;
        } catch (e) {
            recover(e);
        }
        return null;
    }

    // picture() が要らなくなったら呼ぶ。普段は絵を使わない文字盤なら、手放す
    function releasePicture() as Void {
        if (frameUse() == NO_FRAME) {
            _frame = null;
            repaint();
        }
    }

    // 画像用のメモリーに空きがないときは、持っている画像を手放して、1度だけやり直す
    private function recover(e as Lang.Exception) as Void {
        if (!(e instanceof Graphics.OutOfGraphicsMemoryException)) {
            throw e;
        }
        releaseImages();
        _minute = -1;
        if (!_isRetrying) {
            _isRetrying = true;
            WatchUi.requestUpdate();
        }
    }

    // 分が変わっていれば用意する
    private function update(clock as ClockTime) as Void {
        // 大きな絵は、ほかの画像を読む前に作る。あとから作ると、画像用のメモリーの空きが細切れで入らないことがある
        if (_frame == null && frameUse() != NO_FRAME) {
            createFrame();
        }
        var minute = clock.hour * 60 + clock.min;
        if (minute != _minute) {
            _data.onMinute();
            var newHour = _minute < 0 || minute / 60 != _minute / 60;
            _minute = minute;
            repaint();
            prepare(clock.hour, clock.min, newHour);
        }
        check();
    }

    private function createFrame() as BufferedBitmap {
        var frame = Graphics.createBufferedBitmap({:width => 2 * CENTER, :height => 2 * CENTER}).get()
            as BufferedBitmap;
        _frame = frame;
        _isWhole = false;
        return frame;
    }

    // 絵が古ければ描き直す
    private function paintFrame() as BufferedBitmap {
        var frame = _frame == null ? createFrame() : _frame as BufferedBitmap;
        if (!_isPainted) {
            var dc = frame.getDc();
            if (_isWhole && isBackSame()) {
                dc.clearClip();
                drawDigits(dc);
            } else {
                _isWhole = false;
                paintAll(dc);
            }
            _isPainted = true;
            _isWhole = true;
        }
        return frame;
    }

    private function paintAll(dc as Dc) as Void {
        dc.clearClip();
        dc.setAntiAlias(false);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        paint(dc);
    }

    // 絵があればそれを置き、なければ画面に直接描く
    private function show(dc as Dc) as Void {
        var use = frameUse();
        if (_isPainted || use == ALWAYS || use == FROM_SECOND && _wasShown) {
            dc.drawBitmap(0, 0, paintFrame());
        } else {
            paintAll(dc);
            _wasShown = true;
        }
    }
}
