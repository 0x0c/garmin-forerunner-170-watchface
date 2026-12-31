// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 数字の幅。大きさ(小、中、大)の順
    const WIDTHS = [68, 84, 98] as Array<Number>;

    // 数字の高さ
    const HEIGHTS = [81, 100, 116] as Array<Number>;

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
    const COLORS = 28;

    // そのうち、元の色の数。残りは選べる配色で、1つにつき PALETTE_VARIANTS 枚
    const OWN_COLORS = 8;

    // 選べる配色1つの、色の画像の数
    const PALETTE_VARIANTS = 2;

    // 色の画像の左上。大きさの順
    const COLOR_AT = [
        [123, 110],
        [106, 90],
        [92, 74],
    ] as Array<Array<Number>>;

    // 大きさ * COLORS + 種類
    function color(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.ColorSmall0, Rez.Drawables.ColorSmall1, Rez.Drawables.ColorSmall2, Rez.Drawables.ColorSmall3, Rez.Drawables.ColorSmall4,
                        Rez.Drawables.ColorSmall5, Rez.Drawables.ColorSmall6, Rez.Drawables.ColorSmall7, Rez.Drawables.ColorOceanSmall0, Rez.Drawables.ColorOceanSmall1] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.ColorAuroraSmall0, Rez.Drawables.ColorAuroraSmall1, Rez.Drawables.ColorForestSmall0, Rez.Drawables.ColorForestSmall1, Rez.Drawables.ColorFlameSmall0,
                        Rez.Drawables.ColorFlameSmall1, Rez.Drawables.ColorSakuraSmall0, Rez.Drawables.ColorSakuraSmall1, Rez.Drawables.ColorMonoSmall0, Rez.Drawables.ColorMonoSmall1] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.ColorBlackSmall0, Rez.Drawables.ColorBlackSmall1, Rez.Drawables.ColorWhitestoneSmall0, Rez.Drawables.ColorWhitestoneSmall1, Rez.Drawables.ColorTealGreenSmall0,
                        Rez.Drawables.ColorTealGreenSmall1, Rez.Drawables.ColorRedPinkSmall0, Rez.Drawables.ColorRedPinkSmall1, Rez.Drawables.ColorMedium0, Rez.Drawables.ColorMedium1] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.ColorMedium2, Rez.Drawables.ColorMedium3, Rez.Drawables.ColorMedium4, Rez.Drawables.ColorMedium5, Rez.Drawables.ColorMedium6,
                        Rez.Drawables.ColorMedium7, Rez.Drawables.ColorOceanMedium0, Rez.Drawables.ColorOceanMedium1, Rez.Drawables.ColorAuroraMedium0, Rez.Drawables.ColorAuroraMedium1] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.ColorForestMedium0, Rez.Drawables.ColorForestMedium1, Rez.Drawables.ColorFlameMedium0, Rez.Drawables.ColorFlameMedium1, Rez.Drawables.ColorSakuraMedium0,
                        Rez.Drawables.ColorSakuraMedium1, Rez.Drawables.ColorMonoMedium0, Rez.Drawables.ColorMonoMedium1, Rez.Drawables.ColorBlackMedium0, Rez.Drawables.ColorBlackMedium1] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.ColorWhitestoneMedium0, Rez.Drawables.ColorWhitestoneMedium1, Rez.Drawables.ColorTealGreenMedium0, Rez.Drawables.ColorTealGreenMedium1, Rez.Drawables.ColorRedPinkMedium0,
                        Rez.Drawables.ColorRedPinkMedium1, Rez.Drawables.ColorLarge0, Rez.Drawables.ColorLarge1, Rez.Drawables.ColorLarge2, Rez.Drawables.ColorLarge3] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.ColorLarge4, Rez.Drawables.ColorLarge5, Rez.Drawables.ColorLarge6, Rez.Drawables.ColorLarge7, Rez.Drawables.ColorOceanLarge0,
                        Rez.Drawables.ColorOceanLarge1, Rez.Drawables.ColorAuroraLarge0, Rez.Drawables.ColorAuroraLarge1, Rez.Drawables.ColorForestLarge0, Rez.Drawables.ColorForestLarge1] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.ColorFlameLarge0, Rez.Drawables.ColorFlameLarge1, Rez.Drawables.ColorSakuraLarge0, Rez.Drawables.ColorSakuraLarge1, Rez.Drawables.ColorMonoLarge0,
                        Rez.Drawables.ColorMonoLarge1, Rez.Drawables.ColorBlackLarge0, Rez.Drawables.ColorBlackLarge1, Rez.Drawables.ColorWhitestoneLarge0, Rez.Drawables.ColorWhitestoneLarge1] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.ColorTealGreenLarge0, Rez.Drawables.ColorTealGreenLarge1, Rez.Drawables.ColorRedPinkLarge0, Rez.Drawables.ColorRedPinkLarge1] as Array<ResourceId>)[i % 10];
        }
    }

    // 数字の外に出る地平線の左上。yは地平線の高さとの差。大きさごとに左、右
    const EDGE_AT = [
        [0, 4],
        [271, -24],
        [0, 6],
        [288, -24],
        [0, 8],
        [304, -24],
    ] as Array<Array<Number>>;

    // 数字の外に出る地平線
    function edge(i as Number) as ResourceId {
        switch (i / 10) {
            default:
                return ([Rez.Drawables.EdgeLeftSmall, Rez.Drawables.EdgeRightSmall, Rez.Drawables.EdgeLeftMedium, Rez.Drawables.EdgeRightMedium, Rez.Drawables.EdgeLeftLarge,
                        Rez.Drawables.EdgeRightLarge] as Array<ResourceId>)[i % 10];
        }
    }

    // 地平線の高さ。大きさごとに、時が太字のとき、それ以外のとき
    const LEVELS = [
        [164, 171],
        [156, 166],
        [150, 161],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、地平線の色
    const PALETTE_LINES = [0xA8F5E6, 0x8DFF9A, 0xF0F27A, 0xFFE04A, 0xFFE0E6, 0xFFFFFF, 0xF7FD7C, 0xF4F6F8, 0xECF1BB, 0xF8C454] as Array<Number>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;
}
