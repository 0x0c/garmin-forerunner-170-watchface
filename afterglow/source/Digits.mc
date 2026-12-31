// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 数字の幅。大きさ(小、中、大)の順
    const WIDTHS = [68, 84, 94] as Array<Number>;

    // 数字の高さ
    const HEIGHTS = [81, 100, 112] as Array<Number>;

    // 左右の数字の間
    const GAPS = [6, 8, 8] as Array<Number>;

    // 時と分の間
    const ROW_GAPS = [6, 8, 8] as Array<Number>;

    // 傾き。右へ1画素進むと上がる量
    const SKEW = 0.21256;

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

    // 1つの大きさの、色の画像の数
    const COLORS = 11;

    // そのうち、元の色の数。残りは選べる配色で、1つにつき PALETTE_VARIANTS 枚
    const OWN_COLORS = 1;

    // 選べる配色1つの、色の画像の数
    const PALETTE_VARIANTS = 1;

    // 色の画像の左上。大きさの順
    const COLOR_AT = [
        [123, 95],
        [106, 71],
        [96, 57],
    ] as Array<Array<Number>>;

    // 大きさ * COLORS + 種類
    function color(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.ColorSmall0, Rez.Drawables.ColorOceanSmall0, Rez.Drawables.ColorAuroraSmall0, Rez.Drawables.ColorForestSmall0, Rez.Drawables.ColorFlameSmall0,
                        Rez.Drawables.ColorSakuraSmall0, Rez.Drawables.ColorMonoSmall0, Rez.Drawables.ColorBlackSmall0, Rez.Drawables.ColorWhitestoneSmall0, Rez.Drawables.ColorTealGreenSmall0] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.ColorRedPinkSmall0, Rez.Drawables.ColorMedium0, Rez.Drawables.ColorOceanMedium0, Rez.Drawables.ColorAuroraMedium0, Rez.Drawables.ColorForestMedium0,
                        Rez.Drawables.ColorFlameMedium0, Rez.Drawables.ColorSakuraMedium0, Rez.Drawables.ColorMonoMedium0, Rez.Drawables.ColorBlackMedium0, Rez.Drawables.ColorWhitestoneMedium0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.ColorTealGreenMedium0, Rez.Drawables.ColorRedPinkMedium0, Rez.Drawables.ColorLarge0, Rez.Drawables.ColorOceanLarge0, Rez.Drawables.ColorAuroraLarge0,
                        Rez.Drawables.ColorForestLarge0, Rez.Drawables.ColorFlameLarge0, Rez.Drawables.ColorSakuraLarge0, Rez.Drawables.ColorMonoLarge0, Rez.Drawables.ColorBlackLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.ColorWhitestoneLarge0, Rez.Drawables.ColorTealGreenLarge0, Rez.Drawables.ColorRedPinkLarge0] as Array<ResourceId>)[i % 10];
        }
    }

    // 外周を12に分けた絵の左上
    const SECTOR_AT = [
        [191, 2],
        [284, 26],
        [353, 95],
        [353, 191],
        [284, 284],
        [191, 353],
        [95, 353],
        [26, 284],
        [2, 191],
        [2, 95],
        [26, 26],
        [95, 2],
    ] as Array<Array<Number>>;

    // (配色 * 12 + 何番目か) * 6 + 塗った分の数
    function sector(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Sector0x0, Rez.Drawables.Sector0x1, Rez.Drawables.Sector0x2, Rez.Drawables.Sector0x3, Rez.Drawables.Sector0x4,
                        Rez.Drawables.Sector0x5, Rez.Drawables.Sector1x0, Rez.Drawables.Sector1x1, Rez.Drawables.Sector1x2, Rez.Drawables.Sector1x3] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Sector1x4, Rez.Drawables.Sector1x5, Rez.Drawables.Sector2x0, Rez.Drawables.Sector2x1, Rez.Drawables.Sector2x2,
                        Rez.Drawables.Sector2x3, Rez.Drawables.Sector2x4, Rez.Drawables.Sector2x5, Rez.Drawables.Sector3x0, Rez.Drawables.Sector3x1] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.Sector3x2, Rez.Drawables.Sector3x3, Rez.Drawables.Sector3x4, Rez.Drawables.Sector3x5, Rez.Drawables.Sector4x0,
                        Rez.Drawables.Sector4x1, Rez.Drawables.Sector4x2, Rez.Drawables.Sector4x3, Rez.Drawables.Sector4x4, Rez.Drawables.Sector4x5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.Sector5x0, Rez.Drawables.Sector5x1, Rez.Drawables.Sector5x2, Rez.Drawables.Sector5x3, Rez.Drawables.Sector5x4,
                        Rez.Drawables.Sector5x5, Rez.Drawables.Sector6x0, Rez.Drawables.Sector6x1, Rez.Drawables.Sector6x2, Rez.Drawables.Sector6x3] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.Sector6x4, Rez.Drawables.Sector6x5, Rez.Drawables.Sector7x0, Rez.Drawables.Sector7x1, Rez.Drawables.Sector7x2,
                        Rez.Drawables.Sector7x3, Rez.Drawables.Sector7x4, Rez.Drawables.Sector7x5, Rez.Drawables.Sector8x0, Rez.Drawables.Sector8x1] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.Sector8x2, Rez.Drawables.Sector8x3, Rez.Drawables.Sector8x4, Rez.Drawables.Sector8x5, Rez.Drawables.Sector9x0,
                        Rez.Drawables.Sector9x1, Rez.Drawables.Sector9x2, Rez.Drawables.Sector9x3, Rez.Drawables.Sector9x4, Rez.Drawables.Sector9x5] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.Sector10x0, Rez.Drawables.Sector10x1, Rez.Drawables.Sector10x2, Rez.Drawables.Sector10x3, Rez.Drawables.Sector10x4,
                        Rez.Drawables.Sector10x5, Rez.Drawables.Sector11x0, Rez.Drawables.Sector11x1, Rez.Drawables.Sector11x2, Rez.Drawables.Sector11x3] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.Sector11x4, Rez.Drawables.Sector11x5, Rez.Drawables.SectorOcean0x0, Rez.Drawables.SectorOcean0x1, Rez.Drawables.SectorOcean0x2,
                        Rez.Drawables.SectorOcean0x3, Rez.Drawables.SectorOcean0x4, Rez.Drawables.SectorOcean0x5, Rez.Drawables.SectorOcean1x0, Rez.Drawables.SectorOcean1x1] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.SectorOcean1x2, Rez.Drawables.SectorOcean1x3, Rez.Drawables.SectorOcean1x4, Rez.Drawables.SectorOcean1x5, Rez.Drawables.SectorOcean2x0,
                        Rez.Drawables.SectorOcean2x1, Rez.Drawables.SectorOcean2x2, Rez.Drawables.SectorOcean2x3, Rez.Drawables.SectorOcean2x4, Rez.Drawables.SectorOcean2x5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.SectorOcean3x0, Rez.Drawables.SectorOcean3x1, Rez.Drawables.SectorOcean3x2, Rez.Drawables.SectorOcean3x3, Rez.Drawables.SectorOcean3x4,
                        Rez.Drawables.SectorOcean3x5, Rez.Drawables.SectorOcean4x0, Rez.Drawables.SectorOcean4x1, Rez.Drawables.SectorOcean4x2, Rez.Drawables.SectorOcean4x3] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.SectorOcean4x4, Rez.Drawables.SectorOcean4x5, Rez.Drawables.SectorOcean5x0, Rez.Drawables.SectorOcean5x1, Rez.Drawables.SectorOcean5x2,
                        Rez.Drawables.SectorOcean5x3, Rez.Drawables.SectorOcean5x4, Rez.Drawables.SectorOcean5x5, Rez.Drawables.SectorOcean6x0, Rez.Drawables.SectorOcean6x1] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.SectorOcean6x2, Rez.Drawables.SectorOcean6x3, Rez.Drawables.SectorOcean6x4, Rez.Drawables.SectorOcean6x5, Rez.Drawables.SectorOcean7x0,
                        Rez.Drawables.SectorOcean7x1, Rez.Drawables.SectorOcean7x2, Rez.Drawables.SectorOcean7x3, Rez.Drawables.SectorOcean7x4, Rez.Drawables.SectorOcean7x5] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.SectorOcean8x0, Rez.Drawables.SectorOcean8x1, Rez.Drawables.SectorOcean8x2, Rez.Drawables.SectorOcean8x3, Rez.Drawables.SectorOcean8x4,
                        Rez.Drawables.SectorOcean8x5, Rez.Drawables.SectorOcean9x0, Rez.Drawables.SectorOcean9x1, Rez.Drawables.SectorOcean9x2, Rez.Drawables.SectorOcean9x3] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.SectorOcean9x4, Rez.Drawables.SectorOcean9x5, Rez.Drawables.SectorOcean10x0, Rez.Drawables.SectorOcean10x1, Rez.Drawables.SectorOcean10x2,
                        Rez.Drawables.SectorOcean10x3, Rez.Drawables.SectorOcean10x4, Rez.Drawables.SectorOcean10x5, Rez.Drawables.SectorOcean11x0, Rez.Drawables.SectorOcean11x1] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.SectorOcean11x2, Rez.Drawables.SectorOcean11x3, Rez.Drawables.SectorOcean11x4, Rez.Drawables.SectorOcean11x5, Rez.Drawables.SectorAurora0x0,
                        Rez.Drawables.SectorAurora0x1, Rez.Drawables.SectorAurora0x2, Rez.Drawables.SectorAurora0x3, Rez.Drawables.SectorAurora0x4, Rez.Drawables.SectorAurora0x5] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.SectorAurora1x0, Rez.Drawables.SectorAurora1x1, Rez.Drawables.SectorAurora1x2, Rez.Drawables.SectorAurora1x3, Rez.Drawables.SectorAurora1x4,
                        Rez.Drawables.SectorAurora1x5, Rez.Drawables.SectorAurora2x0, Rez.Drawables.SectorAurora2x1, Rez.Drawables.SectorAurora2x2, Rez.Drawables.SectorAurora2x3] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.SectorAurora2x4, Rez.Drawables.SectorAurora2x5, Rez.Drawables.SectorAurora3x0, Rez.Drawables.SectorAurora3x1, Rez.Drawables.SectorAurora3x2,
                        Rez.Drawables.SectorAurora3x3, Rez.Drawables.SectorAurora3x4, Rez.Drawables.SectorAurora3x5, Rez.Drawables.SectorAurora4x0, Rez.Drawables.SectorAurora4x1] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.SectorAurora4x2, Rez.Drawables.SectorAurora4x3, Rez.Drawables.SectorAurora4x4, Rez.Drawables.SectorAurora4x5, Rez.Drawables.SectorAurora5x0,
                        Rez.Drawables.SectorAurora5x1, Rez.Drawables.SectorAurora5x2, Rez.Drawables.SectorAurora5x3, Rez.Drawables.SectorAurora5x4, Rez.Drawables.SectorAurora5x5] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.SectorAurora6x0, Rez.Drawables.SectorAurora6x1, Rez.Drawables.SectorAurora6x2, Rez.Drawables.SectorAurora6x3, Rez.Drawables.SectorAurora6x4,
                        Rez.Drawables.SectorAurora6x5, Rez.Drawables.SectorAurora7x0, Rez.Drawables.SectorAurora7x1, Rez.Drawables.SectorAurora7x2, Rez.Drawables.SectorAurora7x3] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.SectorAurora7x4, Rez.Drawables.SectorAurora7x5, Rez.Drawables.SectorAurora8x0, Rez.Drawables.SectorAurora8x1, Rez.Drawables.SectorAurora8x2,
                        Rez.Drawables.SectorAurora8x3, Rez.Drawables.SectorAurora8x4, Rez.Drawables.SectorAurora8x5, Rez.Drawables.SectorAurora9x0, Rez.Drawables.SectorAurora9x1] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.SectorAurora9x2, Rez.Drawables.SectorAurora9x3, Rez.Drawables.SectorAurora9x4, Rez.Drawables.SectorAurora9x5, Rez.Drawables.SectorAurora10x0,
                        Rez.Drawables.SectorAurora10x1, Rez.Drawables.SectorAurora10x2, Rez.Drawables.SectorAurora10x3, Rez.Drawables.SectorAurora10x4, Rez.Drawables.SectorAurora10x5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.SectorAurora11x0, Rez.Drawables.SectorAurora11x1, Rez.Drawables.SectorAurora11x2, Rez.Drawables.SectorAurora11x3, Rez.Drawables.SectorAurora11x4,
                        Rez.Drawables.SectorAurora11x5, Rez.Drawables.SectorForest0x0, Rez.Drawables.SectorForest0x1, Rez.Drawables.SectorForest0x2, Rez.Drawables.SectorForest0x3] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.SectorForest0x4, Rez.Drawables.SectorForest0x5, Rez.Drawables.SectorForest1x0, Rez.Drawables.SectorForest1x1, Rez.Drawables.SectorForest1x2,
                        Rez.Drawables.SectorForest1x3, Rez.Drawables.SectorForest1x4, Rez.Drawables.SectorForest1x5, Rez.Drawables.SectorForest2x0, Rez.Drawables.SectorForest2x1] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.SectorForest2x2, Rez.Drawables.SectorForest2x3, Rez.Drawables.SectorForest2x4, Rez.Drawables.SectorForest2x5, Rez.Drawables.SectorForest3x0,
                        Rez.Drawables.SectorForest3x1, Rez.Drawables.SectorForest3x2, Rez.Drawables.SectorForest3x3, Rez.Drawables.SectorForest3x4, Rez.Drawables.SectorForest3x5] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.SectorForest4x0, Rez.Drawables.SectorForest4x1, Rez.Drawables.SectorForest4x2, Rez.Drawables.SectorForest4x3, Rez.Drawables.SectorForest4x4,
                        Rez.Drawables.SectorForest4x5, Rez.Drawables.SectorForest5x0, Rez.Drawables.SectorForest5x1, Rez.Drawables.SectorForest5x2, Rez.Drawables.SectorForest5x3] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.SectorForest5x4, Rez.Drawables.SectorForest5x5, Rez.Drawables.SectorForest6x0, Rez.Drawables.SectorForest6x1, Rez.Drawables.SectorForest6x2,
                        Rez.Drawables.SectorForest6x3, Rez.Drawables.SectorForest6x4, Rez.Drawables.SectorForest6x5, Rez.Drawables.SectorForest7x0, Rez.Drawables.SectorForest7x1] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.SectorForest7x2, Rez.Drawables.SectorForest7x3, Rez.Drawables.SectorForest7x4, Rez.Drawables.SectorForest7x5, Rez.Drawables.SectorForest8x0,
                        Rez.Drawables.SectorForest8x1, Rez.Drawables.SectorForest8x2, Rez.Drawables.SectorForest8x3, Rez.Drawables.SectorForest8x4, Rez.Drawables.SectorForest8x5] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.SectorForest9x0, Rez.Drawables.SectorForest9x1, Rez.Drawables.SectorForest9x2, Rez.Drawables.SectorForest9x3, Rez.Drawables.SectorForest9x4,
                        Rez.Drawables.SectorForest9x5, Rez.Drawables.SectorForest10x0, Rez.Drawables.SectorForest10x1, Rez.Drawables.SectorForest10x2, Rez.Drawables.SectorForest10x3] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.SectorForest10x4, Rez.Drawables.SectorForest10x5, Rez.Drawables.SectorForest11x0, Rez.Drawables.SectorForest11x1, Rez.Drawables.SectorForest11x2,
                        Rez.Drawables.SectorForest11x3, Rez.Drawables.SectorForest11x4, Rez.Drawables.SectorForest11x5, Rez.Drawables.SectorFlame0x0, Rez.Drawables.SectorFlame0x1] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.SectorFlame0x2, Rez.Drawables.SectorFlame0x3, Rez.Drawables.SectorFlame0x4, Rez.Drawables.SectorFlame0x5, Rez.Drawables.SectorFlame1x0,
                        Rez.Drawables.SectorFlame1x1, Rez.Drawables.SectorFlame1x2, Rez.Drawables.SectorFlame1x3, Rez.Drawables.SectorFlame1x4, Rez.Drawables.SectorFlame1x5] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.SectorFlame2x0, Rez.Drawables.SectorFlame2x1, Rez.Drawables.SectorFlame2x2, Rez.Drawables.SectorFlame2x3, Rez.Drawables.SectorFlame2x4,
                        Rez.Drawables.SectorFlame2x5, Rez.Drawables.SectorFlame3x0, Rez.Drawables.SectorFlame3x1, Rez.Drawables.SectorFlame3x2, Rez.Drawables.SectorFlame3x3] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.SectorFlame3x4, Rez.Drawables.SectorFlame3x5, Rez.Drawables.SectorFlame4x0, Rez.Drawables.SectorFlame4x1, Rez.Drawables.SectorFlame4x2,
                        Rez.Drawables.SectorFlame4x3, Rez.Drawables.SectorFlame4x4, Rez.Drawables.SectorFlame4x5, Rez.Drawables.SectorFlame5x0, Rez.Drawables.SectorFlame5x1] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.SectorFlame5x2, Rez.Drawables.SectorFlame5x3, Rez.Drawables.SectorFlame5x4, Rez.Drawables.SectorFlame5x5, Rez.Drawables.SectorFlame6x0,
                        Rez.Drawables.SectorFlame6x1, Rez.Drawables.SectorFlame6x2, Rez.Drawables.SectorFlame6x3, Rez.Drawables.SectorFlame6x4, Rez.Drawables.SectorFlame6x5] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.SectorFlame7x0, Rez.Drawables.SectorFlame7x1, Rez.Drawables.SectorFlame7x2, Rez.Drawables.SectorFlame7x3, Rez.Drawables.SectorFlame7x4,
                        Rez.Drawables.SectorFlame7x5, Rez.Drawables.SectorFlame8x0, Rez.Drawables.SectorFlame8x1, Rez.Drawables.SectorFlame8x2, Rez.Drawables.SectorFlame8x3] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.SectorFlame8x4, Rez.Drawables.SectorFlame8x5, Rez.Drawables.SectorFlame9x0, Rez.Drawables.SectorFlame9x1, Rez.Drawables.SectorFlame9x2,
                        Rez.Drawables.SectorFlame9x3, Rez.Drawables.SectorFlame9x4, Rez.Drawables.SectorFlame9x5, Rez.Drawables.SectorFlame10x0, Rez.Drawables.SectorFlame10x1] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.SectorFlame10x2, Rez.Drawables.SectorFlame10x3, Rez.Drawables.SectorFlame10x4, Rez.Drawables.SectorFlame10x5, Rez.Drawables.SectorFlame11x0,
                        Rez.Drawables.SectorFlame11x1, Rez.Drawables.SectorFlame11x2, Rez.Drawables.SectorFlame11x3, Rez.Drawables.SectorFlame11x4, Rez.Drawables.SectorFlame11x5] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.SectorSakura0x0, Rez.Drawables.SectorSakura0x1, Rez.Drawables.SectorSakura0x2, Rez.Drawables.SectorSakura0x3, Rez.Drawables.SectorSakura0x4,
                        Rez.Drawables.SectorSakura0x5, Rez.Drawables.SectorSakura1x0, Rez.Drawables.SectorSakura1x1, Rez.Drawables.SectorSakura1x2, Rez.Drawables.SectorSakura1x3] as Array<ResourceId>)[i % 10];
            case 37:
                return ([Rez.Drawables.SectorSakura1x4, Rez.Drawables.SectorSakura1x5, Rez.Drawables.SectorSakura2x0, Rez.Drawables.SectorSakura2x1, Rez.Drawables.SectorSakura2x2,
                        Rez.Drawables.SectorSakura2x3, Rez.Drawables.SectorSakura2x4, Rez.Drawables.SectorSakura2x5, Rez.Drawables.SectorSakura3x0, Rez.Drawables.SectorSakura3x1] as Array<ResourceId>)[i % 10];
            case 38:
                return ([Rez.Drawables.SectorSakura3x2, Rez.Drawables.SectorSakura3x3, Rez.Drawables.SectorSakura3x4, Rez.Drawables.SectorSakura3x5, Rez.Drawables.SectorSakura4x0,
                        Rez.Drawables.SectorSakura4x1, Rez.Drawables.SectorSakura4x2, Rez.Drawables.SectorSakura4x3, Rez.Drawables.SectorSakura4x4, Rez.Drawables.SectorSakura4x5] as Array<ResourceId>)[i % 10];
            case 39:
                return ([Rez.Drawables.SectorSakura5x0, Rez.Drawables.SectorSakura5x1, Rez.Drawables.SectorSakura5x2, Rez.Drawables.SectorSakura5x3, Rez.Drawables.SectorSakura5x4,
                        Rez.Drawables.SectorSakura5x5, Rez.Drawables.SectorSakura6x0, Rez.Drawables.SectorSakura6x1, Rez.Drawables.SectorSakura6x2, Rez.Drawables.SectorSakura6x3] as Array<ResourceId>)[i % 10];
            case 40:
                return ([Rez.Drawables.SectorSakura6x4, Rez.Drawables.SectorSakura6x5, Rez.Drawables.SectorSakura7x0, Rez.Drawables.SectorSakura7x1, Rez.Drawables.SectorSakura7x2,
                        Rez.Drawables.SectorSakura7x3, Rez.Drawables.SectorSakura7x4, Rez.Drawables.SectorSakura7x5, Rez.Drawables.SectorSakura8x0, Rez.Drawables.SectorSakura8x1] as Array<ResourceId>)[i % 10];
            case 41:
                return ([Rez.Drawables.SectorSakura8x2, Rez.Drawables.SectorSakura8x3, Rez.Drawables.SectorSakura8x4, Rez.Drawables.SectorSakura8x5, Rez.Drawables.SectorSakura9x0,
                        Rez.Drawables.SectorSakura9x1, Rez.Drawables.SectorSakura9x2, Rez.Drawables.SectorSakura9x3, Rez.Drawables.SectorSakura9x4, Rez.Drawables.SectorSakura9x5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([Rez.Drawables.SectorSakura10x0, Rez.Drawables.SectorSakura10x1, Rez.Drawables.SectorSakura10x2, Rez.Drawables.SectorSakura10x3, Rez.Drawables.SectorSakura10x4,
                        Rez.Drawables.SectorSakura10x5, Rez.Drawables.SectorSakura11x0, Rez.Drawables.SectorSakura11x1, Rez.Drawables.SectorSakura11x2, Rez.Drawables.SectorSakura11x3] as Array<ResourceId>)[i % 10];
            case 43:
                return ([Rez.Drawables.SectorSakura11x4, Rez.Drawables.SectorSakura11x5, Rez.Drawables.SectorMono0x0, Rez.Drawables.SectorMono0x1, Rez.Drawables.SectorMono0x2,
                        Rez.Drawables.SectorMono0x3, Rez.Drawables.SectorMono0x4, Rez.Drawables.SectorMono0x5, Rez.Drawables.SectorMono1x0, Rez.Drawables.SectorMono1x1] as Array<ResourceId>)[i % 10];
            case 44:
                return ([Rez.Drawables.SectorMono1x2, Rez.Drawables.SectorMono1x3, Rez.Drawables.SectorMono1x4, Rez.Drawables.SectorMono1x5, Rez.Drawables.SectorMono2x0,
                        Rez.Drawables.SectorMono2x1, Rez.Drawables.SectorMono2x2, Rez.Drawables.SectorMono2x3, Rez.Drawables.SectorMono2x4, Rez.Drawables.SectorMono2x5] as Array<ResourceId>)[i % 10];
            case 45:
                return ([Rez.Drawables.SectorMono3x0, Rez.Drawables.SectorMono3x1, Rez.Drawables.SectorMono3x2, Rez.Drawables.SectorMono3x3, Rez.Drawables.SectorMono3x4,
                        Rez.Drawables.SectorMono3x5, Rez.Drawables.SectorMono4x0, Rez.Drawables.SectorMono4x1, Rez.Drawables.SectorMono4x2, Rez.Drawables.SectorMono4x3] as Array<ResourceId>)[i % 10];
            case 46:
                return ([Rez.Drawables.SectorMono4x4, Rez.Drawables.SectorMono4x5, Rez.Drawables.SectorMono5x0, Rez.Drawables.SectorMono5x1, Rez.Drawables.SectorMono5x2,
                        Rez.Drawables.SectorMono5x3, Rez.Drawables.SectorMono5x4, Rez.Drawables.SectorMono5x5, Rez.Drawables.SectorMono6x0, Rez.Drawables.SectorMono6x1] as Array<ResourceId>)[i % 10];
            case 47:
                return ([Rez.Drawables.SectorMono6x2, Rez.Drawables.SectorMono6x3, Rez.Drawables.SectorMono6x4, Rez.Drawables.SectorMono6x5, Rez.Drawables.SectorMono7x0,
                        Rez.Drawables.SectorMono7x1, Rez.Drawables.SectorMono7x2, Rez.Drawables.SectorMono7x3, Rez.Drawables.SectorMono7x4, Rez.Drawables.SectorMono7x5] as Array<ResourceId>)[i % 10];
            case 48:
                return ([Rez.Drawables.SectorMono8x0, Rez.Drawables.SectorMono8x1, Rez.Drawables.SectorMono8x2, Rez.Drawables.SectorMono8x3, Rez.Drawables.SectorMono8x4,
                        Rez.Drawables.SectorMono8x5, Rez.Drawables.SectorMono9x0, Rez.Drawables.SectorMono9x1, Rez.Drawables.SectorMono9x2, Rez.Drawables.SectorMono9x3] as Array<ResourceId>)[i % 10];
            case 49:
                return ([Rez.Drawables.SectorMono9x4, Rez.Drawables.SectorMono9x5, Rez.Drawables.SectorMono10x0, Rez.Drawables.SectorMono10x1, Rez.Drawables.SectorMono10x2,
                        Rez.Drawables.SectorMono10x3, Rez.Drawables.SectorMono10x4, Rez.Drawables.SectorMono10x5, Rez.Drawables.SectorMono11x0, Rez.Drawables.SectorMono11x1] as Array<ResourceId>)[i % 10];
            case 50:
                return ([Rez.Drawables.SectorMono11x2, Rez.Drawables.SectorMono11x3, Rez.Drawables.SectorMono11x4, Rez.Drawables.SectorMono11x5, Rez.Drawables.SectorBlack0x0,
                        Rez.Drawables.SectorBlack0x1, Rez.Drawables.SectorBlack0x2, Rez.Drawables.SectorBlack0x3, Rez.Drawables.SectorBlack0x4, Rez.Drawables.SectorBlack0x5] as Array<ResourceId>)[i % 10];
            case 51:
                return ([Rez.Drawables.SectorBlack1x0, Rez.Drawables.SectorBlack1x1, Rez.Drawables.SectorBlack1x2, Rez.Drawables.SectorBlack1x3, Rez.Drawables.SectorBlack1x4,
                        Rez.Drawables.SectorBlack1x5, Rez.Drawables.SectorBlack2x0, Rez.Drawables.SectorBlack2x1, Rez.Drawables.SectorBlack2x2, Rez.Drawables.SectorBlack2x3] as Array<ResourceId>)[i % 10];
            case 52:
                return ([Rez.Drawables.SectorBlack2x4, Rez.Drawables.SectorBlack2x5, Rez.Drawables.SectorBlack3x0, Rez.Drawables.SectorBlack3x1, Rez.Drawables.SectorBlack3x2,
                        Rez.Drawables.SectorBlack3x3, Rez.Drawables.SectorBlack3x4, Rez.Drawables.SectorBlack3x5, Rez.Drawables.SectorBlack4x0, Rez.Drawables.SectorBlack4x1] as Array<ResourceId>)[i % 10];
            case 53:
                return ([Rez.Drawables.SectorBlack4x2, Rez.Drawables.SectorBlack4x3, Rez.Drawables.SectorBlack4x4, Rez.Drawables.SectorBlack4x5, Rez.Drawables.SectorBlack5x0,
                        Rez.Drawables.SectorBlack5x1, Rez.Drawables.SectorBlack5x2, Rez.Drawables.SectorBlack5x3, Rez.Drawables.SectorBlack5x4, Rez.Drawables.SectorBlack5x5] as Array<ResourceId>)[i % 10];
            case 54:
                return ([Rez.Drawables.SectorBlack6x0, Rez.Drawables.SectorBlack6x1, Rez.Drawables.SectorBlack6x2, Rez.Drawables.SectorBlack6x3, Rez.Drawables.SectorBlack6x4,
                        Rez.Drawables.SectorBlack6x5, Rez.Drawables.SectorBlack7x0, Rez.Drawables.SectorBlack7x1, Rez.Drawables.SectorBlack7x2, Rez.Drawables.SectorBlack7x3] as Array<ResourceId>)[i % 10];
            case 55:
                return ([Rez.Drawables.SectorBlack7x4, Rez.Drawables.SectorBlack7x5, Rez.Drawables.SectorBlack8x0, Rez.Drawables.SectorBlack8x1, Rez.Drawables.SectorBlack8x2,
                        Rez.Drawables.SectorBlack8x3, Rez.Drawables.SectorBlack8x4, Rez.Drawables.SectorBlack8x5, Rez.Drawables.SectorBlack9x0, Rez.Drawables.SectorBlack9x1] as Array<ResourceId>)[i % 10];
            case 56:
                return ([Rez.Drawables.SectorBlack9x2, Rez.Drawables.SectorBlack9x3, Rez.Drawables.SectorBlack9x4, Rez.Drawables.SectorBlack9x5, Rez.Drawables.SectorBlack10x0,
                        Rez.Drawables.SectorBlack10x1, Rez.Drawables.SectorBlack10x2, Rez.Drawables.SectorBlack10x3, Rez.Drawables.SectorBlack10x4, Rez.Drawables.SectorBlack10x5] as Array<ResourceId>)[i % 10];
            case 57:
                return ([Rez.Drawables.SectorBlack11x0, Rez.Drawables.SectorBlack11x1, Rez.Drawables.SectorBlack11x2, Rez.Drawables.SectorBlack11x3, Rez.Drawables.SectorBlack11x4,
                        Rez.Drawables.SectorBlack11x5, Rez.Drawables.SectorWhitestone0x0, Rez.Drawables.SectorWhitestone0x1, Rez.Drawables.SectorWhitestone0x2, Rez.Drawables.SectorWhitestone0x3] as Array<ResourceId>)[i % 10];
            case 58:
                return ([Rez.Drawables.SectorWhitestone0x4, Rez.Drawables.SectorWhitestone0x5, Rez.Drawables.SectorWhitestone1x0, Rez.Drawables.SectorWhitestone1x1, Rez.Drawables.SectorWhitestone1x2,
                        Rez.Drawables.SectorWhitestone1x3, Rez.Drawables.SectorWhitestone1x4, Rez.Drawables.SectorWhitestone1x5, Rez.Drawables.SectorWhitestone2x0, Rez.Drawables.SectorWhitestone2x1] as Array<ResourceId>)[i % 10];
            case 59:
                return ([Rez.Drawables.SectorWhitestone2x2, Rez.Drawables.SectorWhitestone2x3, Rez.Drawables.SectorWhitestone2x4, Rez.Drawables.SectorWhitestone2x5, Rez.Drawables.SectorWhitestone3x0,
                        Rez.Drawables.SectorWhitestone3x1, Rez.Drawables.SectorWhitestone3x2, Rez.Drawables.SectorWhitestone3x3, Rez.Drawables.SectorWhitestone3x4, Rez.Drawables.SectorWhitestone3x5] as Array<ResourceId>)[i % 10];
            case 60:
                return ([Rez.Drawables.SectorWhitestone4x0, Rez.Drawables.SectorWhitestone4x1, Rez.Drawables.SectorWhitestone4x2, Rez.Drawables.SectorWhitestone4x3, Rez.Drawables.SectorWhitestone4x4,
                        Rez.Drawables.SectorWhitestone4x5, Rez.Drawables.SectorWhitestone5x0, Rez.Drawables.SectorWhitestone5x1, Rez.Drawables.SectorWhitestone5x2, Rez.Drawables.SectorWhitestone5x3] as Array<ResourceId>)[i % 10];
            case 61:
                return ([Rez.Drawables.SectorWhitestone5x4, Rez.Drawables.SectorWhitestone5x5, Rez.Drawables.SectorWhitestone6x0, Rez.Drawables.SectorWhitestone6x1, Rez.Drawables.SectorWhitestone6x2,
                        Rez.Drawables.SectorWhitestone6x3, Rez.Drawables.SectorWhitestone6x4, Rez.Drawables.SectorWhitestone6x5, Rez.Drawables.SectorWhitestone7x0, Rez.Drawables.SectorWhitestone7x1] as Array<ResourceId>)[i % 10];
            case 62:
                return ([Rez.Drawables.SectorWhitestone7x2, Rez.Drawables.SectorWhitestone7x3, Rez.Drawables.SectorWhitestone7x4, Rez.Drawables.SectorWhitestone7x5, Rez.Drawables.SectorWhitestone8x0,
                        Rez.Drawables.SectorWhitestone8x1, Rez.Drawables.SectorWhitestone8x2, Rez.Drawables.SectorWhitestone8x3, Rez.Drawables.SectorWhitestone8x4, Rez.Drawables.SectorWhitestone8x5] as Array<ResourceId>)[i % 10];
            case 63:
                return ([Rez.Drawables.SectorWhitestone9x0, Rez.Drawables.SectorWhitestone9x1, Rez.Drawables.SectorWhitestone9x2, Rez.Drawables.SectorWhitestone9x3, Rez.Drawables.SectorWhitestone9x4,
                        Rez.Drawables.SectorWhitestone9x5, Rez.Drawables.SectorWhitestone10x0, Rez.Drawables.SectorWhitestone10x1, Rez.Drawables.SectorWhitestone10x2, Rez.Drawables.SectorWhitestone10x3] as Array<ResourceId>)[i % 10];
            case 64:
                return ([Rez.Drawables.SectorWhitestone10x4, Rez.Drawables.SectorWhitestone10x5, Rez.Drawables.SectorWhitestone11x0, Rez.Drawables.SectorWhitestone11x1, Rez.Drawables.SectorWhitestone11x2,
                        Rez.Drawables.SectorWhitestone11x3, Rez.Drawables.SectorWhitestone11x4, Rez.Drawables.SectorWhitestone11x5, Rez.Drawables.SectorTealGreen0x0, Rez.Drawables.SectorTealGreen0x1] as Array<ResourceId>)[i % 10];
            case 65:
                return ([Rez.Drawables.SectorTealGreen0x2, Rez.Drawables.SectorTealGreen0x3, Rez.Drawables.SectorTealGreen0x4, Rez.Drawables.SectorTealGreen0x5, Rez.Drawables.SectorTealGreen1x0,
                        Rez.Drawables.SectorTealGreen1x1, Rez.Drawables.SectorTealGreen1x2, Rez.Drawables.SectorTealGreen1x3, Rez.Drawables.SectorTealGreen1x4, Rez.Drawables.SectorTealGreen1x5] as Array<ResourceId>)[i % 10];
            case 66:
                return ([Rez.Drawables.SectorTealGreen2x0, Rez.Drawables.SectorTealGreen2x1, Rez.Drawables.SectorTealGreen2x2, Rez.Drawables.SectorTealGreen2x3, Rez.Drawables.SectorTealGreen2x4,
                        Rez.Drawables.SectorTealGreen2x5, Rez.Drawables.SectorTealGreen3x0, Rez.Drawables.SectorTealGreen3x1, Rez.Drawables.SectorTealGreen3x2, Rez.Drawables.SectorTealGreen3x3] as Array<ResourceId>)[i % 10];
            case 67:
                return ([Rez.Drawables.SectorTealGreen3x4, Rez.Drawables.SectorTealGreen3x5, Rez.Drawables.SectorTealGreen4x0, Rez.Drawables.SectorTealGreen4x1, Rez.Drawables.SectorTealGreen4x2,
                        Rez.Drawables.SectorTealGreen4x3, Rez.Drawables.SectorTealGreen4x4, Rez.Drawables.SectorTealGreen4x5, Rez.Drawables.SectorTealGreen5x0, Rez.Drawables.SectorTealGreen5x1] as Array<ResourceId>)[i % 10];
            case 68:
                return ([Rez.Drawables.SectorTealGreen5x2, Rez.Drawables.SectorTealGreen5x3, Rez.Drawables.SectorTealGreen5x4, Rez.Drawables.SectorTealGreen5x5, Rez.Drawables.SectorTealGreen6x0,
                        Rez.Drawables.SectorTealGreen6x1, Rez.Drawables.SectorTealGreen6x2, Rez.Drawables.SectorTealGreen6x3, Rez.Drawables.SectorTealGreen6x4, Rez.Drawables.SectorTealGreen6x5] as Array<ResourceId>)[i % 10];
            case 69:
                return ([Rez.Drawables.SectorTealGreen7x0, Rez.Drawables.SectorTealGreen7x1, Rez.Drawables.SectorTealGreen7x2, Rez.Drawables.SectorTealGreen7x3, Rez.Drawables.SectorTealGreen7x4,
                        Rez.Drawables.SectorTealGreen7x5, Rez.Drawables.SectorTealGreen8x0, Rez.Drawables.SectorTealGreen8x1, Rez.Drawables.SectorTealGreen8x2, Rez.Drawables.SectorTealGreen8x3] as Array<ResourceId>)[i % 10];
            case 70:
                return ([Rez.Drawables.SectorTealGreen8x4, Rez.Drawables.SectorTealGreen8x5, Rez.Drawables.SectorTealGreen9x0, Rez.Drawables.SectorTealGreen9x1, Rez.Drawables.SectorTealGreen9x2,
                        Rez.Drawables.SectorTealGreen9x3, Rez.Drawables.SectorTealGreen9x4, Rez.Drawables.SectorTealGreen9x5, Rez.Drawables.SectorTealGreen10x0, Rez.Drawables.SectorTealGreen10x1] as Array<ResourceId>)[i % 10];
            case 71:
                return ([Rez.Drawables.SectorTealGreen10x2, Rez.Drawables.SectorTealGreen10x3, Rez.Drawables.SectorTealGreen10x4, Rez.Drawables.SectorTealGreen10x5, Rez.Drawables.SectorTealGreen11x0,
                        Rez.Drawables.SectorTealGreen11x1, Rez.Drawables.SectorTealGreen11x2, Rez.Drawables.SectorTealGreen11x3, Rez.Drawables.SectorTealGreen11x4, Rez.Drawables.SectorTealGreen11x5] as Array<ResourceId>)[i % 10];
            case 72:
                return ([Rez.Drawables.SectorRedPink0x0, Rez.Drawables.SectorRedPink0x1, Rez.Drawables.SectorRedPink0x2, Rez.Drawables.SectorRedPink0x3, Rez.Drawables.SectorRedPink0x4,
                        Rez.Drawables.SectorRedPink0x5, Rez.Drawables.SectorRedPink1x0, Rez.Drawables.SectorRedPink1x1, Rez.Drawables.SectorRedPink1x2, Rez.Drawables.SectorRedPink1x3] as Array<ResourceId>)[i % 10];
            case 73:
                return ([Rez.Drawables.SectorRedPink1x4, Rez.Drawables.SectorRedPink1x5, Rez.Drawables.SectorRedPink2x0, Rez.Drawables.SectorRedPink2x1, Rez.Drawables.SectorRedPink2x2,
                        Rez.Drawables.SectorRedPink2x3, Rez.Drawables.SectorRedPink2x4, Rez.Drawables.SectorRedPink2x5, Rez.Drawables.SectorRedPink3x0, Rez.Drawables.SectorRedPink3x1] as Array<ResourceId>)[i % 10];
            case 74:
                return ([Rez.Drawables.SectorRedPink3x2, Rez.Drawables.SectorRedPink3x3, Rez.Drawables.SectorRedPink3x4, Rez.Drawables.SectorRedPink3x5, Rez.Drawables.SectorRedPink4x0,
                        Rez.Drawables.SectorRedPink4x1, Rez.Drawables.SectorRedPink4x2, Rez.Drawables.SectorRedPink4x3, Rez.Drawables.SectorRedPink4x4, Rez.Drawables.SectorRedPink4x5] as Array<ResourceId>)[i % 10];
            case 75:
                return ([Rez.Drawables.SectorRedPink5x0, Rez.Drawables.SectorRedPink5x1, Rez.Drawables.SectorRedPink5x2, Rez.Drawables.SectorRedPink5x3, Rez.Drawables.SectorRedPink5x4,
                        Rez.Drawables.SectorRedPink5x5, Rez.Drawables.SectorRedPink6x0, Rez.Drawables.SectorRedPink6x1, Rez.Drawables.SectorRedPink6x2, Rez.Drawables.SectorRedPink6x3] as Array<ResourceId>)[i % 10];
            case 76:
                return ([Rez.Drawables.SectorRedPink6x4, Rez.Drawables.SectorRedPink6x5, Rez.Drawables.SectorRedPink7x0, Rez.Drawables.SectorRedPink7x1, Rez.Drawables.SectorRedPink7x2,
                        Rez.Drawables.SectorRedPink7x3, Rez.Drawables.SectorRedPink7x4, Rez.Drawables.SectorRedPink7x5, Rez.Drawables.SectorRedPink8x0, Rez.Drawables.SectorRedPink8x1] as Array<ResourceId>)[i % 10];
            case 77:
                return ([Rez.Drawables.SectorRedPink8x2, Rez.Drawables.SectorRedPink8x3, Rez.Drawables.SectorRedPink8x4, Rez.Drawables.SectorRedPink8x5, Rez.Drawables.SectorRedPink9x0,
                        Rez.Drawables.SectorRedPink9x1, Rez.Drawables.SectorRedPink9x2, Rez.Drawables.SectorRedPink9x3, Rez.Drawables.SectorRedPink9x4, Rez.Drawables.SectorRedPink9x5] as Array<ResourceId>)[i % 10];
            case 78:
                return ([Rez.Drawables.SectorRedPink10x0, Rez.Drawables.SectorRedPink10x1, Rez.Drawables.SectorRedPink10x2, Rez.Drawables.SectorRedPink10x3, Rez.Drawables.SectorRedPink10x4,
                        Rez.Drawables.SectorRedPink10x5, Rez.Drawables.SectorRedPink11x0, Rez.Drawables.SectorRedPink11x1, Rez.Drawables.SectorRedPink11x2, Rez.Drawables.SectorRedPink11x3] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.SectorRedPink11x4, Rez.Drawables.SectorRedPink11x5] as Array<ResourceId>)[i % 10];
        }
    }

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;
}
