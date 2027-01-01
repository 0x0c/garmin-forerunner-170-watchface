import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Math;

// 時の数字の中に描く天気の模様。座標は元の絵のもので、時の数字は y が72から192、x は97から293。
// 今の数字の大きさに縮め、傾いた数字では同じだけ傾ける
class Pattern {
    // WeatherSource のアイコンの番号
    static const THUNDER = 6;

    private const TOP = 72;
    private const HEIGHT = 120.0;
    private const MIDDLE = 195;
    private const LEFT = 80;
    private const RIGHT = 310;
    private const BOTTOM = 194;

    private const BLACK = Graphics.COLOR_BLACK;
    private const WHITE = Graphics.COLOR_WHITE;
    private const SUNLIGHT = 0xFFF3C4;
    private const PALE_CLOUD = 0xDFE5EA;
    private const RAIN_CLOUD = 0xAEB8C2;
    private const THUNDER_CLOUD = 0x8F99A6;
    private const BOLT = 0xFFE14A;
    private const EDGE = 2; // 雲の縁の黒い線の太さ

    private var _dc as Dc;
    private var _x as Number;
    private var _y as Number;
    private var _scale as Float;
    private var _tilt as Float;

    // zoneは Digits.HOUR_ZONES の1行。画面の座標に (dx, dy) を足した所に描く
    function initialize(dc as Dc, zone as Array<Number>, dx as Number, dy as Number) {
        _dc = dc;
        _x = MIDDLE + dx;
        _y = zone[0] + dy;
        _scale = (zone[1] - zone[0]) / HEIGHT;
        _tilt = zone[2] / 1000.0;
    }

    function draw(now as Now) as Void {
        switch (now.icon) {
            case 0:
                drawSky(now);
                break;
            case 1:
                drawSky(now);
                drawLowCloud();
                break;
            case 2:
                drawPuffs(150, PALE_CLOUD, 156, BOTTOM);
                break;
            case 3:
                drawFall(now, 118, false);
                drawPuffs(118, RAIN_CLOUD, 40, 120);
                break;
            case 4:
                drawSnow(now);
                break;
            case 5:
                drawFall(now, 118, true);
                drawPuffs(118, RAIN_CLOUD, 40, 120);
                break;
            case THUNDER:
                drawFall(now, 126, false);
                drawPuffs(126, THUNDER_CLOUD, 40, 128);
                break;
            case 7:
                for (var i = 0; i < 7; i++) {
                    var y = TOP + 22 + i * 14;
                    box(LEFT, y, RIGHT, y + 2 + i * 1.15, BLACK);
                }
                break;
            case 8:
                drawWind(now);
                break;
        }
    }

    // ---- 座標 ----

    private function place(x as Numeric, y as Numeric) as [Numeric, Numeric] {
        var across = (x - MIDDLE) * _scale;
        return [_x + across, _y + (y - TOP) * _scale - across * _tilt];
    }

    private function fill(points as Array<[Numeric, Numeric]>, color as Number) as Void {
        var placed = [] as Array<[Numeric, Numeric]>;
        for (var i = 0; i < points.size(); i++) {
            placed.add(place(points[i][0], points[i][1]));
        }
        _dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        _dc.fillPolygon(placed);
    }

    private function box(x0 as Numeric, y0 as Numeric, x1 as Numeric, y1 as Numeric, color as Number) as Void {
        fill([[x0, y0], [x1, y0], [x1, y1], [x0, y1]], color);
    }

    // fillCircleは中心と半径を整数に丸めるので、多角形で描く。円は傾けない
    private function disc(x as Numeric, y as Numeric, r as Numeric, color as Number) as Void {
        var at = place(x, y);
        var radius = r * _scale;
        var count = radius < 6 ? 12 : 32;
        var points = [] as Array<[Numeric, Numeric]>;
        for (var i = 0; i < count; i++) {
            var angle = 2 * Math.PI * i / count;
            points.add([at[0] + radius * Math.cos(angle), at[1] + radius * Math.sin(angle)]);
        }
        _dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        _dc.fillPolygon(points);
    }

