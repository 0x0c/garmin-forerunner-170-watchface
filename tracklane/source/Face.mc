import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// トラックレーン。数字がトラックのレーンになる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.REGULAR;
    const DATA = [true, true, false, false, false] as Array<Boolean>;

    class View extends ColorFaceView {
        private const ICON_COLOR = 0xFF8A5A;

        function initialize() {
            ColorFaceView.initialize();
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, accent(ICON_COLOR));
        }
    }
}
