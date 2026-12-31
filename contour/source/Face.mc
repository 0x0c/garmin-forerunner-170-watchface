import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// コンター。数字に等高線を刻む。地形は1時間ごとに変わる
module Face {
    // 選ぶ前の大きさと太さ
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;

    class View extends ColorFaceView {
        private var _terrain as BitmapType?;

        function initialize() {
            ColorFaceView.initialize();
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            if (newHour) {
                _terrain = WatchUi.loadResource(Digits.terrain(hour)) as BitmapType;
            }
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        protected function drawColor(dc as Dc) as Void {
            ColorFaceView.drawColor(dc);
            dc.drawBitmap(Digits.TERRAIN_AT[0], Digits.TERRAIN_AT[1], _terrain as BitmapType);
        }
    }
}
