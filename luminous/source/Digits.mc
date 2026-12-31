// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 数字の幅。大きさ(小、中、大)の順
    const WIDTHS = [68, 84, 96] as Array<Number>;

    // 数字の高さ
    const HEIGHTS = [81, 100, 112] as Array<Number>;

    // 左右の数字の間
    const GAPS = [6, 8, 8] as Array<Number>;

    // 時と分の間
    const ROW_GAPS = [6, 8, 8] as Array<Number>;

    // 傾き。右へ1画素進むと上がる量
    const SKEW = 0.00000;

    // 画像の種類の数
    const KINDS = 2;

    // 時に使う種類
    const HOUR_KIND = 0;

    // 分に使う種類
    const MINUTE_KIND = 0;

    // 分にも色の画像を使うか
    const MINUTE_COLORED = true;

    // 常時表示の輪郭の種類
    const LINE_KIND = 1;

    // ((大きさ * 3 + 太さ) * KINDS + 種類) * 10 + 数字
    function digit(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.PlateLightSmall0, Rez.Drawables.PlateLightSmall1, Rez.Drawables.PlateLightSmall2, Rez.Drawables.PlateLightSmall3, Rez.Drawables.PlateLightSmall4,
                        Rez.Drawables.PlateLightSmall5, Rez.Drawables.PlateLightSmall6, Rez.Drawables.PlateLightSmall7, Rez.Drawables.PlateLightSmall8, Rez.Drawables.PlateLightSmall9] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.LineLightSmall0, Rez.Drawables.LineLightSmall1, Rez.Drawables.LineLightSmall2, Rez.Drawables.LineLightSmall3, Rez.Drawables.LineLightSmall4,
                        Rez.Drawables.LineLightSmall5, Rez.Drawables.LineLightSmall6, Rez.Drawables.LineLightSmall7, Rez.Drawables.LineLightSmall8, Rez.Drawables.LineLightSmall9] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.PlateRegularSmall0, Rez.Drawables.PlateRegularSmall1, Rez.Drawables.PlateRegularSmall2, Rez.Drawables.PlateRegularSmall3, Rez.Drawables.PlateRegularSmall4,
                        Rez.Drawables.PlateRegularSmall5, Rez.Drawables.PlateRegularSmall6, Rez.Drawables.PlateRegularSmall7, Rez.Drawables.PlateRegularSmall8, Rez.Drawables.PlateRegularSmall9] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.LineRegularSmall0, Rez.Drawables.LineRegularSmall1, Rez.Drawables.LineRegularSmall2, Rez.Drawables.LineRegularSmall3, Rez.Drawables.LineRegularSmall4,
                        Rez.Drawables.LineRegularSmall5, Rez.Drawables.LineRegularSmall6, Rez.Drawables.LineRegularSmall7, Rez.Drawables.LineRegularSmall8, Rez.Drawables.LineRegularSmall9] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.PlateBoldSmall0, Rez.Drawables.PlateBoldSmall1, Rez.Drawables.PlateBoldSmall2, Rez.Drawables.PlateBoldSmall3, Rez.Drawables.PlateBoldSmall4,
                        Rez.Drawables.PlateBoldSmall5, Rez.Drawables.PlateBoldSmall6, Rez.Drawables.PlateBoldSmall7, Rez.Drawables.PlateBoldSmall8, Rez.Drawables.PlateBoldSmall9] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.LineBoldSmall0, Rez.Drawables.LineBoldSmall1, Rez.Drawables.LineBoldSmall2, Rez.Drawables.LineBoldSmall3, Rez.Drawables.LineBoldSmall4,
                        Rez.Drawables.LineBoldSmall5, Rez.Drawables.LineBoldSmall6, Rez.Drawables.LineBoldSmall7, Rez.Drawables.LineBoldSmall8, Rez.Drawables.LineBoldSmall9] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.PlateLightMedium0, Rez.Drawables.PlateLightMedium1, Rez.Drawables.PlateLightMedium2, Rez.Drawables.PlateLightMedium3, Rez.Drawables.PlateLightMedium4,
                        Rez.Drawables.PlateLightMedium5, Rez.Drawables.PlateLightMedium6, Rez.Drawables.PlateLightMedium7, Rez.Drawables.PlateLightMedium8, Rez.Drawables.PlateLightMedium9] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.LineLightMedium0, Rez.Drawables.LineLightMedium1, Rez.Drawables.LineLightMedium2, Rez.Drawables.LineLightMedium3, Rez.Drawables.LineLightMedium4,
                        Rez.Drawables.LineLightMedium5, Rez.Drawables.LineLightMedium6, Rez.Drawables.LineLightMedium7, Rez.Drawables.LineLightMedium8, Rez.Drawables.LineLightMedium9] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.PlateRegularMedium0, Rez.Drawables.PlateRegularMedium1, Rez.Drawables.PlateRegularMedium2, Rez.Drawables.PlateRegularMedium3, Rez.Drawables.PlateRegularMedium4,
                        Rez.Drawables.PlateRegularMedium5, Rez.Drawables.PlateRegularMedium6, Rez.Drawables.PlateRegularMedium7, Rez.Drawables.PlateRegularMedium8, Rez.Drawables.PlateRegularMedium9] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.LineRegularMedium0, Rez.Drawables.LineRegularMedium1, Rez.Drawables.LineRegularMedium2, Rez.Drawables.LineRegularMedium3, Rez.Drawables.LineRegularMedium4,
                        Rez.Drawables.LineRegularMedium5, Rez.Drawables.LineRegularMedium6, Rez.Drawables.LineRegularMedium7, Rez.Drawables.LineRegularMedium8, Rez.Drawables.LineRegularMedium9] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.PlateBoldMedium0, Rez.Drawables.PlateBoldMedium1, Rez.Drawables.PlateBoldMedium2, Rez.Drawables.PlateBoldMedium3, Rez.Drawables.PlateBoldMedium4,
                        Rez.Drawables.PlateBoldMedium5, Rez.Drawables.PlateBoldMedium6, Rez.Drawables.PlateBoldMedium7, Rez.Drawables.PlateBoldMedium8, Rez.Drawables.PlateBoldMedium9] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.LineBoldMedium0, Rez.Drawables.LineBoldMedium1, Rez.Drawables.LineBoldMedium2, Rez.Drawables.LineBoldMedium3, Rez.Drawables.LineBoldMedium4,
                        Rez.Drawables.LineBoldMedium5, Rez.Drawables.LineBoldMedium6, Rez.Drawables.LineBoldMedium7, Rez.Drawables.LineBoldMedium8, Rez.Drawables.LineBoldMedium9] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.PlateLightLarge0, Rez.Drawables.PlateLightLarge1, Rez.Drawables.PlateLightLarge2, Rez.Drawables.PlateLightLarge3, Rez.Drawables.PlateLightLarge4,
                        Rez.Drawables.PlateLightLarge5, Rez.Drawables.PlateLightLarge6, Rez.Drawables.PlateLightLarge7, Rez.Drawables.PlateLightLarge8, Rez.Drawables.PlateLightLarge9] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.LineLightLarge0, Rez.Drawables.LineLightLarge1, Rez.Drawables.LineLightLarge2, Rez.Drawables.LineLightLarge3, Rez.Drawables.LineLightLarge4,
                        Rez.Drawables.LineLightLarge5, Rez.Drawables.LineLightLarge6, Rez.Drawables.LineLightLarge7, Rez.Drawables.LineLightLarge8, Rez.Drawables.LineLightLarge9] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.PlateRegularLarge0, Rez.Drawables.PlateRegularLarge1, Rez.Drawables.PlateRegularLarge2, Rez.Drawables.PlateRegularLarge3, Rez.Drawables.PlateRegularLarge4,
                        Rez.Drawables.PlateRegularLarge5, Rez.Drawables.PlateRegularLarge6, Rez.Drawables.PlateRegularLarge7, Rez.Drawables.PlateRegularLarge8, Rez.Drawables.PlateRegularLarge9] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.LineRegularLarge0, Rez.Drawables.LineRegularLarge1, Rez.Drawables.LineRegularLarge2, Rez.Drawables.LineRegularLarge3, Rez.Drawables.LineRegularLarge4,
                        Rez.Drawables.LineRegularLarge5, Rez.Drawables.LineRegularLarge6, Rez.Drawables.LineRegularLarge7, Rez.Drawables.LineRegularLarge8, Rez.Drawables.LineRegularLarge9] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.PlateBoldLarge0, Rez.Drawables.PlateBoldLarge1, Rez.Drawables.PlateBoldLarge2, Rez.Drawables.PlateBoldLarge3, Rez.Drawables.PlateBoldLarge4,
                        Rez.Drawables.PlateBoldLarge5, Rez.Drawables.PlateBoldLarge6, Rez.Drawables.PlateBoldLarge7, Rez.Drawables.PlateBoldLarge8, Rez.Drawables.PlateBoldLarge9] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.LineBoldLarge0, Rez.Drawables.LineBoldLarge1, Rez.Drawables.LineBoldLarge2, Rez.Drawables.LineBoldLarge3, Rez.Drawables.LineBoldLarge4,
                        Rez.Drawables.LineBoldLarge5, Rez.Drawables.LineBoldLarge6, Rez.Drawables.LineBoldLarge7, Rez.Drawables.LineBoldLarge8, Rez.Drawables.LineBoldLarge9] as Array<ResourceId>)[i % 10];
        }
    }

    // 光の絵の中での、光の中心
    const GLOW_CENTER = [278, 294] as Array<Number>;

    // 分けた1枚の大きさ
    const GLOW_TILE = [144, 152] as Array<Number>;

    // 横に並ぶ数
    const GLOW_COLUMNS = 4;

    // 縦に並ぶ数
    const GLOW_ROWS = 4;

    // 光の絵。配色ごとに、左上から横に並ぶ
    function glow(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Glow0x0, Rez.Drawables.Glow0x1, Rez.Drawables.Glow0x2, Rez.Drawables.Glow0x3, Rez.Drawables.Glow1x0,
                        Rez.Drawables.Glow1x1, Rez.Drawables.Glow1x2, Rez.Drawables.Glow1x3, Rez.Drawables.Glow2x0, Rez.Drawables.Glow2x1] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Glow2x2, Rez.Drawables.Glow2x3, Rez.Drawables.Glow3x0, Rez.Drawables.Glow3x1, Rez.Drawables.Glow3x2,
                        Rez.Drawables.Glow3x3, Rez.Drawables.GlowOcean0x0, Rez.Drawables.GlowOcean0x1, Rez.Drawables.GlowOcean0x2, Rez.Drawables.GlowOcean0x3] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.GlowOcean1x0, Rez.Drawables.GlowOcean1x1, Rez.Drawables.GlowOcean1x2, Rez.Drawables.GlowOcean1x3, Rez.Drawables.GlowOcean2x0,
                        Rez.Drawables.GlowOcean2x1, Rez.Drawables.GlowOcean2x2, Rez.Drawables.GlowOcean2x3, Rez.Drawables.GlowOcean3x0, Rez.Drawables.GlowOcean3x1] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.GlowOcean3x2, Rez.Drawables.GlowOcean3x3, Rez.Drawables.GlowAurora0x0, Rez.Drawables.GlowAurora0x1, Rez.Drawables.GlowAurora0x2,
                        Rez.Drawables.GlowAurora0x3, Rez.Drawables.GlowAurora1x0, Rez.Drawables.GlowAurora1x1, Rez.Drawables.GlowAurora1x2, Rez.Drawables.GlowAurora1x3] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.GlowAurora2x0, Rez.Drawables.GlowAurora2x1, Rez.Drawables.GlowAurora2x2, Rez.Drawables.GlowAurora2x3, Rez.Drawables.GlowAurora3x0,
                        Rez.Drawables.GlowAurora3x1, Rez.Drawables.GlowAurora3x2, Rez.Drawables.GlowAurora3x3, Rez.Drawables.GlowForest0x0, Rez.Drawables.GlowForest0x1] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.GlowForest0x2, Rez.Drawables.GlowForest0x3, Rez.Drawables.GlowForest1x0, Rez.Drawables.GlowForest1x1, Rez.Drawables.GlowForest1x2,
                        Rez.Drawables.GlowForest1x3, Rez.Drawables.GlowForest2x0, Rez.Drawables.GlowForest2x1, Rez.Drawables.GlowForest2x2, Rez.Drawables.GlowForest2x3] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.GlowForest3x0, Rez.Drawables.GlowForest3x1, Rez.Drawables.GlowForest3x2, Rez.Drawables.GlowForest3x3, Rez.Drawables.GlowFlame0x0,
                        Rez.Drawables.GlowFlame0x1, Rez.Drawables.GlowFlame0x2, Rez.Drawables.GlowFlame0x3, Rez.Drawables.GlowFlame1x0, Rez.Drawables.GlowFlame1x1] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.GlowFlame1x2, Rez.Drawables.GlowFlame1x3, Rez.Drawables.GlowFlame2x0, Rez.Drawables.GlowFlame2x1, Rez.Drawables.GlowFlame2x2,
                        Rez.Drawables.GlowFlame2x3, Rez.Drawables.GlowFlame3x0, Rez.Drawables.GlowFlame3x1, Rez.Drawables.GlowFlame3x2, Rez.Drawables.GlowFlame3x3] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.GlowSakura0x0, Rez.Drawables.GlowSakura0x1, Rez.Drawables.GlowSakura0x2, Rez.Drawables.GlowSakura0x3, Rez.Drawables.GlowSakura1x0,
                        Rez.Drawables.GlowSakura1x1, Rez.Drawables.GlowSakura1x2, Rez.Drawables.GlowSakura1x3, Rez.Drawables.GlowSakura2x0, Rez.Drawables.GlowSakura2x1] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.GlowSakura2x2, Rez.Drawables.GlowSakura2x3, Rez.Drawables.GlowSakura3x0, Rez.Drawables.GlowSakura3x1, Rez.Drawables.GlowSakura3x2,
                        Rez.Drawables.GlowSakura3x3, Rez.Drawables.GlowMono0x0, Rez.Drawables.GlowMono0x1, Rez.Drawables.GlowMono0x2, Rez.Drawables.GlowMono0x3] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.GlowMono1x0, Rez.Drawables.GlowMono1x1, Rez.Drawables.GlowMono1x2, Rez.Drawables.GlowMono1x3, Rez.Drawables.GlowMono2x0,
                        Rez.Drawables.GlowMono2x1, Rez.Drawables.GlowMono2x2, Rez.Drawables.GlowMono2x3, Rez.Drawables.GlowMono3x0, Rez.Drawables.GlowMono3x1] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.GlowMono3x2, Rez.Drawables.GlowMono3x3, Rez.Drawables.GlowBlack0x0, Rez.Drawables.GlowBlack0x1, Rez.Drawables.GlowBlack0x2,
                        Rez.Drawables.GlowBlack0x3, Rez.Drawables.GlowBlack1x0, Rez.Drawables.GlowBlack1x1, Rez.Drawables.GlowBlack1x2, Rez.Drawables.GlowBlack1x3] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.GlowBlack2x0, Rez.Drawables.GlowBlack2x1, Rez.Drawables.GlowBlack2x2, Rez.Drawables.GlowBlack2x3, Rez.Drawables.GlowBlack3x0,
                        Rez.Drawables.GlowBlack3x1, Rez.Drawables.GlowBlack3x2, Rez.Drawables.GlowBlack3x3, Rez.Drawables.GlowWhitestone0x0, Rez.Drawables.GlowWhitestone0x1] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.GlowWhitestone0x2, Rez.Drawables.GlowWhitestone0x3, Rez.Drawables.GlowWhitestone1x0, Rez.Drawables.GlowWhitestone1x1, Rez.Drawables.GlowWhitestone1x2,
                        Rez.Drawables.GlowWhitestone1x3, Rez.Drawables.GlowWhitestone2x0, Rez.Drawables.GlowWhitestone2x1, Rez.Drawables.GlowWhitestone2x2, Rez.Drawables.GlowWhitestone2x3] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.GlowWhitestone3x0, Rez.Drawables.GlowWhitestone3x1, Rez.Drawables.GlowWhitestone3x2, Rez.Drawables.GlowWhitestone3x3, Rez.Drawables.GlowTealGreen0x0,
                        Rez.Drawables.GlowTealGreen0x1, Rez.Drawables.GlowTealGreen0x2, Rez.Drawables.GlowTealGreen0x3, Rez.Drawables.GlowTealGreen1x0, Rez.Drawables.GlowTealGreen1x1] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.GlowTealGreen1x2, Rez.Drawables.GlowTealGreen1x3, Rez.Drawables.GlowTealGreen2x0, Rez.Drawables.GlowTealGreen2x1, Rez.Drawables.GlowTealGreen2x2,
                        Rez.Drawables.GlowTealGreen2x3, Rez.Drawables.GlowTealGreen3x0, Rez.Drawables.GlowTealGreen3x1, Rez.Drawables.GlowTealGreen3x2, Rez.Drawables.GlowTealGreen3x3] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.GlowRedPink0x0, Rez.Drawables.GlowRedPink0x1, Rez.Drawables.GlowRedPink0x2, Rez.Drawables.GlowRedPink0x3, Rez.Drawables.GlowRedPink1x0,
                        Rez.Drawables.GlowRedPink1x1, Rez.Drawables.GlowRedPink1x2, Rez.Drawables.GlowRedPink1x3, Rez.Drawables.GlowRedPink2x0, Rez.Drawables.GlowRedPink2x1] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.GlowRedPink2x2, Rez.Drawables.GlowRedPink2x3, Rez.Drawables.GlowRedPink3x0, Rez.Drawables.GlowRedPink3x1, Rez.Drawables.GlowRedPink3x2,
                        Rez.Drawables.GlowRedPink3x3] as Array<ResourceId>)[i % 10];
        }
    }

    // 外周の絵の左上
    const RING_AT = [
        [95, 0],
        [195, 0],
        [35, 32],
        [291, 32],
        [4, 91],
        [353, 91],
        [35, 299],
        [291, 299],
        [95, 358],
        [195, 358],
    ] as Array<Array<Number>>;

    // 外周の絵。RING_AT の順
    function ring(i as Number) as ResourceId {
        switch (i / 10) {
            default:
                return ([Rez.Drawables.RingLeft0, Rez.Drawables.RingRight0, Rez.Drawables.RingLeft32, Rez.Drawables.RingRight32, Rez.Drawables.RingLeft91,
                        Rez.Drawables.RingRight91, Rez.Drawables.RingLeft299, Rez.Drawables.RingRight299, Rez.Drawables.RingLeft358, Rez.Drawables.RingRight358] as Array<ResourceId>)[i % 10];
        }
    }

    // 選べる配色ごとの、分を示す弧の色
    const PALETTE_LIGHTS = [0xA8F5E6, 0x8DFF9A, 0xF0F27A, 0xFFE04A, 0xFFE0E6, 0xFFFFFF, 0xF7FD7C, 0xF4F6F8, 0xECF1BB, 0xF8C454] as Array<Number>;

    // 分を示す弧の左上。分の順
    const BEAM_AT = [
        [158, 2],
        [178, 2],
        [198, 2],
        [217, 3],
        [236, 6],
        [254, 12],
        [272, 20],
        [289, 29],
        [305, 40],
        [319, 53],
        [333, 68],
        [344, 84],
        [355, 101],
        [363, 119],
        [370, 138],
        [374, 158],
        [370, 178],
        [363, 198],
        [355, 217],
        [344, 236],
        [333, 254],
        [319, 272],
        [305, 289],
        [289, 305],
        [272, 319],
        [254, 333],
        [236, 344],
        [217, 355],
        [198, 363],
        [178, 370],
        [158, 374],
        [138, 370],
        [119, 363],
        [101, 355],
        [84, 344],
        [68, 333],
        [53, 319],
        [40, 305],
        [29, 289],
        [20, 272],
        [12, 254],
        [6, 236],
        [3, 217],
        [2, 198],
        [2, 178],
        [2, 158],
        [2, 138],
        [2, 119],
        [3, 101],
        [6, 84],
        [12, 68],
        [20, 53],
        [29, 40],
        [40, 29],
        [53, 20],
        [68, 12],
        [84, 6],
        [101, 3],
        [119, 2],
        [138, 2],
    ] as Array<Array<Number>>;

    // 分を示す弧
    function beam(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Beam0, Rez.Drawables.Beam1, Rez.Drawables.Beam2, Rez.Drawables.Beam3, Rez.Drawables.Beam4,
                        Rez.Drawables.Beam5, Rez.Drawables.Beam6, Rez.Drawables.Beam7, Rez.Drawables.Beam8, Rez.Drawables.Beam9] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Beam10, Rez.Drawables.Beam11, Rez.Drawables.Beam12, Rez.Drawables.Beam13, Rez.Drawables.Beam14,
                        Rez.Drawables.Beam15, Rez.Drawables.Beam16, Rez.Drawables.Beam17, Rez.Drawables.Beam18, Rez.Drawables.Beam19] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.Beam20, Rez.Drawables.Beam21, Rez.Drawables.Beam22, Rez.Drawables.Beam23, Rez.Drawables.Beam24,
                        Rez.Drawables.Beam25, Rez.Drawables.Beam26, Rez.Drawables.Beam27, Rez.Drawables.Beam28, Rez.Drawables.Beam29] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.Beam30, Rez.Drawables.Beam31, Rez.Drawables.Beam32, Rez.Drawables.Beam33, Rez.Drawables.Beam34,
                        Rez.Drawables.Beam35, Rez.Drawables.Beam36, Rez.Drawables.Beam37, Rez.Drawables.Beam38, Rez.Drawables.Beam39] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.Beam40, Rez.Drawables.Beam41, Rez.Drawables.Beam42, Rez.Drawables.Beam43, Rez.Drawables.Beam44,
                        Rez.Drawables.Beam45, Rez.Drawables.Beam46, Rez.Drawables.Beam47, Rez.Drawables.Beam48, Rez.Drawables.Beam49] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.Beam50, Rez.Drawables.Beam51, Rez.Drawables.Beam52, Rez.Drawables.Beam53, Rez.Drawables.Beam54,
                        Rez.Drawables.Beam55, Rez.Drawables.Beam56, Rez.Drawables.Beam57, Rez.Drawables.Beam58, Rez.Drawables.Beam59] as Array<ResourceId>)[i % 10];
        }
    }

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;
}
