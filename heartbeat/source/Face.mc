import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// ハートビート。分の位置を頂点に、外周の目盛りが波打つ
module Face {
    // 選ぶ前の大きさと太さ
    const SIZE = DigitSettings.MEDIUM;
    const WEIGHT = DigitSettings.BOLD_LIGHT;

    class View extends ColorFaceView {
        private const ICON_COLOR = 0xFF6A45;

        private var _ring as Ring?;
        private var _wave as BitmapType?;
        private var _waveAt as Array<Number> = [0, 0];
        private var _dataX as Number = 0;

        function initialize() {
            ColorFaceView.initialize();
        }

        function onLayout(dc as Dc) as Void {
            loadDataParts(Rez.Drawables.Heart, Rez.Drawables.Steps);
            _ring = new Ring();
        }

        // 数字は波から少し離し、心拍数と歩数は波の反対側に置く
        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            var side = minute > 0 && minute < 30 ? -1 : 1;
            var angle = Math.toRadians(minute * 6);
            _dx = Math.round(-12 * Math.sin(angle) - side * 10).toNumber();
            _dy = Math.round(12 * Math.cos(angle)).toNumber();
            _dataX = CENTER + _dx + side * 127;
            _wave = WatchUi.loadResource(Digits.wave(minute)) as BitmapType;
            _waveAt = Digits.WAVE_AT[minute];
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        protected function drawBack(dc as Dc) as Void {
            (_ring as Ring).draw(dc);
            dc.drawBitmap(_waveAt[0], _waveAt[1], _wave as BitmapType);
        }

        protected function drawFront(dc as Dc) as Void {
            drawHeart(dc, _dataX, CENTER + _dy - 28, ICON_COLOR);
            drawSteps(dc, _dataX, CENTER + _dy + 30, ICON_COLOR);
        }
    }
}
