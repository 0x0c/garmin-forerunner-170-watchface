import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// 外周の動かない絵。中の空いた所を持たないよう、分けた画像を並べる
class Ring {
    private var _parts as Array<BitmapType> = [];

    function initialize() {
        for (var i = 0; i < Digits.RING_AT.size(); i++) {
            _parts.add(WatchUi.loadResource(Digits.ring(i)) as BitmapType);
        }
    }

    function draw(dc as Dc) as Void {
        for (var i = 0; i < _parts.size(); i++) {
            var at = Digits.RING_AT[i];
            dc.drawBitmap(at[0], at[1], _parts[i]);
        }
    }
}