    // 太さ width の線。長さは両端を width の半分ずつ延ばす
    private function line(x0 as Numeric, y0 as Numeric, x1 as Numeric, y1 as Numeric, width as Numeric) as Void {
        var length = Math.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0));
        var ux = (x1 - x0) / length * width / 2;
        var uy = (y1 - y0) / length * width / 2;
        fill([[x0 - ux - uy, y0 - uy + ux], [x1 + ux - uy, y1 + uy + ux],
              [x1 + ux + uy, y1 + uy - ux], [x0 - ux + uy, y0 - uy - ux]], BLACK);
    }

    // ---- 晴れ ----

    private function drawSky(now as Now) as Void {
        if (now.isNight) {
            drawMoon();
            return;
        }
        var uv = now.uv;
        var count = uv == null ? 0 : Math.round(uv).toNumber();
        var x = 291;
        var y = 66;
        for (var i = 0; i < count; i++) {
            var angle = Math.toRadians(98 + (i + 0.5) * 84 / count);
            var points = [] as Array<[Numeric, Numeric]>;
            var ends = [[-0.026, 29], [0.026, 29], [0.008, 165], [-0.008, 165]];
            for (var k = 0; k < ends.size(); k++) {
                var a = angle + ends[k][0];
                points.add([x + ends[k][1] * Math.cos(a), y + ends[k][1] * Math.sin(a)]);
            }
            fill(points, BLACK);
        }
        disc(x, y, 31, BLACK);
        disc(x, y, 26, SUNLIGHT);
    }

    private function drawMoon() as Void {
        crescent(30, 21, BLACK);
        crescent(27, 24, SUNLIGHT);
    }

    // 半径outerの円から、右上にずれた半径innerの円を除いた三日月
    private function crescent(outer as Number, inner as Number, color as Number) as Void {
        var x = 252;
        var y = 112;
        var distance = 15.0; // 2つの円の中心の間。右へ12、上へ9
        var way = -Math.atan2(9, 12);
        var open = Math.acos((distance * distance + outer * outer - inner * inner) / (2 * distance * outer));
        var back = Math.acos((distance * distance + inner * inner - outer * outer) / (2 * distance * inner));
        var points = [] as Array<[Numeric, Numeric]>;
        for (var i = 0; i <= 28; i++) {
            var angle = way + open + (2 * Math.PI - 2 * open) * i / 28;
            points.add([x + outer * Math.cos(angle), y + outer * Math.sin(angle)]);
        }
        for (var i = 1; i < 24; i++) {
            var angle = way + Math.PI + back - 2 * back * i / 24;
            points.add([x + 12 + inner * Math.cos(angle), y - 9 + inner * Math.sin(angle)]);
        }
        fill(points, color);
    }

    // ---- 雲 ----

    private function discs(shapes as Array<Array<Number>>, y as Number, color as Number, grow as Number) as Void {
        for (var i = 0; i < shapes.size(); i++) {
            disc(shapes[i][0], y + shapes[i][1], shapes[i][2] + grow, color);
        }
    }

    private function drawLowCloud() as Void {
        var shapes = [[104, 6, 18], [134, -4, 22], [166, 6, 18], [200, -6, 22], [234, 5, 19], [266, -2, 20],
                      [294, 6, 16]] as Array<Array<Number>>;
        discs(shapes, 178, BLACK, EDGE);
        discs(shapes, 178, PALE_CLOUD, 0);
        box(LEFT, 182, RIGHT, BOTTOM, PALE_CLOUD);
    }

    // 並んだ丸い雲と、その先を埋める四角
    private function drawPuffs(y as Number, color as Number, top as Number, bottom as Number) as Void {
        var shapes = [[104, 8, 22], [136, -6, 27], [170, 6, 22], [204, -10, 30], [240, 4, 24], [272, -4, 24],
                      [300, 8, 20]] as Array<Array<Number>>;
        discs(shapes, y, BLACK, EDGE);
        discs(shapes, y, color, 0);
        box(LEFT, top, RIGHT, bottom, color);
    }

    // ---- 降るもの ----

    // 列の数は降水確率、傾きは風の東西の強さに合わせる
    private function drawFall(now as Now, base as Number, hasGrains as Boolean) as Void {
        var chance = now.rain;
        var count = chance == null ? 2 : Math.round(chance / 10).toNumber();
        count = count < 2 ? 2 : count;
        var wind = now.wind;
        var bearing = now.bearing;
        var lean = wind == null || bearing == null ? 0.0 : -Math.sin(Math.toRadians(bearing)) * wind / 11;
        lean = lean > 0.8 ? 0.8 : lean < -0.8 ? -0.8 : lean;
        for (var i = 0; i < count * 4; i++) {
            var row = i / count;
            var x = 96 + i % count * 206.0 / count + row % 2 * 103.0 / count;
            var y = base + 16 + row * 22;
            if (hasGrains && (i + row) % 2 == 1) {
                disc(x, y + 6, 3.2, BLACK);
            } else {
                line(x, y, x + lean * 16, y + 13, 3.8);
            }
        }
    }

    private function drawSnow(now as Now) as Void {
        var chance = now.rain;
        var count = chance == null ? 0 : Math.round(chance * 0.62).toNumber();
        var last = Digits.FLAKES.length() / 8;
        count = count < 8 ? 8 : count > last ? last : count;
        for (var i = 0; i < count; i++) {
            disc(flake(i * 8, 3), flake(i * 8 + 3, 3), flake(i * 8 + 6, 2) / 10.0, BLACK);
        }
        drawDrift(-1.8, BLACK);
        drawDrift(0, WHITE);
    }

    private function flake(at as Number, length as Number) as Number {
        return (Digits.FLAKES.substring(at, at + length) as String).toNumber() as Number;
    }

    // 下に積もった雪。shiftは上端をずらす量
    private function drawDrift(shift as Numeric, color as Number) as Void {
        var points = [[LEFT, BOTTOM]] as Array<[Numeric, Numeric]>;
        for (var x = LEFT; x <= RIGHT; x += 5) {
            points.add([x, 168 + shift + 5 * Math.sin(x / 17.0) + 3 * Math.sin(x / 7.0)]);
        }
        points.add([RIGHT, BOTTOM]);
        fill(points, color);
    }

    private function drawWind(now as Now) as Void {
        var wind = now.wind;
        var count = wind == null ? 3 : Math.round(wind / 2).toNumber();
        count = count < 3 ? 3 : count > 8 ? 8 : count;
        var starts = [96, 128, 84, 150];
        var lengths = [150, 120, 170, 135];
        for (var i = 0; i < count; i++) {
            var y = TOP + 12 + (i + 0.5) * 104 / count;
            line(starts[i % 4], y, starts[i % 4] + lengths[i % 4], y, 2.6);
        }
    }

    function drawBolt() as Void {
        fill([[201.2, 109], [172.9, 160], [190.2, 160], [180.8, 201.8], [184.8, 203.4], [220.2, 142], [203.4, 142],
              [216.4, 109]], BLACK);
        fill([[203, 112], [178, 157], [194, 157], [185, 197], [215, 145], [199, 145], [212, 112]], BOLT);
    }
}
