import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// アイソライン。数字の縁から同じ距離の線が、画面いっぱいに広がる
module Face {
    // 選ぶ前の大きさ、太さ、出す項目(心拍数、歩数、日付、電池、天気の順)
    const SIZE = DigitSettings.LARGE;
    const WEIGHT = DigitSettings.BOLD;
    const DATA = [false, false, true, false, false] as Array<Boolean>;
    const ROOMS = [2, 2, 2, 2] as Array<Number>; // 左、右、上、下に置ける数

    class View extends FaceView {
        private const ICON_COLOR = 0xFF8A1F;

        private var _now as Isolines = new Isolines(); // 今の分の線
        private var _next as Isolines = new Isolines(); // 次の分の線。分が変わる前に描いておく
        private var _nextHour as Number = 0; // 次の分の時刻
        private var _nextMinute as Number = 0;
        private var _nextKey as Array<Number> = [];

        function initialize() {
            FaceView.initialize();
            _data.isBacked = true; // 線と重なるので、線を隠して置く
        }

        protected function onMinute(hour as Number, minute as Number, newHour as Boolean) as Void {
            _nextMinute = (minute + 1) % 60;
            _nextHour = _nextMinute == 0 ? (hour + 1) % 24 : hour;
            _nextKey = keyOf(_nextHour, _nextMinute);
            var wanted = keyOf(hour, minute);
            if (!isSame(wanted, _now.key())) {
                var other = _now;
                _now = _next;
                _next = other;
                // 2枚分の線のデータは、メモリーに入りきらない
                if (!_next.isDone()) {
                    _next.cancel();
                }
                if (!isSame(wanted, _now.key())) {
                    start(_now, hour, minute);
                }
            }
            // 眠っている間は、次の分の絵をまとめて描いておく。
            // 2枚分を1度に描くと時計の制限を超えて止まるので、1枚分までにする
            if (_asleep) {
                for (var i = 0; i < Isolines.STEPS && work(); i++) {
                }
            }
        }

        // 時刻と、線の形や色を決める設定
        private function keyOf(hour as Number, minute as Number) as Array<Number> {
            return [shownHour(hour), minute, _palette, _layout, _shape, _weight];
        }

        private function start(lines as Isolines, hour as Number, minute as Number) as Void {
            // ナガレは、傾き0の所にだけ入っている
            var slant = _shape == DigitSettings.NAGARE ? 0 : _slant;
            var set = ((_shape * 2 + slant) * 3 + _size) * 3;
            lines.start(keyOf(hour, minute), Digits.cells(_layout),
                        [set + weightOf(HOUR), set + weightOf(MINUTE)]);
        }

        // 1段だけ描く。今の分を先に、終わっていれば次の分を描く。描くものがなければ偽
        private function work() as Boolean {
            if (!_now.isDone()) {
                _now.step();
                return true;
            }
            if (_next.isDone()) {
                if (isSame(_nextKey, _next.key())) {
                    return false;
                }
                start(_next, _nextHour, _nextMinute);
            }
            _next.step();
            return true;
        }

        // 線の絵を2枚持つので、画面の絵は持たない。3枚では画像用のメモリーの余裕がなくなり、
        // 足りなくなると、catch でも受けられないエラーで止まる

        protected function drawBack(dc as Dc) as Void {
            if (_now.isDone()) {
                _now.draw(dc);
            }
        }

        protected function paintDigits() as Void {
        }

        // 白い数字の画像を、線の上に直接置く
        protected function drawDigits(dc as Dc) as Void {
            drawPlain(dc, 0, 0, null);
        }

        // 線が描けていなくても、数字は先に出す。続きは次の画面の更新で1段ずつ描く
        protected function drawFront(dc as Dc) as Void {
            drawData(dc, CENTER, CENTER, accent(ICON_COLOR));
            var isWaiting = !_now.isDone();
            work();
            if (isWaiting) {
                WatchUi.requestUpdate();
            }
        }
    }
}
