import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;
import Toybox.WatchUi;

// パルス。60本の目盛りが、今の分を頂点に大きく波打つ
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD_LIGHT;
    const DATA = [false, false, true, false, false] as Array<Boolean>;

    class View extends FaceView {
        private const ICON_COLOR = 0xFF5A32;
        private const SHIFT = 20; // 数字を波から離す量
        private const LAYERS = 5; // 1分の波の絵の数
        private const RAIN = 100; // 降水確率。天気から分けて置くので、項目の番号とは別にする

        private var _ring as Ring?;
        private var _waves as Array<BitmapType> = []; // 重ねる順。最後は今の分の目盛り
        private var _minute as Number = 0;
        private var _side as Number = 1; // 値を置く側。波の反対で、1が右、-1が左
        private var _isWaveUpper as Boolean = true;

        function initialize() {
            FaceView.initialize();
        }

        function onLayout(dc as Dc) as Void {
            _ring = new Ring();
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            var angle = Math.toRadians(minute * 6);
            _dx = Math.round(-SHIFT * Math.sin(angle)).toNumber();
            _dy = Math.round(SHIFT * Math.cos(angle)).toNumber();
            _side = minute > 0 && minute < 30 ? -1 : 1;
            _isWaveUpper = minute <= 15 || minute >= 45;
            _minute = minute;
            _waves = [];
            // 元の色では波が白1色なので、間の3枚は要らない
            for (var i = 0; i < LAYERS; i += _palette == DigitSettings.ORIGINAL ? LAYERS - 1 : 1) {
                _waves.add(WatchUi.loadResource(Digits.wave(minute * LAYERS + i)) as BitmapType);
            }
        }

        protected function drawBack(dc as Dc) as Void {
            (_ring as Ring).draw(dc);
            for (var i = 0; i < _waves.size(); i++) {
                var layer = _waves.size() < LAYERS ? i * (LAYERS - 1) : i;
                var at = (_minute * LAYERS + layer) * 6;
                dc.drawBitmap2(place(at), place(at + 3), _waves[i],
                               {:tintColor => Digits.WAVE_COLORS[_palette][layer]});
            }
        }

        private function place(at as Number) as Number {
            return (Digits.WAVE_AT.substring(at, at + 3) as String).toNumber() as Number;
        }

        protected function paintDigits() as Void {
        }

        protected function drawDigits(dc as Dc) as Void {
            drawPlain(dc, _dx, _dy, null);
        }

        // 心拍数、歩数、日付は波の反対側に縦に並べ、電池は数字の上か下の、波のない方に置く。
        // 天気を出すときは、そこに天気を置き、電池は縦の並びに移す
        protected function drawFront(dc as Dc) as Void {
            var color = accent(ICON_COLOR);
            var white = Graphics.COLOR_WHITE;
            var hasWeather = _data.isShown(DataSettings.WEATHER);
            // 数字が大きいと、天気の行が外周の目盛りに届く。降水確率だけを縦の並びに移す
            var splitsRain = hasWeather && _size == DigitSettings.LARGE;
            var hasHeart = _data.isShown(DataSettings.HEART);

            // 縦の並び。上下の端は狭いので、幅の狭い項目が来る順にする
            var shown = [] as Array<Number>;
            if (hasHeart) {
                shown.add(DataSettings.HEART);
            } else if (splitsRain) {
                shown.add(RAIN);
            }
            if (_data.isShown(DataSettings.STEPS)) {
                shown.add(DataSettings.STEPS);
            }
            if (_data.isShown(DataSettings.DATE)) {
                shown.add(DataSettings.DATE);
            }
            if (hasWeather && _data.isShown(DataSettings.BATTERY)) {
                shown.add(DataSettings.BATTERY);
            }
            // 5つは入らない。全部の項目を大きい数字で出すときだけ、降水確率を省く
            if (hasHeart && splitsRain && shown.size() < 4) {
                shown.add(RAIN);
            }
            drawColumn(dc, shown, color);

            var x = CENTER + _dx;
            var space = Digits.DATA_DISTANCES[_layout];
            var y = CENTER + _dy + (_isWaveUpper ? space : -space);
            if (splitsRain) {
                _data.drawShortForecast(dc, x, y, color, white);
            } else {
                _data.drawLower(dc, x, y, color, white);
            }
        }

        private function drawColumn(dc as Dc, items as Array<Number>, color as Number) as Void {
            var count = items.size();
            var spacing = count > 3 ? 48 : 52;
            for (var i = 0; i < count; i++) {
                var y = spacing * (2 * i - count + 1) / 2;
                // 上下の端は、外周の目盛りに届かないよう内側に寄せる
                var x = CENTER + _side * (y > 60 || y < -60 ? 127 : y > 30 || y < -30 ? 138 : 146);
                if (items[i] == RAIN) {
                    _data.drawRain(dc, x, CENTER + y, color, Graphics.COLOR_WHITE);
                } else {
                    _data.draw(dc, items[i], x, CENTER + y, color, Graphics.COLOR_WHITE);
                }
            }
        }
    }
}
