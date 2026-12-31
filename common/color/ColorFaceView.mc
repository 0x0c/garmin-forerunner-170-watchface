import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// 色を1枚の画像で持つ文字盤の土台。種類が変わったときだけ読み直す
class ColorFaceView extends FaceView {
    private var _color as BitmapType?;
    private var _index as Number = -1;

    function initialize() {
        FaceView.initialize();
    }

    // 色の画像の種類
    protected function colorVariant() as Number {
        return 0;
    }

    protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
        var index = _size * Digits.COLORS + colorVariant();
        if (index != _index) {
            _index = index;
            _color = WatchUi.loadResource(Digits.color(index)) as BitmapType;
        }
    }

    protected function drawColor(dc as Dc) as Void {
        var at = Digits.COLOR_AT[_size];
        dc.drawBitmap(at[0] + _dx, at[1] + _dy, _color as BitmapType);
    }
}
