import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// ルミナス。分の位置から光が広がり、数字を照らす
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [false, false, false, false, false] as Array<Boolean>;
    const ROOMS = [2, 2, 2, 2] as Array<Number>; // 左、右、上、下に置ける数

    class View extends FaceView {
        private const BEAM_COLOR = 0xEAFFF2;
        private const ICON_COLOR = 0x7FE3C4;
        private const LIGHT_RADIUS = 176; // 光の中心が回る円の半径

        private var _ring as Ring?;
        private var _beam as BitmapType?;
        private var _beamAt as Array<Number> = [0, 0];
        private var _lightX as Number = 0; // 光の中心
        private var _lightY as Number = 0;

        function initialize() {
            FaceView.initialize();
        }

        function onLayout(dc as Dc) as Void {
            _ring = new Ring();
        }

        protected function frameUse() as FrameUse {
            return FROM_SECOND;
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            _beam = WatchUi.loadResource(Digits.beam(minute)) as BitmapType;
            _beamAt = Digits.BEAM_AT[minute];
            var angle = Math.toRadians(minute * 6);
            _lightX = Math.round(CENTER + LIGHT_RADIUS * Math.sin(angle)).toNumber();
            _lightY = Math.round(CENTER - LIGHT_RADIUS * Math.cos(angle)).toNumber();
        }

        // 数字の範囲にかかる分だけ、光の絵を置く
        protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
            var width = Digits.GLOW_TILE[0];
            var height = Digits.GLOW_TILE[1];
            for (var row = 0; row < Digits.GLOW_ROWS; row++) {
                var top = _lightY - Digits.GLOW_CENTER[1] + row * height + dy;
                if (top >= _block[3] || top + height <= 0) {
                    continue;
                }
                for (var column = 0; column < Digits.GLOW_COLUMNS; column++) {
                    var left = _lightX - Digits.GLOW_CENTER[0] + column * width + dx;
                    if (left < _block[2] && left + width > 0) {
                        dc.drawBitmap(left, top, WatchUi.loadResource(
                            Digits.glow((_palette * Digits.GLOW_ROWS + row) * Digits.GLOW_COLUMNS + column)) as BitmapType);
                    }
                }
            }
        }

        protected function drawBack(dc as Dc) as Void {
            (_ring as Ring).draw(dc);
            dc.drawBitmap2(_beamAt[0], _beamAt[1], _beam as BitmapType,
                           {:tintColor => pick(Digits.PALETTE_LIGHTS, BEAM_COLOR)});
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, CENTER, accent(ICON_COLOR));
        }
    }
}
