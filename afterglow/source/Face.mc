import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// アフターグロウ。数字に斜めの切れ目が走り、外周は分に合わせて1周する
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.REGULAR;
    const DATA = [true, true, false, false, false] as Array<Boolean>;
    const ROOMS = [2, 2, 2, 2] as Array<Number>; // 左、右、上、下に置ける数

    class View extends ColorFaceView {
        private const ICON_COLOR = 0xFF8A4C;
        private const SECTORS = 12;

        private var _sectors as Array<BitmapType> = [];
        private var _loaded as Number = -1; // 読んである配色
        private var _tracks as Array<BitmapType> = []; // まだ塗っていない所。_firstTrack 番目から並ぶ
        private var _firstTrack as Number = 0;

        function initialize() {
            ColorFaceView.initialize();
        }

        protected function frameUse() as FrameUse {
            return FROM_SECOND;
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            if (_loaded != _palette) {
                _loaded = _palette;
                _sectors = [];
                for (var i = 0; i < SECTORS; i++) {
                    _sectors.add(WatchUi.loadResource(Digits.sector(_palette * SECTORS + i)) as BitmapType);
                }
            }
            _firstTrack = minute / 5;
            _tracks = [];
            for (var i = _firstTrack; i < SECTORS; i++) {
                var filled = i == _firstTrack ? minute % 5 : 0;
                _tracks.add(WatchUi.loadResource(Digits.track(i * 5 + filled)) as BitmapType);
            }
            ColorFaceView.onMinute(hour, minute, newHour);
        }

        protected function drawBack(dc as Dc) as Void {
            for (var i = 0; i < SECTORS; i++) {
                var at = Digits.SECTOR_AT[i];
                if (i <= _firstTrack) {
                    dc.drawBitmap(at[0], at[1], _sectors[i]);
                }
                if (i >= _firstTrack) {
                    dc.drawBitmap(at[0], at[1], _tracks[i - _firstTrack]);
                }
            }
        }

        // 切れ目は黒い絵
        protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
            ColorFaceView.drawColor(dc, dx, dy);
            drawOnColor(dc, Digits.cuts(_size), Digits.CUTS_AT[_size], dx, dy, Graphics.COLOR_WHITE);
        }

        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, CENTER, accent(ICON_COLOR));
        }
    }
}
