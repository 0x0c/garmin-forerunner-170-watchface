import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// ハートビート。分の位置を頂点に、外周の目盛りが波打つ
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池の順)
    const SIZE = DigitSettings.MEDIUM;
    const WEIGHT = DigitSettings.BOLD_LIGHT;
    const DATA = [true, true, false, false] as Array<Boolean>;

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
            _ring = new Ring();
        }

        // 数字は波から少し離し、心拍数と歩数は波の反対側に置く
        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            var side = minute > 0 && minute < 30 ? -1 : 1;
            var angle = Math.toRadians(minute * 6);
            _dx = Math.round(-12 * Math.sin(angle) - side * 10).toNumber();
            _dy = Math.round(12 * Math.cos(angle)).toNumber();
            _dataX = CENTER + _dx + side * 127;
            _wave = WatchUi.loadResource(Digits.wave(_palette * 60 + minute)) as BitmapType;
            _waveAt = Digits.WAVE_AT[minute];
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        protected function drawBack(dc as Dc) as Void {
            (_ring as Ring).draw(dc);
            dc.drawBitmap(_waveAt[0], _waveAt[1], _wave as BitmapType);
        }

        protected function drawFront(dc as Dc) as Void {
            var color = accent(ICON_COLOR);
            // 片方だけのときは、縦の中央に置く
            var both = _data.isShown(DataSettings.HEART) && _data.isShown(DataSettings.STEPS);
            _data.draw(dc, DataSettings.HEART, _dataX, CENTER + _dy - (both ? 28 : 0), color,
                       Graphics.COLOR_WHITE);
            _data.draw(dc, DataSettings.STEPS, _dataX, CENTER + _dy + (both ? 30 : 0), color,
                       Graphics.COLOR_WHITE);
            drawDateAndBattery(dc, color);
        }
    }
}
