import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// トラックレーン。数字がトラックのレーンになる
module Face {
    // 選ぶ前の大きさと太さ
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.REGULAR;

    class View extends ColorFaceView {
        private const ICON_COLOR = 0xFF8A5A;

        function initialize() {
            ColorFaceView.initialize();
        }

        function onLayout(dc as Dc) as Void {
            loadDataParts(Rez.Drawables.Heart, Rez.Drawables.Steps);
        }

        protected function drawFront(dc as Dc) as Void {
            drawHeart(dc, 46, CENTER, ICON_COLOR);
            drawSteps(dc, 344, CENTER, ICON_COLOR);
        }
    }
}
