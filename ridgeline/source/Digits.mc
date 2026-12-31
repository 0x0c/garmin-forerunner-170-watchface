// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 数字の幅。大きさ(小、中、大)の順
    const WIDTHS = [66, 78, 88] as Array<Number>;

    // 数字の高さ
    const HEIGHTS = [80, 94, 106] as Array<Number>;

    // 左右の数字の間
    const GAPS = [6, 8, 8] as Array<Number>;

    // 時と分の間
    const ROW_GAPS = [6, 8, 8] as Array<Number>;

    // 傾き。右へ1画素進むと上がる量
    const SKEW = 0.21256;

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
    const COLORS = 11;

    // そのうち、元の色の数。残りは選べる配色で、1つにつき PALETTE_VARIANTS 枚
    const OWN_COLORS = 1;

    // 選べる配色1つの、色の画像の数
    const PALETTE_VARIANTS = 1;

    // 色の画像の左上。大きさの順
    const COLOR_AT = [
        [125, 96],
        [112, 79],
        [102, 64],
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

    // 1つの大きさの輪郭線の数
    const ECHO_SET = 202;

    // 上、下、左、右の最初の番号
    const ECHO_START = [0, 24, 84, 102] as Array<Number>;

    // 輪郭線。大きさごとに、上(時)、下(分)、左(時の十*6+分の十)、右(時の一*10+分の一)
    function echo(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Top0Small, Rez.Drawables.Top1Small, Rez.Drawables.Top2Small, Rez.Drawables.Top3Small, Rez.Drawables.Top4Small,
                        Rez.Drawables.Top5Small, Rez.Drawables.Top6Small, Rez.Drawables.Top7Small, Rez.Drawables.Top8Small, Rez.Drawables.Top9Small] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Top10Small, Rez.Drawables.Top11Small, Rez.Drawables.Top12Small, Rez.Drawables.Top13Small, Rez.Drawables.Top14Small,
                        Rez.Drawables.Top15Small, Rez.Drawables.Top16Small, Rez.Drawables.Top17Small, Rez.Drawables.Top18Small, Rez.Drawables.Top19Small] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.Top20Small, Rez.Drawables.Top21Small, Rez.Drawables.Top22Small, Rez.Drawables.Top23Small, Rez.Drawables.Bottom0Small,
                        Rez.Drawables.Bottom1Small, Rez.Drawables.Bottom2Small, Rez.Drawables.Bottom3Small, Rez.Drawables.Bottom4Small, Rez.Drawables.Bottom5Small] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.Bottom6Small, Rez.Drawables.Bottom7Small, Rez.Drawables.Bottom8Small, Rez.Drawables.Bottom9Small, Rez.Drawables.Bottom10Small,
                        Rez.Drawables.Bottom11Small, Rez.Drawables.Bottom12Small, Rez.Drawables.Bottom13Small, Rez.Drawables.Bottom14Small, Rez.Drawables.Bottom15Small] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.Bottom16Small, Rez.Drawables.Bottom17Small, Rez.Drawables.Bottom18Small, Rez.Drawables.Bottom19Small, Rez.Drawables.Bottom20Small,
                        Rez.Drawables.Bottom21Small, Rez.Drawables.Bottom22Small, Rez.Drawables.Bottom23Small, Rez.Drawables.Bottom24Small, Rez.Drawables.Bottom25Small] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.Bottom26Small, Rez.Drawables.Bottom27Small, Rez.Drawables.Bottom28Small, Rez.Drawables.Bottom29Small, Rez.Drawables.Bottom30Small,
                        Rez.Drawables.Bottom31Small, Rez.Drawables.Bottom32Small, Rez.Drawables.Bottom33Small, Rez.Drawables.Bottom34Small, Rez.Drawables.Bottom35Small] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.Bottom36Small, Rez.Drawables.Bottom37Small, Rez.Drawables.Bottom38Small, Rez.Drawables.Bottom39Small, Rez.Drawables.Bottom40Small,
                        Rez.Drawables.Bottom41Small, Rez.Drawables.Bottom42Small, Rez.Drawables.Bottom43Small, Rez.Drawables.Bottom44Small, Rez.Drawables.Bottom45Small] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.Bottom46Small, Rez.Drawables.Bottom47Small, Rez.Drawables.Bottom48Small, Rez.Drawables.Bottom49Small, Rez.Drawables.Bottom50Small,
                        Rez.Drawables.Bottom51Small, Rez.Drawables.Bottom52Small, Rez.Drawables.Bottom53Small, Rez.Drawables.Bottom54Small, Rez.Drawables.Bottom55Small] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.Bottom56Small, Rez.Drawables.Bottom57Small, Rez.Drawables.Bottom58Small, Rez.Drawables.Bottom59Small, Rez.Drawables.Left00Small,
                        Rez.Drawables.Left01Small, Rez.Drawables.Left02Small, Rez.Drawables.Left03Small, Rez.Drawables.Left04Small, Rez.Drawables.Left05Small] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.Left10Small, Rez.Drawables.Left11Small, Rez.Drawables.Left12Small, Rez.Drawables.Left13Small, Rez.Drawables.Left14Small,
                        Rez.Drawables.Left15Small, Rez.Drawables.Left20Small, Rez.Drawables.Left21Small, Rez.Drawables.Left22Small, Rez.Drawables.Left23Small] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.Left24Small, Rez.Drawables.Left25Small, Rez.Drawables.Right00Small, Rez.Drawables.Right01Small, Rez.Drawables.Right02Small,
                        Rez.Drawables.Right03Small, Rez.Drawables.Right04Small, Rez.Drawables.Right05Small, Rez.Drawables.Right06Small, Rez.Drawables.Right07Small] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.Right08Small, Rez.Drawables.Right09Small, Rez.Drawables.Right10Small, Rez.Drawables.Right11Small, Rez.Drawables.Right12Small,
                        Rez.Drawables.Right13Small, Rez.Drawables.Right14Small, Rez.Drawables.Right15Small, Rez.Drawables.Right16Small, Rez.Drawables.Right17Small] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.Right18Small, Rez.Drawables.Right19Small, Rez.Drawables.Right20Small, Rez.Drawables.Right21Small, Rez.Drawables.Right22Small,
                        Rez.Drawables.Right23Small, Rez.Drawables.Right24Small, Rez.Drawables.Right25Small, Rez.Drawables.Right26Small, Rez.Drawables.Right27Small] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.Right28Small, Rez.Drawables.Right29Small, Rez.Drawables.Right30Small, Rez.Drawables.Right31Small, Rez.Drawables.Right32Small,
                        Rez.Drawables.Right33Small, Rez.Drawables.Right34Small, Rez.Drawables.Right35Small, Rez.Drawables.Right36Small, Rez.Drawables.Right37Small] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.Right38Small, Rez.Drawables.Right39Small, Rez.Drawables.Right40Small, Rez.Drawables.Right41Small, Rez.Drawables.Right42Small,
                        Rez.Drawables.Right43Small, Rez.Drawables.Right44Small, Rez.Drawables.Right45Small, Rez.Drawables.Right46Small, Rez.Drawables.Right47Small] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.Right48Small, Rez.Drawables.Right49Small, Rez.Drawables.Right50Small, Rez.Drawables.Right51Small, Rez.Drawables.Right52Small,
                        Rez.Drawables.Right53Small, Rez.Drawables.Right54Small, Rez.Drawables.Right55Small, Rez.Drawables.Right56Small, Rez.Drawables.Right57Small] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.Right58Small, Rez.Drawables.Right59Small, Rez.Drawables.Right60Small, Rez.Drawables.Right61Small, Rez.Drawables.Right62Small,
                        Rez.Drawables.Right63Small, Rez.Drawables.Right64Small, Rez.Drawables.Right65Small, Rez.Drawables.Right66Small, Rez.Drawables.Right67Small] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.Right68Small, Rez.Drawables.Right69Small, Rez.Drawables.Right70Small, Rez.Drawables.Right71Small, Rez.Drawables.Right72Small,
                        Rez.Drawables.Right73Small, Rez.Drawables.Right74Small, Rez.Drawables.Right75Small, Rez.Drawables.Right76Small, Rez.Drawables.Right77Small] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.Right78Small, Rez.Drawables.Right79Small, Rez.Drawables.Right80Small, Rez.Drawables.Right81Small, Rez.Drawables.Right82Small,
                        Rez.Drawables.Right83Small, Rez.Drawables.Right84Small, Rez.Drawables.Right85Small, Rez.Drawables.Right86Small, Rez.Drawables.Right87Small] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.Right88Small, Rez.Drawables.Right89Small, Rez.Drawables.Right90Small, Rez.Drawables.Right91Small, Rez.Drawables.Right92Small,
                        Rez.Drawables.Right93Small, Rez.Drawables.Right94Small, Rez.Drawables.Right95Small, Rez.Drawables.Right96Small, Rez.Drawables.Right97Small] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.Right98Small, Rez.Drawables.Right99Small, Rez.Drawables.Top0Medium, Rez.Drawables.Top1Medium, Rez.Drawables.Top2Medium,
                        Rez.Drawables.Top3Medium, Rez.Drawables.Top4Medium, Rez.Drawables.Top5Medium, Rez.Drawables.Top6Medium, Rez.Drawables.Top7Medium] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.Top8Medium, Rez.Drawables.Top9Medium, Rez.Drawables.Top10Medium, Rez.Drawables.Top11Medium, Rez.Drawables.Top12Medium,
                        Rez.Drawables.Top13Medium, Rez.Drawables.Top14Medium, Rez.Drawables.Top15Medium, Rez.Drawables.Top16Medium, Rez.Drawables.Top17Medium] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.Top18Medium, Rez.Drawables.Top19Medium, Rez.Drawables.Top20Medium, Rez.Drawables.Top21Medium, Rez.Drawables.Top22Medium,
                        Rez.Drawables.Top23Medium, Rez.Drawables.Bottom0Medium, Rez.Drawables.Bottom1Medium, Rez.Drawables.Bottom2Medium, Rez.Drawables.Bottom3Medium] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.Bottom4Medium, Rez.Drawables.Bottom5Medium, Rez.Drawables.Bottom6Medium, Rez.Drawables.Bottom7Medium, Rez.Drawables.Bottom8Medium,
                        Rez.Drawables.Bottom9Medium, Rez.Drawables.Bottom10Medium, Rez.Drawables.Bottom11Medium, Rez.Drawables.Bottom12Medium, Rez.Drawables.Bottom13Medium] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.Bottom14Medium, Rez.Drawables.Bottom15Medium, Rez.Drawables.Bottom16Medium, Rez.Drawables.Bottom17Medium, Rez.Drawables.Bottom18Medium,
                        Rez.Drawables.Bottom19Medium, Rez.Drawables.Bottom20Medium, Rez.Drawables.Bottom21Medium, Rez.Drawables.Bottom22Medium, Rez.Drawables.Bottom23Medium] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.Bottom24Medium, Rez.Drawables.Bottom25Medium, Rez.Drawables.Bottom26Medium, Rez.Drawables.Bottom27Medium, Rez.Drawables.Bottom28Medium,
                        Rez.Drawables.Bottom29Medium, Rez.Drawables.Bottom30Medium, Rez.Drawables.Bottom31Medium, Rez.Drawables.Bottom32Medium, Rez.Drawables.Bottom33Medium] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.Bottom34Medium, Rez.Drawables.Bottom35Medium, Rez.Drawables.Bottom36Medium, Rez.Drawables.Bottom37Medium, Rez.Drawables.Bottom38Medium,
                        Rez.Drawables.Bottom39Medium, Rez.Drawables.Bottom40Medium, Rez.Drawables.Bottom41Medium, Rez.Drawables.Bottom42Medium, Rez.Drawables.Bottom43Medium] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.Bottom44Medium, Rez.Drawables.Bottom45Medium, Rez.Drawables.Bottom46Medium, Rez.Drawables.Bottom47Medium, Rez.Drawables.Bottom48Medium,
                        Rez.Drawables.Bottom49Medium, Rez.Drawables.Bottom50Medium, Rez.Drawables.Bottom51Medium, Rez.Drawables.Bottom52Medium, Rez.Drawables.Bottom53Medium] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.Bottom54Medium, Rez.Drawables.Bottom55Medium, Rez.Drawables.Bottom56Medium, Rez.Drawables.Bottom57Medium, Rez.Drawables.Bottom58Medium,
                        Rez.Drawables.Bottom59Medium, Rez.Drawables.Left00Medium, Rez.Drawables.Left01Medium, Rez.Drawables.Left02Medium, Rez.Drawables.Left03Medium] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.Left04Medium, Rez.Drawables.Left05Medium, Rez.Drawables.Left10Medium, Rez.Drawables.Left11Medium, Rez.Drawables.Left12Medium,
                        Rez.Drawables.Left13Medium, Rez.Drawables.Left14Medium, Rez.Drawables.Left15Medium, Rez.Drawables.Left20Medium, Rez.Drawables.Left21Medium] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.Left22Medium, Rez.Drawables.Left23Medium, Rez.Drawables.Left24Medium, Rez.Drawables.Left25Medium, Rez.Drawables.Right00Medium,
                        Rez.Drawables.Right01Medium, Rez.Drawables.Right02Medium, Rez.Drawables.Right03Medium, Rez.Drawables.Right04Medium, Rez.Drawables.Right05Medium] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.Right06Medium, Rez.Drawables.Right07Medium, Rez.Drawables.Right08Medium, Rez.Drawables.Right09Medium, Rez.Drawables.Right10Medium,
                        Rez.Drawables.Right11Medium, Rez.Drawables.Right12Medium, Rez.Drawables.Right13Medium, Rez.Drawables.Right14Medium, Rez.Drawables.Right15Medium] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.Right16Medium, Rez.Drawables.Right17Medium, Rez.Drawables.Right18Medium, Rez.Drawables.Right19Medium, Rez.Drawables.Right20Medium,
                        Rez.Drawables.Right21Medium, Rez.Drawables.Right22Medium, Rez.Drawables.Right23Medium, Rez.Drawables.Right24Medium, Rez.Drawables.Right25Medium] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.Right26Medium, Rez.Drawables.Right27Medium, Rez.Drawables.Right28Medium, Rez.Drawables.Right29Medium, Rez.Drawables.Right30Medium,
                        Rez.Drawables.Right31Medium, Rez.Drawables.Right32Medium, Rez.Drawables.Right33Medium, Rez.Drawables.Right34Medium, Rez.Drawables.Right35Medium] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.Right36Medium, Rez.Drawables.Right37Medium, Rez.Drawables.Right38Medium, Rez.Drawables.Right39Medium, Rez.Drawables.Right40Medium,
                        Rez.Drawables.Right41Medium, Rez.Drawables.Right42Medium, Rez.Drawables.Right43Medium, Rez.Drawables.Right44Medium, Rez.Drawables.Right45Medium] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.Right46Medium, Rez.Drawables.Right47Medium, Rez.Drawables.Right48Medium, Rez.Drawables.Right49Medium, Rez.Drawables.Right50Medium,
                        Rez.Drawables.Right51Medium, Rez.Drawables.Right52Medium, Rez.Drawables.Right53Medium, Rez.Drawables.Right54Medium, Rez.Drawables.Right55Medium] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.Right56Medium, Rez.Drawables.Right57Medium, Rez.Drawables.Right58Medium, Rez.Drawables.Right59Medium, Rez.Drawables.Right60Medium,
                        Rez.Drawables.Right61Medium, Rez.Drawables.Right62Medium, Rez.Drawables.Right63Medium, Rez.Drawables.Right64Medium, Rez.Drawables.Right65Medium] as Array<ResourceId>)[i % 10];
            case 37:
                return ([Rez.Drawables.Right66Medium, Rez.Drawables.Right67Medium, Rez.Drawables.Right68Medium, Rez.Drawables.Right69Medium, Rez.Drawables.Right70Medium,
                        Rez.Drawables.Right71Medium, Rez.Drawables.Right72Medium, Rez.Drawables.Right73Medium, Rez.Drawables.Right74Medium, Rez.Drawables.Right75Medium] as Array<ResourceId>)[i % 10];
            case 38:
                return ([Rez.Drawables.Right76Medium, Rez.Drawables.Right77Medium, Rez.Drawables.Right78Medium, Rez.Drawables.Right79Medium, Rez.Drawables.Right80Medium,
                        Rez.Drawables.Right81Medium, Rez.Drawables.Right82Medium, Rez.Drawables.Right83Medium, Rez.Drawables.Right84Medium, Rez.Drawables.Right85Medium] as Array<ResourceId>)[i % 10];
            case 39:
                return ([Rez.Drawables.Right86Medium, Rez.Drawables.Right87Medium, Rez.Drawables.Right88Medium, Rez.Drawables.Right89Medium, Rez.Drawables.Right90Medium,
                        Rez.Drawables.Right91Medium, Rez.Drawables.Right92Medium, Rez.Drawables.Right93Medium, Rez.Drawables.Right94Medium, Rez.Drawables.Right95Medium] as Array<ResourceId>)[i % 10];
            case 40:
                return ([Rez.Drawables.Right96Medium, Rez.Drawables.Right97Medium, Rez.Drawables.Right98Medium, Rez.Drawables.Right99Medium, Rez.Drawables.Top0Large,
                        Rez.Drawables.Top1Large, Rez.Drawables.Top2Large, Rez.Drawables.Top3Large, Rez.Drawables.Top4Large, Rez.Drawables.Top5Large] as Array<ResourceId>)[i % 10];
            case 41:
                return ([Rez.Drawables.Top6Large, Rez.Drawables.Top7Large, Rez.Drawables.Top8Large, Rez.Drawables.Top9Large, Rez.Drawables.Top10Large,
                        Rez.Drawables.Top11Large, Rez.Drawables.Top12Large, Rez.Drawables.Top13Large, Rez.Drawables.Top14Large, Rez.Drawables.Top15Large] as Array<ResourceId>)[i % 10];
            case 42:
                return ([Rez.Drawables.Top16Large, Rez.Drawables.Top17Large, Rez.Drawables.Top18Large, Rez.Drawables.Top19Large, Rez.Drawables.Top20Large,
                        Rez.Drawables.Top21Large, Rez.Drawables.Top22Large, Rez.Drawables.Top23Large, Rez.Drawables.Bottom0Large, Rez.Drawables.Bottom1Large] as Array<ResourceId>)[i % 10];
            case 43:
                return ([Rez.Drawables.Bottom2Large, Rez.Drawables.Bottom3Large, Rez.Drawables.Bottom4Large, Rez.Drawables.Bottom5Large, Rez.Drawables.Bottom6Large,
                        Rez.Drawables.Bottom7Large, Rez.Drawables.Bottom8Large, Rez.Drawables.Bottom9Large, Rez.Drawables.Bottom10Large, Rez.Drawables.Bottom11Large] as Array<ResourceId>)[i % 10];
            case 44:
                return ([Rez.Drawables.Bottom12Large, Rez.Drawables.Bottom13Large, Rez.Drawables.Bottom14Large, Rez.Drawables.Bottom15Large, Rez.Drawables.Bottom16Large,
                        Rez.Drawables.Bottom17Large, Rez.Drawables.Bottom18Large, Rez.Drawables.Bottom19Large, Rez.Drawables.Bottom20Large, Rez.Drawables.Bottom21Large] as Array<ResourceId>)[i % 10];
            case 45:
                return ([Rez.Drawables.Bottom22Large, Rez.Drawables.Bottom23Large, Rez.Drawables.Bottom24Large, Rez.Drawables.Bottom25Large, Rez.Drawables.Bottom26Large,
                        Rez.Drawables.Bottom27Large, Rez.Drawables.Bottom28Large, Rez.Drawables.Bottom29Large, Rez.Drawables.Bottom30Large, Rez.Drawables.Bottom31Large] as Array<ResourceId>)[i % 10];
            case 46:
                return ([Rez.Drawables.Bottom32Large, Rez.Drawables.Bottom33Large, Rez.Drawables.Bottom34Large, Rez.Drawables.Bottom35Large, Rez.Drawables.Bottom36Large,
                        Rez.Drawables.Bottom37Large, Rez.Drawables.Bottom38Large, Rez.Drawables.Bottom39Large, Rez.Drawables.Bottom40Large, Rez.Drawables.Bottom41Large] as Array<ResourceId>)[i % 10];
            case 47:
                return ([Rez.Drawables.Bottom42Large, Rez.Drawables.Bottom43Large, Rez.Drawables.Bottom44Large, Rez.Drawables.Bottom45Large, Rez.Drawables.Bottom46Large,
                        Rez.Drawables.Bottom47Large, Rez.Drawables.Bottom48Large, Rez.Drawables.Bottom49Large, Rez.Drawables.Bottom50Large, Rez.Drawables.Bottom51Large] as Array<ResourceId>)[i % 10];
            case 48:
                return ([Rez.Drawables.Bottom52Large, Rez.Drawables.Bottom53Large, Rez.Drawables.Bottom54Large, Rez.Drawables.Bottom55Large, Rez.Drawables.Bottom56Large,
                        Rez.Drawables.Bottom57Large, Rez.Drawables.Bottom58Large, Rez.Drawables.Bottom59Large, Rez.Drawables.Left00Large, Rez.Drawables.Left01Large] as Array<ResourceId>)[i % 10];
            case 49:
                return ([Rez.Drawables.Left02Large, Rez.Drawables.Left03Large, Rez.Drawables.Left04Large, Rez.Drawables.Left05Large, Rez.Drawables.Left10Large,
                        Rez.Drawables.Left11Large, Rez.Drawables.Left12Large, Rez.Drawables.Left13Large, Rez.Drawables.Left14Large, Rez.Drawables.Left15Large] as Array<ResourceId>)[i % 10];
            case 50:
                return ([Rez.Drawables.Left20Large, Rez.Drawables.Left21Large, Rez.Drawables.Left22Large, Rez.Drawables.Left23Large, Rez.Drawables.Left24Large,
                        Rez.Drawables.Left25Large, Rez.Drawables.Right00Large, Rez.Drawables.Right01Large, Rez.Drawables.Right02Large, Rez.Drawables.Right03Large] as Array<ResourceId>)[i % 10];
            case 51:
                return ([Rez.Drawables.Right04Large, Rez.Drawables.Right05Large, Rez.Drawables.Right06Large, Rez.Drawables.Right07Large, Rez.Drawables.Right08Large,
                        Rez.Drawables.Right09Large, Rez.Drawables.Right10Large, Rez.Drawables.Right11Large, Rez.Drawables.Right12Large, Rez.Drawables.Right13Large] as Array<ResourceId>)[i % 10];
            case 52:
                return ([Rez.Drawables.Right14Large, Rez.Drawables.Right15Large, Rez.Drawables.Right16Large, Rez.Drawables.Right17Large, Rez.Drawables.Right18Large,
                        Rez.Drawables.Right19Large, Rez.Drawables.Right20Large, Rez.Drawables.Right21Large, Rez.Drawables.Right22Large, Rez.Drawables.Right23Large] as Array<ResourceId>)[i % 10];
            case 53:
                return ([Rez.Drawables.Right24Large, Rez.Drawables.Right25Large, Rez.Drawables.Right26Large, Rez.Drawables.Right27Large, Rez.Drawables.Right28Large,
                        Rez.Drawables.Right29Large, Rez.Drawables.Right30Large, Rez.Drawables.Right31Large, Rez.Drawables.Right32Large, Rez.Drawables.Right33Large] as Array<ResourceId>)[i % 10];
            case 54:
                return ([Rez.Drawables.Right34Large, Rez.Drawables.Right35Large, Rez.Drawables.Right36Large, Rez.Drawables.Right37Large, Rez.Drawables.Right38Large,
                        Rez.Drawables.Right39Large, Rez.Drawables.Right40Large, Rez.Drawables.Right41Large, Rez.Drawables.Right42Large, Rez.Drawables.Right43Large] as Array<ResourceId>)[i % 10];
            case 55:
                return ([Rez.Drawables.Right44Large, Rez.Drawables.Right45Large, Rez.Drawables.Right46Large, Rez.Drawables.Right47Large, Rez.Drawables.Right48Large,
                        Rez.Drawables.Right49Large, Rez.Drawables.Right50Large, Rez.Drawables.Right51Large, Rez.Drawables.Right52Large, Rez.Drawables.Right53Large] as Array<ResourceId>)[i % 10];
            case 56:
                return ([Rez.Drawables.Right54Large, Rez.Drawables.Right55Large, Rez.Drawables.Right56Large, Rez.Drawables.Right57Large, Rez.Drawables.Right58Large,
                        Rez.Drawables.Right59Large, Rez.Drawables.Right60Large, Rez.Drawables.Right61Large, Rez.Drawables.Right62Large, Rez.Drawables.Right63Large] as Array<ResourceId>)[i % 10];
            case 57:
                return ([Rez.Drawables.Right64Large, Rez.Drawables.Right65Large, Rez.Drawables.Right66Large, Rez.Drawables.Right67Large, Rez.Drawables.Right68Large,
                        Rez.Drawables.Right69Large, Rez.Drawables.Right70Large, Rez.Drawables.Right71Large, Rez.Drawables.Right72Large, Rez.Drawables.Right73Large] as Array<ResourceId>)[i % 10];
            case 58:
                return ([Rez.Drawables.Right74Large, Rez.Drawables.Right75Large, Rez.Drawables.Right76Large, Rez.Drawables.Right77Large, Rez.Drawables.Right78Large,
                        Rez.Drawables.Right79Large, Rez.Drawables.Right80Large, Rez.Drawables.Right81Large, Rez.Drawables.Right82Large, Rez.Drawables.Right83Large] as Array<ResourceId>)[i % 10];
            case 59:
                return ([Rez.Drawables.Right84Large, Rez.Drawables.Right85Large, Rez.Drawables.Right86Large, Rez.Drawables.Right87Large, Rez.Drawables.Right88Large,
                        Rez.Drawables.Right89Large, Rez.Drawables.Right90Large, Rez.Drawables.Right91Large, Rez.Drawables.Right92Large, Rez.Drawables.Right93Large] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.Right94Large, Rez.Drawables.Right95Large, Rez.Drawables.Right96Large, Rez.Drawables.Right97Large, Rez.Drawables.Right98Large,
                        Rez.Drawables.Right99Large] as Array<ResourceId>)[i % 10];
        }
    }

    // 輪郭線の左上。xとyを3桁ずつ並べる
    const ECHO_AT = "065038065039065038065038065035065035065035065035065038065038067038067039067038067038067035067035067035067035067038067038065038065039065038065038063229063229063229063229063229063229063229063229063229063229067229067229067229067229067229067229067229067229067229067229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063129063129063129063129063129063129063129067129063129063129063129063129063129063129063129063129063129063129265129252129265129265129268129268129268129264129265129265129252129252129252129252129252129252129252129252129252129252129268129252129268129268129270129270129270129264129268129268129265129252129265129265129268129268129268129264129265129265129268129252129268129268129270129270129270129264129268129268129265129252129265129265129268129268129268129264129265129265129265129252129265129265129268129268129268129264129265129265129253129249129253129253129256129256129256129256129253129253129265129252129265129265129268129268129268129264129265129265129265129252129265129265129268129268129268129264129265129265129053022053023053022053022053018053018053018053018053022053022055022055023055022055022055018055018055018055018055022055022053022053023053022053022051235051235051235051235051235051235051235051235051235051235055235055235055235055235055235055235055235055235055235055235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051117051117051117051117051117051117051117055117051117051117051117051117051117051117051117051117051117051117276117261117276117276117280117280117280117277117276117276117261117261117261117261117261117261117261117261117261117261117279117261117279117279117283117283117283117277117279117279117276117261117276117276117280117280117280117277117276117276117279117261117279117279117283117283117283117277117279117279117276117261117276117276117280117280117280117277117276117276117276117261117276117276117280117280117280117277117276117276117262117257117262117262117265117265117265117265117262117262117276117261117276117276117280117280117280117277117276117276117276117261117276117276117280117280117280117277117276117276117043000043000043000043000043000043000043000043000043000043000046000046000046000046000046000046000046000046000046000046000043000043000043000043000041240041240041240041240041240041240041240041240041240041240046240046240046240046240046240046240046240046240046240046240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041107041107041107041107041107041107041107046107041107041107041107041107041107041107041107041107041107041107285107268107285107285107289107289107289107285107285107285107268107268107268107268107268107268107268107268107268107268107289107268107289107289107293107293107293107285107289107289107285107268107285107285107289107289107289107285107285107285107289107268107289107289107293107293107293107285107289107289107285107268107285107285107289107289107289107285107285107285107285107268107285107285107289107289107289107285107285107285107269107264107269107269107272107272107272107272107269107269107285107268107285107285107289107289107289107285107285107285107285107268107285107285107289107289107289107285107285107285107";

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;
}
