import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// スコール。時の数字の中に今の天気が見える。色は、今日の最高気温から最低気温まで
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気予報の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [false, false, false, false, false] as Array<Boolean>;
    const ROOMS = [0, 0, 0, 0] as Array<Number>; // 左、右、上、下に置ける数

    class View extends WeatherFaceView {
        private var _tempFont as FontType;

        function initialize() {
            _tempFont = font(36);
            WeatherFaceView.initialize(21);
        }

        protected function imageOf(row as Number, index as Number) as ResourceId {
            return row == HOUR ? Digits.digit(index) : Digits.minuteDigit(index);
        }

        protected function cellsOf(row as Number) as Array<Number> {
            return row == HOUR ? FaceView.cellsOf(row) : Digits.minuteCells(_layout);
        }

        protected function paintBack(dc as Dc) as Void {
            if (isShown(NowSettings.TEMP)) {
                write(dc, 48, 140, _tempFont, _now.text(NowSettings.TEMP),
                      _now.temp == null ? WHITE : valueColor(NowSettings.TEMP), Graphics.TEXT_JUSTIFY_CENTER);
            }
            if (isShown(NowSettings.CONDITION)) {
                drawCondition(dc, 342, 140, WHITE);
            }
            drawColumn(dc, [NowSettings.FEELS, NowSettings.HUMIDITY, NowSettings.RAIN], 32, 182, 36);
            drawColumn(dc, [NowSettings.WIND, NowSettings.PRESSURE, NowSettings.UV], 317, 182, 36);
            drawHighAndLow(dc, 336, _valueFont);
        }

        protected function drawFront(dc as Dc) as Void {
            drawInFree(dc);
            drawRows(dc, 336, 331, 357);
        }

        // 時の数字の範囲に色と模様を描く。このあと、数字の形に穴の開いた板が重なる
        protected function drawColor(dc as Dc, dx as Number, dy as Number) as Void {
            var zone = Digits.HOUR_ZONES[_layout];
            dc.setAntiAlias(true);
            fillGradient(dc, 0, _block[2], zone[0] + dy, zone[1] + dy, 30);
            new Pattern(dc, zone, dx, dy).draw(_now);
        }

        // 稲妻は数字の間にもかかるので、板より後に描く
        protected function paintDigits() as Void {
            FaceView.paintDigits();
            if (_now.icon == Pattern.THUNDER) {
                var dc = (_digits as Graphics.BufferedBitmap).getDc();
                new Pattern(dc, Digits.HOUR_ZONES[_layout], -_block[0], -_block[1]).drawBolt();
            }
        }
    }
}
