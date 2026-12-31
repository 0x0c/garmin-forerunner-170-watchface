import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// アフターグロウ。数字に斜めの切れ目が走り、外周は分に合わせて1周する
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.REGULAR;
    const DATA = [true, true, false, false] as Array<Boolean>;

    class View extends ColorFaceView {
        private const ICON_COLOR = 0xFF8A4C;
        private const SECTORS = 12;

        private var _sectors as Array<BitmapType> = [];
        private var _loaded as Array<Number> = []; // 読んである画像の番号

        function initialize() {
            ColorFaceView.initialize();
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            for (var i = 0; i < SECTORS; i++) {
                var filled = minute - i * 5;
                filled = filled < 0 ? 0 : filled > 5 ? 5 : filled;
                var index = (_palette * SECTORS + i) * 6 + filled;
                if (_loaded.size() == i) {
                    _loaded.add(index);
                    _sectors.add(load(index));
                } else if (_loaded[i] != index) {
                    _loaded[i] = index;
                    _sectors[i] = load(index);
                }
            }
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        private function load(index as Number) as BitmapType {
            return WatchUi.loadResource(Digits.sector(index)) as BitmapType;
        }

        protected function drawBack(dc as Dc) as Void {
            for (var i = 0; i < SECTORS; i++) {
                var at = Digits.SECTOR_AT[i];
                dc.drawBitmap(at[0], at[1], _sectors[i]);
            }
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, accent(ICON_COLOR));
        }
    }
}
