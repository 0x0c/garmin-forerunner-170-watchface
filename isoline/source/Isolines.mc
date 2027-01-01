import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

// ある時刻の等高線を描いた、画面と同じ大きさの絵。
//
// 1本の線は、線の外側までの多角形を線の色で、内側までを黒で塗って作る。外側の線から順に、
// 4つの数字をまとめて塗り重ねると、数字どうしの線がつながる。数字の囲みの中の線だけは最後に描く。
// step() で1本ずつ描くので、画面を長く待たせない
class Isolines {
    // step() を呼ぶ回数。線ごとに1回と、囲みの中に1回
    static const STEPS = Digits.ISOLINES + 1;

    private const SIDE = 390;
    private const SOLID = 33; // 線ではなく塗りつぶす多角形の、頭の文字

    private var _key as Array<Number> = [];
    private var _bitmap as BufferedBitmap?;
    private var _left as Number = 0; // 残りの回数
    private var _outer as Array<Array<String>> = []; // 4つの数字の、周りの線
    private var _inner as Array<Array<Array<String>>> = []; // 囲みの中の線
    private var _xs as Array<Number> = [];
    private var _ys as Array<Number> = [];

    function key() as Array<Number> {
        return _key;
    }

    function isDone() as Boolean {
        return _left == 0;
    }

    // keyは時、分、配色と、数字の形を決める設定。cellsは Digits.cells の並び。
    // setsは、時と分の数字の組の番号
    function start(key as Array<Number>, cells as Array<Number>, sets as Array<Number>) as Void {
        var digits = [key[0] / 10, key[0] % 10, key[1] / 10, key[1] % 10];
        _key = key;
        _outer = [];
        _inner = [];
        _xs = [];
        _ys = [];
        for (var i = 0; i < 4; i++) {
            var five = WatchUi.loadResource(Digits.isolines(sets[i / 2] * 2 + digits[i] / 5)) as Array;
            var lines = five[digits[i] % 5] as Array;
            _outer.add(lines[0] as Array<String>);
            _inner.add(lines[1] as Array<Array<String>>);
            _xs.add(cells[2 + 2 * i]);
            _ys.add(cells[3 + 2 * i]);
        }
        _left = STEPS;
    }

    // 残りのうち、いちばん外側の線を描く
    function step() as Void {
        if (_bitmap == null) {
            _bitmap = Graphics.createBufferedBitmap({:width => SIDE, :height => SIDE}).get() as BufferedBitmap;
        }
        var dc = (_bitmap as BufferedBitmap).getDc();
        if (_left == STEPS) {
            dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
            dc.clear();
            dc.setAntiAlias(true);
        }
        _left--;
        if (_left > 0) {
            var line = _left - 1;
            var near = new Array<Array<Graphics.Point2D>>[4];
            dc.setColor(Digits.LINE_COLORS[_key[2]][line], Graphics.COLOR_TRANSPARENT);
            for (var i = 0; i < 4; i++) {
                var sides = unpack(i, _outer[i][line]);
                near[i] = sides[0];
                dc.fillPolygon(sides[1]);
            }
            dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
            for (var i = 0; i < 4; i++) {
                dc.fillPolygon(near[i]);
            }
            return;
        }
        for (var i = 0; i < 4; i++) {
            for (var line = 0; line < Digits.ISOLINES; line++) {
                var holes = _inner[i][line];
                for (var k = 0; k < holes.size(); k++) {
                    var sides = unpack(i, holes[k]);
                    dc.setColor(Digits.LINE_COLORS[_key[2]][line], Graphics.COLOR_TRANSPARENT);
                    dc.fillPolygon(sides[0]);
                    if (sides.size() > 1) {
                        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
                        dc.fillPolygon(sides[1]);
                    }
                }
            }
        }
        // 描き終えたら、形はもう使わない
        _outer = [];
        _inner = [];
    }

    // 線の、数字に近い側と遠い側の縁の多角形。塗りつぶすものは、遠い側を返さない。
    // 点の詰め方は tools/make_faces.py の pack_point にある
    private function unpack(digit as Number, line as String) as Array<Array<Graphics.Point2D>> {
        var codes = line.toUtf8Array() as Array<Number>;
        var left = _xs[digit] - 128;
        var top = _ys[digit] - 128;
        var at = codes[0] == SOLID ? 1 : 0;
        var isLine = at == 0;
        var count = codes.size() / 4;
        var near = new Array<Graphics.Point2D>[count];
        var far = new Array<Graphics.Point2D>[isLine ? count : 0];
        for (var i = 0; i < count; i++) {
            // 4文字とも35からずれているので、まとめて引く
            var value = ((codes[at] * 90 + codes[at + 1]) * 90 + codes[at + 2]) * 90 + codes[at + 3] - 25801685;
            at += 4;
            var x = left + value / 101250;
            var y = top + value / 225 % 450;
            near[i] = [x, y];
            if (isLine) {
                far[i] = [x + value / 15 % 15 - 7, y + value % 15 - 7];
            }
        }
        return isLine ? [near, far] : [near];
    }

    function draw(dc as Dc) as Void {
        dc.drawBitmap(0, 0, _bitmap as BufferedBitmap);
    }
}
