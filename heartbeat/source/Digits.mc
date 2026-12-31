// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 数字の幅。大きさ(小、中、大)の順
    const WIDTHS = [66, 80, 90] as Array<Number>;

    // 数字の高さ
    const HEIGHTS = [80, 96, 108] as Array<Number>;

    // 左右の数字の間
    const GAPS = [6, 8, 8] as Array<Number>;

    // 時と分の間
    const ROW_GAPS = [6, 8, 8] as Array<Number>;

    // 傾き。右へ1画素進むと上がる量
    const SKEW = 0.00000;

    // 画像の種類の数
    const KINDS = 3;

    // 時に使う種類
    const HOUR_KIND = 0;

    // 分に使う種類
    const MINUTE_KIND = 1;

    // 分にも色の画像を使うか
    const MINUTE_COLORED = false;

    // 常時表示の輪郭の種類
    const LINE_KIND = 2;

    // ((大きさ * 3 + 太さ) * KINDS + 種類) * 10 + 数字
    function digit(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.PlateLightSmall0, Rez.Drawables.PlateLightSmall1, Rez.Drawables.PlateLightSmall2, Rez.Drawables.PlateLightSmall3, Rez.Drawables.PlateLightSmall4,
                        Rez.Drawables.PlateLightSmall5, Rez.Drawables.PlateLightSmall6, Rez.Drawables.PlateLightSmall7, Rez.Drawables.PlateLightSmall8, Rez.Drawables.PlateLightSmall9] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.FillLightSmall0, Rez.Drawables.FillLightSmall1, Rez.Drawables.FillLightSmall2, Rez.Drawables.FillLightSmall3, Rez.Drawables.FillLightSmall4,
                        Rez.Drawables.FillLightSmall5, Rez.Drawables.FillLightSmall6, Rez.Drawables.FillLightSmall7, Rez.Drawables.FillLightSmall8, Rez.Drawables.FillLightSmall9] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.LineLightSmall0, Rez.Drawables.LineLightSmall1, Rez.Drawables.LineLightSmall2, Rez.Drawables.LineLightSmall3, Rez.Drawables.LineLightSmall4,
                        Rez.Drawables.LineLightSmall5, Rez.Drawables.LineLightSmall6, Rez.Drawables.LineLightSmall7, Rez.Drawables.LineLightSmall8, Rez.Drawables.LineLightSmall9] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.PlateRegularSmall0, Rez.Drawables.PlateRegularSmall1, Rez.Drawables.PlateRegularSmall2, Rez.Drawables.PlateRegularSmall3, Rez.Drawables.PlateRegularSmall4,
                        Rez.Drawables.PlateRegularSmall5, Rez.Drawables.PlateRegularSmall6, Rez.Drawables.PlateRegularSmall7, Rez.Drawables.PlateRegularSmall8, Rez.Drawables.PlateRegularSmall9] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.FillRegularSmall0, Rez.Drawables.FillRegularSmall1, Rez.Drawables.FillRegularSmall2, Rez.Drawables.FillRegularSmall3, Rez.Drawables.FillRegularSmall4,
                        Rez.Drawables.FillRegularSmall5, Rez.Drawables.FillRegularSmall6, Rez.Drawables.FillRegularSmall7, Rez.Drawables.FillRegularSmall8, Rez.Drawables.FillRegularSmall9] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.LineRegularSmall0, Rez.Drawables.LineRegularSmall1, Rez.Drawables.LineRegularSmall2, Rez.Drawables.LineRegularSmall3, Rez.Drawables.LineRegularSmall4,
                        Rez.Drawables.LineRegularSmall5, Rez.Drawables.LineRegularSmall6, Rez.Drawables.LineRegularSmall7, Rez.Drawables.LineRegularSmall8, Rez.Drawables.LineRegularSmall9] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.PlateBoldSmall0, Rez.Drawables.PlateBoldSmall1, Rez.Drawables.PlateBoldSmall2, Rez.Drawables.PlateBoldSmall3, Rez.Drawables.PlateBoldSmall4,
                        Rez.Drawables.PlateBoldSmall5, Rez.Drawables.PlateBoldSmall6, Rez.Drawables.PlateBoldSmall7, Rez.Drawables.PlateBoldSmall8, Rez.Drawables.PlateBoldSmall9] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.FillBoldSmall0, Rez.Drawables.FillBoldSmall1, Rez.Drawables.FillBoldSmall2, Rez.Drawables.FillBoldSmall3, Rez.Drawables.FillBoldSmall4,
                        Rez.Drawables.FillBoldSmall5, Rez.Drawables.FillBoldSmall6, Rez.Drawables.FillBoldSmall7, Rez.Drawables.FillBoldSmall8, Rez.Drawables.FillBoldSmall9] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.LineBoldSmall0, Rez.Drawables.LineBoldSmall1, Rez.Drawables.LineBoldSmall2, Rez.Drawables.LineBoldSmall3, Rez.Drawables.LineBoldSmall4,
                        Rez.Drawables.LineBoldSmall5, Rez.Drawables.LineBoldSmall6, Rez.Drawables.LineBoldSmall7, Rez.Drawables.LineBoldSmall8, Rez.Drawables.LineBoldSmall9] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.PlateLightMedium0, Rez.Drawables.PlateLightMedium1, Rez.Drawables.PlateLightMedium2, Rez.Drawables.PlateLightMedium3, Rez.Drawables.PlateLightMedium4,
                        Rez.Drawables.PlateLightMedium5, Rez.Drawables.PlateLightMedium6, Rez.Drawables.PlateLightMedium7, Rez.Drawables.PlateLightMedium8, Rez.Drawables.PlateLightMedium9] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.FillLightMedium0, Rez.Drawables.FillLightMedium1, Rez.Drawables.FillLightMedium2, Rez.Drawables.FillLightMedium3, Rez.Drawables.FillLightMedium4,
                        Rez.Drawables.FillLightMedium5, Rez.Drawables.FillLightMedium6, Rez.Drawables.FillLightMedium7, Rez.Drawables.FillLightMedium8, Rez.Drawables.FillLightMedium9] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.LineLightMedium0, Rez.Drawables.LineLightMedium1, Rez.Drawables.LineLightMedium2, Rez.Drawables.LineLightMedium3, Rez.Drawables.LineLightMedium4,
                        Rez.Drawables.LineLightMedium5, Rez.Drawables.LineLightMedium6, Rez.Drawables.LineLightMedium7, Rez.Drawables.LineLightMedium8, Rez.Drawables.LineLightMedium9] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.PlateRegularMedium0, Rez.Drawables.PlateRegularMedium1, Rez.Drawables.PlateRegularMedium2, Rez.Drawables.PlateRegularMedium3, Rez.Drawables.PlateRegularMedium4,
                        Rez.Drawables.PlateRegularMedium5, Rez.Drawables.PlateRegularMedium6, Rez.Drawables.PlateRegularMedium7, Rez.Drawables.PlateRegularMedium8, Rez.Drawables.PlateRegularMedium9] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.FillRegularMedium0, Rez.Drawables.FillRegularMedium1, Rez.Drawables.FillRegularMedium2, Rez.Drawables.FillRegularMedium3, Rez.Drawables.FillRegularMedium4,
                        Rez.Drawables.FillRegularMedium5, Rez.Drawables.FillRegularMedium6, Rez.Drawables.FillRegularMedium7, Rez.Drawables.FillRegularMedium8, Rez.Drawables.FillRegularMedium9] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.LineRegularMedium0, Rez.Drawables.LineRegularMedium1, Rez.Drawables.LineRegularMedium2, Rez.Drawables.LineRegularMedium3, Rez.Drawables.LineRegularMedium4,
                        Rez.Drawables.LineRegularMedium5, Rez.Drawables.LineRegularMedium6, Rez.Drawables.LineRegularMedium7, Rez.Drawables.LineRegularMedium8, Rez.Drawables.LineRegularMedium9] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.PlateBoldMedium0, Rez.Drawables.PlateBoldMedium1, Rez.Drawables.PlateBoldMedium2, Rez.Drawables.PlateBoldMedium3, Rez.Drawables.PlateBoldMedium4,
                        Rez.Drawables.PlateBoldMedium5, Rez.Drawables.PlateBoldMedium6, Rez.Drawables.PlateBoldMedium7, Rez.Drawables.PlateBoldMedium8, Rez.Drawables.PlateBoldMedium9] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.FillBoldMedium0, Rez.Drawables.FillBoldMedium1, Rez.Drawables.FillBoldMedium2, Rez.Drawables.FillBoldMedium3, Rez.Drawables.FillBoldMedium4,
                        Rez.Drawables.FillBoldMedium5, Rez.Drawables.FillBoldMedium6, Rez.Drawables.FillBoldMedium7, Rez.Drawables.FillBoldMedium8, Rez.Drawables.FillBoldMedium9] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.LineBoldMedium0, Rez.Drawables.LineBoldMedium1, Rez.Drawables.LineBoldMedium2, Rez.Drawables.LineBoldMedium3, Rez.Drawables.LineBoldMedium4,
                        Rez.Drawables.LineBoldMedium5, Rez.Drawables.LineBoldMedium6, Rez.Drawables.LineBoldMedium7, Rez.Drawables.LineBoldMedium8, Rez.Drawables.LineBoldMedium9] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.PlateLightLarge0, Rez.Drawables.PlateLightLarge1, Rez.Drawables.PlateLightLarge2, Rez.Drawables.PlateLightLarge3, Rez.Drawables.PlateLightLarge4,
                        Rez.Drawables.PlateLightLarge5, Rez.Drawables.PlateLightLarge6, Rez.Drawables.PlateLightLarge7, Rez.Drawables.PlateLightLarge8, Rez.Drawables.PlateLightLarge9] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.FillLightLarge0, Rez.Drawables.FillLightLarge1, Rez.Drawables.FillLightLarge2, Rez.Drawables.FillLightLarge3, Rez.Drawables.FillLightLarge4,
                        Rez.Drawables.FillLightLarge5, Rez.Drawables.FillLightLarge6, Rez.Drawables.FillLightLarge7, Rez.Drawables.FillLightLarge8, Rez.Drawables.FillLightLarge9] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.LineLightLarge0, Rez.Drawables.LineLightLarge1, Rez.Drawables.LineLightLarge2, Rez.Drawables.LineLightLarge3, Rez.Drawables.LineLightLarge4,
                        Rez.Drawables.LineLightLarge5, Rez.Drawables.LineLightLarge6, Rez.Drawables.LineLightLarge7, Rez.Drawables.LineLightLarge8, Rez.Drawables.LineLightLarge9] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.PlateRegularLarge0, Rez.Drawables.PlateRegularLarge1, Rez.Drawables.PlateRegularLarge2, Rez.Drawables.PlateRegularLarge3, Rez.Drawables.PlateRegularLarge4,
                        Rez.Drawables.PlateRegularLarge5, Rez.Drawables.PlateRegularLarge6, Rez.Drawables.PlateRegularLarge7, Rez.Drawables.PlateRegularLarge8, Rez.Drawables.PlateRegularLarge9] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.FillRegularLarge0, Rez.Drawables.FillRegularLarge1, Rez.Drawables.FillRegularLarge2, Rez.Drawables.FillRegularLarge3, Rez.Drawables.FillRegularLarge4,
                        Rez.Drawables.FillRegularLarge5, Rez.Drawables.FillRegularLarge6, Rez.Drawables.FillRegularLarge7, Rez.Drawables.FillRegularLarge8, Rez.Drawables.FillRegularLarge9] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.LineRegularLarge0, Rez.Drawables.LineRegularLarge1, Rez.Drawables.LineRegularLarge2, Rez.Drawables.LineRegularLarge3, Rez.Drawables.LineRegularLarge4,
                        Rez.Drawables.LineRegularLarge5, Rez.Drawables.LineRegularLarge6, Rez.Drawables.LineRegularLarge7, Rez.Drawables.LineRegularLarge8, Rez.Drawables.LineRegularLarge9] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.PlateBoldLarge0, Rez.Drawables.PlateBoldLarge1, Rez.Drawables.PlateBoldLarge2, Rez.Drawables.PlateBoldLarge3, Rez.Drawables.PlateBoldLarge4,
                        Rez.Drawables.PlateBoldLarge5, Rez.Drawables.PlateBoldLarge6, Rez.Drawables.PlateBoldLarge7, Rez.Drawables.PlateBoldLarge8, Rez.Drawables.PlateBoldLarge9] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.FillBoldLarge0, Rez.Drawables.FillBoldLarge1, Rez.Drawables.FillBoldLarge2, Rez.Drawables.FillBoldLarge3, Rez.Drawables.FillBoldLarge4,
                        Rez.Drawables.FillBoldLarge5, Rez.Drawables.FillBoldLarge6, Rez.Drawables.FillBoldLarge7, Rez.Drawables.FillBoldLarge8, Rez.Drawables.FillBoldLarge9] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.LineBoldLarge0, Rez.Drawables.LineBoldLarge1, Rez.Drawables.LineBoldLarge2, Rez.Drawables.LineBoldLarge3, Rez.Drawables.LineBoldLarge4,
                        Rez.Drawables.LineBoldLarge5, Rez.Drawables.LineBoldLarge6, Rez.Drawables.LineBoldLarge7, Rez.Drawables.LineBoldLarge8, Rez.Drawables.LineBoldLarge9] as Array<ResourceId>)[i % 10];
        }
    }

    // 1つの大きさの、色の画像の数
    const COLORS = 7;

    // そのうち、元の色の数。残りは選べる配色で、1つにつき PALETTE_VARIANTS 枚
    const OWN_COLORS = 1;

    // 選べる配色1つの、色の画像の数
    const PALETTE_VARIANTS = 1;

    // 色の画像の左上。大きさの順
    const COLOR_AT = [
        [125, 111],
        [110, 94],
        [100, 82],
    ] as Array<Array<Number>>;

    // 大きさ * COLORS + 種類
    function color(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.ColorSmall0, Rez.Drawables.ColorOceanSmall0, Rez.Drawables.ColorAuroraSmall0, Rez.Drawables.ColorForestSmall0, Rez.Drawables.ColorFlameSmall0,
                        Rez.Drawables.ColorSakuraSmall0, Rez.Drawables.ColorMonoSmall0, Rez.Drawables.ColorMedium0, Rez.Drawables.ColorOceanMedium0, Rez.Drawables.ColorAuroraMedium0] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.ColorForestMedium0, Rez.Drawables.ColorFlameMedium0, Rez.Drawables.ColorSakuraMedium0, Rez.Drawables.ColorMonoMedium0, Rez.Drawables.ColorLarge0,
                        Rez.Drawables.ColorOceanLarge0, Rez.Drawables.ColorAuroraLarge0, Rez.Drawables.ColorForestLarge0, Rez.Drawables.ColorFlameLarge0, Rez.Drawables.ColorSakuraLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.ColorMonoLarge0] as Array<ResourceId>)[i % 10];
        }
    }

    // 外周の絵の左上
    const RING_AT = [
        [98, 0],
        [195, 0],
        [39, 37],
        [302, 37],
        [3, 88],
        [353, 88],
        [39, 302],
        [302, 302],
        [98, 353],
        [195, 353],
    ] as Array<Array<Number>>;

    // 外周の絵。RING_AT の順
    function ring(i as Number) as ResourceId {
        switch (i / 10) {
            default:
                return ([Rez.Drawables.RingLeft0, Rez.Drawables.RingRight0, Rez.Drawables.RingLeft37, Rez.Drawables.RingRight37, Rez.Drawables.RingLeft88,
                        Rez.Drawables.RingRight88, Rez.Drawables.RingLeft302, Rez.Drawables.RingRight302, Rez.Drawables.RingLeft353, Rez.Drawables.RingRight353] as Array<ResourceId>)[i % 10];
        }
    }

    // 波の絵の左上。分の順
    const WAVE_AT = [
        [38, 1],
        [50, 1],
        [65, 1],
        [80, 1],
        [98, 1],
        [116, 1],
        [135, 1],
        [154, 1],
        [174, 1],
        [195, 1],
        [213, 2],
        [232, 5],
        [250, 10],
        [268, 17],
        [284, 26],
        [300, 38],
        [284, 50],
        [268, 65],
        [250, 80],
        [232, 97],
        [213, 116],
        [195, 135],
        [174, 154],
        [154, 174],
        [135, 195],
        [116, 213],
        [97, 232],
        [80, 250],
        [65, 268],
        [50, 284],
        [38, 300],
        [26, 284],
        [17, 268],
        [10, 250],
        [5, 232],
        [2, 213],
        [1, 195],
        [1, 174],
        [1, 154],
        [1, 135],
        [1, 116],
        [1, 97],
        [1, 80],
        [1, 65],
        [1, 50],
        [1, 38],
        [1, 26],
        [1, 17],
        [1, 10],
        [1, 5],
        [1, 2],
        [1, 1],
        [1, 1],
        [1, 1],
        [1, 1],
        [2, 1],
        [5, 1],
        [10, 1],
        [17, 1],
        [26, 1],
    ] as Array<Array<Number>>;

    // 波の絵。その範囲の外周の目盛りも含む。配色 * 60 + 分
    function wave(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Wave0, Rez.Drawables.Wave1, Rez.Drawables.Wave2, Rez.Drawables.Wave3, Rez.Drawables.Wave4,
                        Rez.Drawables.Wave5, Rez.Drawables.Wave6, Rez.Drawables.Wave7, Rez.Drawables.Wave8, Rez.Drawables.Wave9] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Wave10, Rez.Drawables.Wave11, Rez.Drawables.Wave12, Rez.Drawables.Wave13, Rez.Drawables.Wave14,
                        Rez.Drawables.Wave15, Rez.Drawables.Wave16, Rez.Drawables.Wave17, Rez.Drawables.Wave18, Rez.Drawables.Wave19] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.Wave20, Rez.Drawables.Wave21, Rez.Drawables.Wave22, Rez.Drawables.Wave23, Rez.Drawables.Wave24,
                        Rez.Drawables.Wave25, Rez.Drawables.Wave26, Rez.Drawables.Wave27, Rez.Drawables.Wave28, Rez.Drawables.Wave29] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.Wave30, Rez.Drawables.Wave31, Rez.Drawables.Wave32, Rez.Drawables.Wave33, Rez.Drawables.Wave34,
                        Rez.Drawables.Wave35, Rez.Drawables.Wave36, Rez.Drawables.Wave37, Rez.Drawables.Wave38, Rez.Drawables.Wave39] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.Wave40, Rez.Drawables.Wave41, Rez.Drawables.Wave42, Rez.Drawables.Wave43, Rez.Drawables.Wave44,
                        Rez.Drawables.Wave45, Rez.Drawables.Wave46, Rez.Drawables.Wave47, Rez.Drawables.Wave48, Rez.Drawables.Wave49] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.Wave50, Rez.Drawables.Wave51, Rez.Drawables.Wave52, Rez.Drawables.Wave53, Rez.Drawables.Wave54,
                        Rez.Drawables.Wave55, Rez.Drawables.Wave56, Rez.Drawables.Wave57, Rez.Drawables.Wave58, Rez.Drawables.Wave59] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.WaveOcean0, Rez.Drawables.WaveOcean1, Rez.Drawables.WaveOcean2, Rez.Drawables.WaveOcean3, Rez.Drawables.WaveOcean4,
                        Rez.Drawables.WaveOcean5, Rez.Drawables.WaveOcean6, Rez.Drawables.WaveOcean7, Rez.Drawables.WaveOcean8, Rez.Drawables.WaveOcean9] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.WaveOcean10, Rez.Drawables.WaveOcean11, Rez.Drawables.WaveOcean12, Rez.Drawables.WaveOcean13, Rez.Drawables.WaveOcean14,
                        Rez.Drawables.WaveOcean15, Rez.Drawables.WaveOcean16, Rez.Drawables.WaveOcean17, Rez.Drawables.WaveOcean18, Rez.Drawables.WaveOcean19] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.WaveOcean20, Rez.Drawables.WaveOcean21, Rez.Drawables.WaveOcean22, Rez.Drawables.WaveOcean23, Rez.Drawables.WaveOcean24,
                        Rez.Drawables.WaveOcean25, Rez.Drawables.WaveOcean26, Rez.Drawables.WaveOcean27, Rez.Drawables.WaveOcean28, Rez.Drawables.WaveOcean29] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.WaveOcean30, Rez.Drawables.WaveOcean31, Rez.Drawables.WaveOcean32, Rez.Drawables.WaveOcean33, Rez.Drawables.WaveOcean34,
                        Rez.Drawables.WaveOcean35, Rez.Drawables.WaveOcean36, Rez.Drawables.WaveOcean37, Rez.Drawables.WaveOcean38, Rez.Drawables.WaveOcean39] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.WaveOcean40, Rez.Drawables.WaveOcean41, Rez.Drawables.WaveOcean42, Rez.Drawables.WaveOcean43, Rez.Drawables.WaveOcean44,
                        Rez.Drawables.WaveOcean45, Rez.Drawables.WaveOcean46, Rez.Drawables.WaveOcean47, Rez.Drawables.WaveOcean48, Rez.Drawables.WaveOcean49] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.WaveOcean50, Rez.Drawables.WaveOcean51, Rez.Drawables.WaveOcean52, Rez.Drawables.WaveOcean53, Rez.Drawables.WaveOcean54,
                        Rez.Drawables.WaveOcean55, Rez.Drawables.WaveOcean56, Rez.Drawables.WaveOcean57, Rez.Drawables.WaveOcean58, Rez.Drawables.WaveOcean59] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.WaveAurora0, Rez.Drawables.WaveAurora1, Rez.Drawables.WaveAurora2, Rez.Drawables.WaveAurora3, Rez.Drawables.WaveAurora4,
                        Rez.Drawables.WaveAurora5, Rez.Drawables.WaveAurora6, Rez.Drawables.WaveAurora7, Rez.Drawables.WaveAurora8, Rez.Drawables.WaveAurora9] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.WaveAurora10, Rez.Drawables.WaveAurora11, Rez.Drawables.WaveAurora12, Rez.Drawables.WaveAurora13, Rez.Drawables.WaveAurora14,
                        Rez.Drawables.WaveAurora15, Rez.Drawables.WaveAurora16, Rez.Drawables.WaveAurora17, Rez.Drawables.WaveAurora18, Rez.Drawables.WaveAurora19] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.WaveAurora20, Rez.Drawables.WaveAurora21, Rez.Drawables.WaveAurora22, Rez.Drawables.WaveAurora23, Rez.Drawables.WaveAurora24,
                        Rez.Drawables.WaveAurora25, Rez.Drawables.WaveAurora26, Rez.Drawables.WaveAurora27, Rez.Drawables.WaveAurora28, Rez.Drawables.WaveAurora29] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.WaveAurora30, Rez.Drawables.WaveAurora31, Rez.Drawables.WaveAurora32, Rez.Drawables.WaveAurora33, Rez.Drawables.WaveAurora34,
                        Rez.Drawables.WaveAurora35, Rez.Drawables.WaveAurora36, Rez.Drawables.WaveAurora37, Rez.Drawables.WaveAurora38, Rez.Drawables.WaveAurora39] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.WaveAurora40, Rez.Drawables.WaveAurora41, Rez.Drawables.WaveAurora42, Rez.Drawables.WaveAurora43, Rez.Drawables.WaveAurora44,
                        Rez.Drawables.WaveAurora45, Rez.Drawables.WaveAurora46, Rez.Drawables.WaveAurora47, Rez.Drawables.WaveAurora48, Rez.Drawables.WaveAurora49] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.WaveAurora50, Rez.Drawables.WaveAurora51, Rez.Drawables.WaveAurora52, Rez.Drawables.WaveAurora53, Rez.Drawables.WaveAurora54,
                        Rez.Drawables.WaveAurora55, Rez.Drawables.WaveAurora56, Rez.Drawables.WaveAurora57, Rez.Drawables.WaveAurora58, Rez.Drawables.WaveAurora59] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.WaveForest0, Rez.Drawables.WaveForest1, Rez.Drawables.WaveForest2, Rez.Drawables.WaveForest3, Rez.Drawables.WaveForest4,
                        Rez.Drawables.WaveForest5, Rez.Drawables.WaveForest6, Rez.Drawables.WaveForest7, Rez.Drawables.WaveForest8, Rez.Drawables.WaveForest9] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.WaveForest10, Rez.Drawables.WaveForest11, Rez.Drawables.WaveForest12, Rez.Drawables.WaveForest13, Rez.Drawables.WaveForest14,
                        Rez.Drawables.WaveForest15, Rez.Drawables.WaveForest16, Rez.Drawables.WaveForest17, Rez.Drawables.WaveForest18, Rez.Drawables.WaveForest19] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.WaveForest20, Rez.Drawables.WaveForest21, Rez.Drawables.WaveForest22, Rez.Drawables.WaveForest23, Rez.Drawables.WaveForest24,
                        Rez.Drawables.WaveForest25, Rez.Drawables.WaveForest26, Rez.Drawables.WaveForest27, Rez.Drawables.WaveForest28, Rez.Drawables.WaveForest29] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.WaveForest30, Rez.Drawables.WaveForest31, Rez.Drawables.WaveForest32, Rez.Drawables.WaveForest33, Rez.Drawables.WaveForest34,
                        Rez.Drawables.WaveForest35, Rez.Drawables.WaveForest36, Rez.Drawables.WaveForest37, Rez.Drawables.WaveForest38, Rez.Drawables.WaveForest39] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.WaveForest40, Rez.Drawables.WaveForest41, Rez.Drawables.WaveForest42, Rez.Drawables.WaveForest43, Rez.Drawables.WaveForest44,
                        Rez.Drawables.WaveForest45, Rez.Drawables.WaveForest46, Rez.Drawables.WaveForest47, Rez.Drawables.WaveForest48, Rez.Drawables.WaveForest49] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.WaveForest50, Rez.Drawables.WaveForest51, Rez.Drawables.WaveForest52, Rez.Drawables.WaveForest53, Rez.Drawables.WaveForest54,
                        Rez.Drawables.WaveForest55, Rez.Drawables.WaveForest56, Rez.Drawables.WaveForest57, Rez.Drawables.WaveForest58, Rez.Drawables.WaveForest59] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.WaveFlame0, Rez.Drawables.WaveFlame1, Rez.Drawables.WaveFlame2, Rez.Drawables.WaveFlame3, Rez.Drawables.WaveFlame4,
                        Rez.Drawables.WaveFlame5, Rez.Drawables.WaveFlame6, Rez.Drawables.WaveFlame7, Rez.Drawables.WaveFlame8, Rez.Drawables.WaveFlame9] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.WaveFlame10, Rez.Drawables.WaveFlame11, Rez.Drawables.WaveFlame12, Rez.Drawables.WaveFlame13, Rez.Drawables.WaveFlame14,
                        Rez.Drawables.WaveFlame15, Rez.Drawables.WaveFlame16, Rez.Drawables.WaveFlame17, Rez.Drawables.WaveFlame18, Rez.Drawables.WaveFlame19] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.WaveFlame20, Rez.Drawables.WaveFlame21, Rez.Drawables.WaveFlame22, Rez.Drawables.WaveFlame23, Rez.Drawables.WaveFlame24,
                        Rez.Drawables.WaveFlame25, Rez.Drawables.WaveFlame26, Rez.Drawables.WaveFlame27, Rez.Drawables.WaveFlame28, Rez.Drawables.WaveFlame29] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.WaveFlame30, Rez.Drawables.WaveFlame31, Rez.Drawables.WaveFlame32, Rez.Drawables.WaveFlame33, Rez.Drawables.WaveFlame34,
                        Rez.Drawables.WaveFlame35, Rez.Drawables.WaveFlame36, Rez.Drawables.WaveFlame37, Rez.Drawables.WaveFlame38, Rez.Drawables.WaveFlame39] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.WaveFlame40, Rez.Drawables.WaveFlame41, Rez.Drawables.WaveFlame42, Rez.Drawables.WaveFlame43, Rez.Drawables.WaveFlame44,
                        Rez.Drawables.WaveFlame45, Rez.Drawables.WaveFlame46, Rez.Drawables.WaveFlame47, Rez.Drawables.WaveFlame48, Rez.Drawables.WaveFlame49] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.WaveFlame50, Rez.Drawables.WaveFlame51, Rez.Drawables.WaveFlame52, Rez.Drawables.WaveFlame53, Rez.Drawables.WaveFlame54,
                        Rez.Drawables.WaveFlame55, Rez.Drawables.WaveFlame56, Rez.Drawables.WaveFlame57, Rez.Drawables.WaveFlame58, Rez.Drawables.WaveFlame59] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.WaveSakura0, Rez.Drawables.WaveSakura1, Rez.Drawables.WaveSakura2, Rez.Drawables.WaveSakura3, Rez.Drawables.WaveSakura4,
                        Rez.Drawables.WaveSakura5, Rez.Drawables.WaveSakura6, Rez.Drawables.WaveSakura7, Rez.Drawables.WaveSakura8, Rez.Drawables.WaveSakura9] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.WaveSakura10, Rez.Drawables.WaveSakura11, Rez.Drawables.WaveSakura12, Rez.Drawables.WaveSakura13, Rez.Drawables.WaveSakura14,
                        Rez.Drawables.WaveSakura15, Rez.Drawables.WaveSakura16, Rez.Drawables.WaveSakura17, Rez.Drawables.WaveSakura18, Rez.Drawables.WaveSakura19] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.WaveSakura20, Rez.Drawables.WaveSakura21, Rez.Drawables.WaveSakura22, Rez.Drawables.WaveSakura23, Rez.Drawables.WaveSakura24,
                        Rez.Drawables.WaveSakura25, Rez.Drawables.WaveSakura26, Rez.Drawables.WaveSakura27, Rez.Drawables.WaveSakura28, Rez.Drawables.WaveSakura29] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.WaveSakura30, Rez.Drawables.WaveSakura31, Rez.Drawables.WaveSakura32, Rez.Drawables.WaveSakura33, Rez.Drawables.WaveSakura34,
                        Rez.Drawables.WaveSakura35, Rez.Drawables.WaveSakura36, Rez.Drawables.WaveSakura37, Rez.Drawables.WaveSakura38, Rez.Drawables.WaveSakura39] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.WaveSakura40, Rez.Drawables.WaveSakura41, Rez.Drawables.WaveSakura42, Rez.Drawables.WaveSakura43, Rez.Drawables.WaveSakura44,
                        Rez.Drawables.WaveSakura45, Rez.Drawables.WaveSakura46, Rez.Drawables.WaveSakura47, Rez.Drawables.WaveSakura48, Rez.Drawables.WaveSakura49] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.WaveSakura50, Rez.Drawables.WaveSakura51, Rez.Drawables.WaveSakura52, Rez.Drawables.WaveSakura53, Rez.Drawables.WaveSakura54,
                        Rez.Drawables.WaveSakura55, Rez.Drawables.WaveSakura56, Rez.Drawables.WaveSakura57, Rez.Drawables.WaveSakura58, Rez.Drawables.WaveSakura59] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.WaveMono0, Rez.Drawables.WaveMono1, Rez.Drawables.WaveMono2, Rez.Drawables.WaveMono3, Rez.Drawables.WaveMono4,
                        Rez.Drawables.WaveMono5, Rez.Drawables.WaveMono6, Rez.Drawables.WaveMono7, Rez.Drawables.WaveMono8, Rez.Drawables.WaveMono9] as Array<ResourceId>)[i % 10];
            case 37:
                return ([Rez.Drawables.WaveMono10, Rez.Drawables.WaveMono11, Rez.Drawables.WaveMono12, Rez.Drawables.WaveMono13, Rez.Drawables.WaveMono14,
                        Rez.Drawables.WaveMono15, Rez.Drawables.WaveMono16, Rez.Drawables.WaveMono17, Rez.Drawables.WaveMono18, Rez.Drawables.WaveMono19] as Array<ResourceId>)[i % 10];
            case 38:
                return ([Rez.Drawables.WaveMono20, Rez.Drawables.WaveMono21, Rez.Drawables.WaveMono22, Rez.Drawables.WaveMono23, Rez.Drawables.WaveMono24,
                        Rez.Drawables.WaveMono25, Rez.Drawables.WaveMono26, Rez.Drawables.WaveMono27, Rez.Drawables.WaveMono28, Rez.Drawables.WaveMono29] as Array<ResourceId>)[i % 10];
            case 39:
                return ([Rez.Drawables.WaveMono30, Rez.Drawables.WaveMono31, Rez.Drawables.WaveMono32, Rez.Drawables.WaveMono33, Rez.Drawables.WaveMono34,
                        Rez.Drawables.WaveMono35, Rez.Drawables.WaveMono36, Rez.Drawables.WaveMono37, Rez.Drawables.WaveMono38, Rez.Drawables.WaveMono39] as Array<ResourceId>)[i % 10];
            case 40:
                return ([Rez.Drawables.WaveMono40, Rez.Drawables.WaveMono41, Rez.Drawables.WaveMono42, Rez.Drawables.WaveMono43, Rez.Drawables.WaveMono44,
                        Rez.Drawables.WaveMono45, Rez.Drawables.WaveMono46, Rez.Drawables.WaveMono47, Rez.Drawables.WaveMono48, Rez.Drawables.WaveMono49] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.WaveMono50, Rez.Drawables.WaveMono51, Rez.Drawables.WaveMono52, Rez.Drawables.WaveMono53, Rez.Drawables.WaveMono54,
                        Rez.Drawables.WaveMono55, Rez.Drawables.WaveMono56, Rez.Drawables.WaveMono57, Rez.Drawables.WaveMono58, Rez.Drawables.WaveMono59] as Array<ResourceId>)[i % 10];
        }
    }

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2] as Array<Number>;
}
