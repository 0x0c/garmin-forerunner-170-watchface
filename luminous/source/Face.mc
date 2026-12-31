import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// ルミナス。分の位置から光が広がり、数字を照らす
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [false, false, false, false] as Array<Boolean>;

    class View extends FaceView {
        private const BEAM_COLOR = 0xEAFFF2;
        private const ICON_COLOR = 0x7FE3C4;
        private const LIGHT_RADIUS = 176; // 光の中心が回る円の半径

        private var _ring as Ring?;
        private var _beam as BitmapType?;
        private var _beamAt as Array<Number> = [0, 0];
        private var _glow as BufferedBitmap?; // 今の分の光。数字を覆う範囲だけを持つ
        private var _left as Number = 0;
        private var _top as Number = 0;

        function initialize() {
            FaceView.initialize();
        }

        function onLayout(dc as Dc) as Void {
            _ring = new Ring();
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            if (newHour) {
                makeGlow();
            }
            _beam = WatchUi.loadResource(Digits.beam(minute)) as BitmapType;
            _beamAt = Digits.BEAM_AT[minute];
            var angle = Math.toRadians(minute * 6);
            paintGlow(Math.round(CENTER + LIGHT_RADIUS * Math.sin(angle)).toNumber(),
                      Math.round(CENTER - LIGHT_RADIUS * Math.cos(angle)).toNumber());
        }

        // 数字の範囲と同じ大きさの下書きを用意する。大きさの設定が同じなら使い回す
        private function makeGlow() as Void {
            var left = digitLeft(0) - 1;
            if (_glow != null && left == _left) {
                return;
            }
            _left = left;
            _top = digitTop(HOUR, 0);
            _glow = null;
            _glow = Graphics.createBufferedBitmap({
                :width => 2 * (CENTER - _left),
                :height => 2 * (CENTER - _top)
            }).get() as BufferedBitmap;
        }

        // 光の中心を(x, y)に合わせて、範囲にかかる分だけ光の絵を置く
        private function paintGlow(x as Number, y as Number) as Void {
            var glow = _glow as BufferedBitmap;
            var dc = glow.getDc();
            var width = Digits.GLOW_TILE[0];
            var height = Digits.GLOW_TILE[1];
            for (var row = 0; row < Digits.GLOW_ROWS; row++) {
                var top = y - Digits.GLOW_CENTER[1] + row * height - _top;
                if (top >= glow.getHeight() || top + height <= 0) {
                    continue;
                }
                for (var column = 0; column < Digits.GLOW_COLUMNS; column++) {
                    var left = x - Digits.GLOW_CENTER[0] + column * width - _left;
                    if (left < glow.getWidth() && left + width > 0) {
                        dc.drawBitmap(left, top, WatchUi.loadResource(
                            Digits.glow((_palette * Digits.GLOW_ROWS + row) * Digits.GLOW_COLUMNS + column)) as BitmapType);
                    }
                }
            }
        }

        protected function drawColor(dc as Dc) as Void {
            dc.drawBitmap(_left, _top, _glow as BufferedBitmap);
        }

        protected function drawBack(dc as Dc) as Void {
            (_ring as Ring).draw(dc);
            dc.drawBitmap2(_beamAt[0], _beamAt[1], _beam as BitmapType,
                           {:tintColor => pick(Digits.PALETTE_LIGHTS, BEAM_COLOR)});
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, accent(ICON_COLOR));
        }
    }
}
