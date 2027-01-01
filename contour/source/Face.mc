import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// コンター。数字に等高線を刻む。地形は1時間ごとに変わる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [false, false, false, false, false] as Array<Boolean>;
    const ROOMS = [2, 2, 2, 2] as Array<Number>; // 左、右、上、下に置ける数

    class View extends ColorFaceView {
        private const ICON_COLOR = 0x7FDCA0;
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

        protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
            ColorFaceView.drawColor(dc, dx, dy);
            dc.drawBitmap(Digits.TERRAIN_AT[0] + dx, Digits.TERRAIN_AT[1] + dy, _terrain as BitmapType);
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, CENTER, accent(ICON_COLOR));
        }
    }
}
