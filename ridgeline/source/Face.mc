import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// リッジライン。数字の輪郭が、外へ向かって薄れながら広がる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.MEDIUM;
    const WEIGHT = DigitSettings.BOLD_LIGHT;
    const DATA = [false, false, false, false, false] as Array<Boolean>;
    const ROOMS = [2, 2, 2, 2] as Array<Number>; // 左、右、上、下に置ける数

    class View extends ColorFaceView {
        private const LINE_COLOR = 0x4CC9FF;
        private const ICON_COLOR = 0x7FC8FF;

        // 上は時の2桁、下は分の2桁、左は十の位、右は一の位で決まる輪郭線
        private var _echoes as Array<BitmapType> = [];
        private var _places as Array<[Number, Number]> = [];

        function initialize() {
            ColorFaceView.initialize();
            _data.isBacked = true; // 輪郭線と重なるので、線を隠して置く
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            var shown = shownHour(hour);
            var parts = [shown, minute, shown / 10 * 6 + minute / 10, shown % 10 * 10 + minute % 10];
            _echoes = [];
            _places = [];
            for (var i = 0; i < parts.size(); i++) {
                var index = _size * Digits.ECHO_SET + Digits.ECHO_START[i] + parts[i];
                _echoes.add(WatchUi.loadResource(Digits.echo(index)) as BitmapType);
                _places.add([place(index * 6), place(index * 6 + 3)]);
            }
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        private function place(at as Number) as Number {
            return (Digits.ECHO_AT.substring(at, at + 3) as String).toNumber() as Number;
        }

        // 数字の黒い板が線の一部を隠すので、線は数字の後に描く
        protected function drawOver(dc as Dc) as Void {
            var tint = {:tintColor => accent(LINE_COLOR)};
            for (var i = 0; i < _echoes.size(); i++) {
                dc.drawBitmap2(_places[i][0], _places[i][1], _echoes[i], tint);
            }
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, CENTER, accent(ICON_COLOR));
        }
    }
}
