import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// ホライズン。地平線が時の数字を横切る。空の色は日の出と日の入りに合わせて変わる
module Face {
    // 選ぶ前の大きさと太さ
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD_LIGHT;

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

        function onLayout(dc as Dc) as Void {
            loadDataParts(Rez.Drawables.Heart, Rez.Drawables.Steps);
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

        protected function drawFront(dc as Dc) as Void {
            for (var i = 0; i < 2; i++) {
                var at = Digits.EDGE_AT[_size * 2 + i];
                dc.drawBitmap2(at[0], at[1] + _level, _edges[i], {:tintColor => LINE_COLORS[_sky]});
            }
            drawHeart(dc, 46, _level + 65, Sun.SKY_COLORS[_sky]);
            drawSteps(dc, 344, _level + 65, Sun.SKY_COLORS[_sky]);
        }
    }
}
