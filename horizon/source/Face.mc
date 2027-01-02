import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// ホライズン。地平線が時の数字を横切る。空の色は日の出と日の入りに合わせて変わる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD_LIGHT;
    const DATA = [true, true, false, false, false] as Array<Boolean>;
    const ROOMS = [2, 2, 2, 2] as Array<Number>; // 左、右、上、下に置ける数

    class View extends ColorFaceView {
        // 地平線の色。空のグラデーションの一番下の色
        private const LINE_COLORS = [0xFFC65C, 0xFFF1C9, 0xFFB03A, 0xDFE3FF] as Array<Number>;

        private var _sun as [Float, Float] = [Sun.DEFAULT_RISE, Sun.DEFAULT_SET];
        private var _sky as Number = 0;
        private var _edges as Array<BitmapType> = [];
        private var _level as Number = 0; // 地平線の高さ

        function initialize() {
            ColorFaceView.initialize();
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            if (newHour) {
                _sun = Sun.times();
                _edges = [WatchUi.loadResource(Digits.edge(_size * 2)) as BitmapType,
                          WatchUi.loadResource(Digits.edge(_size * 2 + 1)) as BitmapType];
                _level = Digits.LEVELS[_size][isHourBold() ? 0 : 1];
            }
            _sky = Sun.sky((hour + minute / 60.0).toFloat(), _sun[0], _sun[1]);
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        protected function colorVariant() as Number {
            return _sky * 2 + (isHourBold() ? 0 : 1);
        }

        protected function paletteVariant() as Number {
            return isHourBold() ? 0 : 1;
        }

        // 地平線の黒い帯と、その下の白
        protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
            ColorFaceView.drawColor(dc, dx, dy);
            drawOnColor(dc, Digits.ground(_size * 2 + (isHourBold() ? 0 : 1)), Digits.GROUND_AT[_size], dx, dy,
                     Graphics.COLOR_WHITE);
        }

        // 地平線は左ほど低い。右の2つは線の下に収まるが、左の2つは収まらないので、線の上と下に分ける
        protected function drawSideData(dc as Dc, place as Number, x as Number, pairX as Number, y as Number,
                                        pairY as Number, color as Number) as Void {
            var items = _data.itemsAt(place);
            if (place != DataSettings.LEFT || items.size() < 2) {
                ColorFaceView.drawSideData(dc, place, x, pairX, y, pairY, color);
                return;
            }
            var line = _level + 15; // 左の値の所での、線の高さ
            Preview.setFrame(place, pairX, line, 66, 122);
            _data.draw(dc, items[0], pairX, line - 33, color, Graphics.COLOR_WHITE);
            _data.draw(dc, items[1], pairX, line + 31, color, Graphics.COLOR_WHITE);
        }

        protected function drawOver(dc as Dc) as Void {
            for (var i = 0; i < 2; i++) {
                var at = Digits.EDGE_AT[_size * 2 + i];
                dc.drawBitmap2(at[0], at[1] + _level, _edges[i], {:tintColor => pick(Digits.PALETTE_LINES, LINE_COLORS[_sky])});
            }
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, _level + 65, _level + 58, accent(Sun.SKY_COLORS[_sky]));
        }
    }
}
