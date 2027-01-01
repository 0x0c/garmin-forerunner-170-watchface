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
    private var _bitmap as BufferedBitmap;
    private var _left as Number = 0; // 残りの回数
    private var _outer as Array<Array<String>> = []; // 4つの数字の、周りの線
    private var _inner as Array<Array<String>> = []; // 囲みの中の線。頭の1文字は、何本目の線か
    private var _xs as Array<Number> = [];
    private var _ys as Array<Number> = [];

    // 絵は、ほかの画像を読む前に作る。あとから作ると画像用のメモリーが細切れになり、大きな画像が入らなくなる。
    // 2枚持つので、透明度を省いてメモリーを減らす
    function initialize() {
        _bitmap = Graphics.createBufferedBitmap({
            :width => SIDE, :height => SIDE, :alphaBlending => Graphics.ALPHA_BLENDING_PARTIAL
        }).get() as BufferedBitmap;
    }

    function key() as Array<Number> {
        return _key;
    }

    function isDone() as Boolean {
        return _left == 0;
    }

    // 描きかけをやめて、線のデータを手放す
    function cancel() as Void {
        _key = [];
        _outer = [];
        _inner = [];
        _left = 0;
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
            var lines = linesOf(sets[i / 2] * 2 + digits[i] / 5, digits[i] % 5);
            _outer.add(lines.slice(0, Digits.ISOLINES));
            _inner.add(lines.slice(Digits.ISOLINES, null));
            _xs.add(cells[2 + 2 * i]);
            _ys.add(cells[3 + 2 * i]);
        }
        _left = STEPS;
    }

    // ひとつの数字の線。setは5つの数字の組の番号で、indexはその中の何番目か。
    // 組の文字列は、頭に数字ごとの長さが4桁ずつあり、どの線も ~ で終わる。
    // 組は大きいので、使う数字だけを切り出してすぐ手放す
    private function linesOf(set as Number, index as Number) as Array<String> {
        var five = WatchUi.loadResource(Digits.isolines(set)) as String;
        var from = 20;
        for (var i = 0; i < index; i++) {
            from += lengthAt(five, i);
        }
        var rest = five.substring(from, from + lengthAt(five, index)) as String;
        five = null;
        var lines = [] as Array<String>;
        for (var end = rest.find("~"); end != null; end = rest.find("~")) {
            lines.add(rest.substring(0, end) as String);
            rest = rest.substring(end + 1, rest.length()) as String;
        }
        return lines;
    }

    private function lengthAt(five as String, i as Number) as Number {
        return (five.substring(i * 4, i * 4 + 4) as String).toNumber() as Number;
    }

    // 残りのうち、いちばん外側の線を描く
    function step() as Void {
        var dc = _bitmap.getDc();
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
                var sides = unpack(i, _outer[i][line], 0);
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
            var holes = _inner[i];
            for (var k = 0; k < holes.size(); k++) {
                var line = (holes[k].substring(0, 1) as String).toNumber() as Number;
                var sides = unpack(i, holes[k], 1);
                dc.setColor(Digits.LINE_COLORS[_key[2]][line], Graphics.COLOR_TRANSPARENT);
                dc.fillPolygon(sides[0]);
                if (sides.size() > 1) {
                    dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_TRANSPARENT);
                    dc.fillPolygon(sides[1]);
                }
            }
        }
        // 描き終えたら、形はもう使わない
        _outer = [];
        _inner = [];
    }

    // 線の、数字に近い側と遠い側の縁の多角形。塗りつぶすものは、遠い側を返さない。
    // atは読み始める文字の番号。点の詰め方は tools/make_faces.py の pack_point にある
    private function unpack(digit as Number, line as String, at as Number) as Array<Array<Graphics.Point2D>> {
        var codes = line.toUtf8Array() as Array<Number>;
        var left = _xs[digit] - 128;
        var top = _ys[digit] - 128;
        var isLine = codes[at] != SOLID;
        if (!isLine) {
            at++;
        }
        var count = codes.size() / 4;
        var near = new Array<Graphics.Point2D>[count];
        var far = new Array<Graphics.Point2D>[isLine ? count : 0];
        for (var i = 0; i < count; i++) {
            // 4文字とも35からずれているので、まとめて引く
            var value = ((codes[at] * 90 + codes[at + 1]) * 90 + codes[at + 2]) * 90 + codes[at + 3] - 25801685;
            at += 4;
            var place = value / 225;
            var x = left + place / 450;
            var y = top + place % 450;
            near[i] = [x, y];
            if (isLine) {
                value %= 225;
                far[i] = [x + value / 15 - 7, y + value % 15 - 7];
            }
        }
        return isLine ? [near, far] : [near];
    }

    function draw(dc as Dc) as Void {
        dc.drawBitmap(0, 0, _bitmap);
    }
}
