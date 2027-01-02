import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// 縦のグラデーションの細い帯を横に並べて、数字の色にする文字盤の土台。種類が変わったときだけ読み直す
class ColorFaceView extends FaceView {
    private var _color as BitmapType?;
    private var _index as Number = -1;

    function initialize() {
        FaceView.initialize();
    }

    // 元の色での、色の画像の種類
    protected function colorVariant() as Number {
        return 0;
    }

    // 選べる配色での種類。1つの配色に画像が何枚かある文字盤だけが上書きする
    protected function paletteVariant() as Number {
        return 0;
    }

    protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
        var index = _size * Digits.COLORS + (_palette == DigitSettings.ORIGINAL ? colorVariant()
            : Digits.OWN_COLORS + (_palette - 1) * Digits.PALETTE_VARIANTS + paletteVariant());
        if (index != _index) {
            _index = index;
            _color = WatchUi.loadResource(Digits.color(index)) as BitmapType;
        }
    }

    protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
        var at = Digits.COLOR_AT[_size];
        for (var i = 0; i < at[2]; i++) {
            dc.drawBitmap(at[0] + dx + i * Digits.STRIP, at[1] + dy - i * Digits.STRIP_LEAN,
                          _color as BitmapType);
        }
    }

    // 色に重ねる絵を置く。atは画面での左上
    protected function drawOnColor(dc as Dc, image as ResourceId, at as Array<Number>, dx as Number,
                                dy as Number, tint as Number) as Void {
        dc.drawBitmap2(at[0] + dx, at[1] + dy, WatchUi.loadResource(image) as BitmapType,
                       {:tintColor => tint});
    }
}
