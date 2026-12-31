import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// アフターグロウ。数字に斜めの切れ目が走り、外周は分に合わせて1周する
module Face {
    // 選ぶ前の大きさと太さ
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.REGULAR;

    class View extends ColorFaceView {
        private const ICON_COLOR = 0xFF8A4C;
        private const SECTORS = 12;

        private var _sectors as Array<BitmapType> = [];
        private var _filled as Array<Number> = []; // 読んである画像の、塗った分の数

        function initialize() {
            ColorFaceView.initialize();
        }

        function onLayout(dc as Dc) as Void {
            loadDataParts(Rez.Drawables.Heart, Rez.Drawables.Steps);
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            for (var i = 0; i < SECTORS; i++) {
                var filled = minute - i * 5;
                filled = filled < 0 ? 0 : filled > 5 ? 5 : filled;
                if (_filled.size() == i) {
                    _filled.add(filled);
                    _sectors.add(load(i, filled));
                } else if (_filled[i] != filled) {
                    _filled[i] = filled;
                    _sectors[i] = load(i, filled);
                }
            }
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        private function load(sector as Number, filled as Number) as BitmapType {
            return WatchUi.loadResource(Digits.sector(sector * 6 + filled)) as BitmapType;
        }

        protected function drawBack(dc as Dc) as Void {
            for (var i = 0; i < SECTORS; i++) {
                var at = Digits.SECTOR_AT[i];
                dc.drawBitmap(at[0], at[1], _sectors[i]);
            }
        }

        protected function drawFront(dc as Dc) as Void {
            drawHeart(dc, 46, CENTER, ICON_COLOR);
            drawSteps(dc, 344, CENTER, ICON_COLOR);
        }
    }
}
