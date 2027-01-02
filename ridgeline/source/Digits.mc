// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 選べる最後の数字の形。DigitSettings.Shape の番号
    const LAST_SHAPE = 5;

    // 数字の傾きを選べるか
    const HAS_SLANTS = false;

    // 選ぶ前の傾き
    const SLANT = DigitSettings.SLANTED;

    // 分にも色を付けるか
    const MINUTE_COLORED = false;

    // 1つの画像に並ぶ、板の数
    const PLATES = 2;

    // 1つの画像に並ぶ、常時表示の輪郭の数
    const LINES = 5;

    // ((((形 * 傾きの数 + 傾き) * 3 + 大きさ) * 3 + 太さ) * 7 + 板なら 数字 / 2、輪郭なら 5 + 数字 / 5。ナガレは傾き0だけ
    function digit(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.PlateStandardSlantedLightSmall0, all.PlateStandardSlantedLightSmall2, all.PlateStandardSlantedLightSmall4, all.PlateStandardSlantedLightSmall6, all.PlateStandardSlantedLightSmall8,
                        all.LineStandardSlantedLightSmall0, all.LineStandardSlantedLightSmall5, all.PlateStandardSlantedRegularSmall0, all.PlateStandardSlantedRegularSmall2, all.PlateStandardSlantedRegularSmall4] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.PlateStandardSlantedRegularSmall6, all.PlateStandardSlantedRegularSmall8, all.LineStandardSlantedRegularSmall0, all.LineStandardSlantedRegularSmall5, all.PlateStandardSlantedBoldSmall0,
                        all.PlateStandardSlantedBoldSmall2, all.PlateStandardSlantedBoldSmall4, all.PlateStandardSlantedBoldSmall6, all.PlateStandardSlantedBoldSmall8, all.LineStandardSlantedBoldSmall0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.LineStandardSlantedBoldSmall5, all.PlateStandardSlantedLightMedium0, all.PlateStandardSlantedLightMedium2, all.PlateStandardSlantedLightMedium4, all.PlateStandardSlantedLightMedium6,
                        all.PlateStandardSlantedLightMedium8, all.LineStandardSlantedLightMedium0, all.LineStandardSlantedLightMedium5, all.PlateStandardSlantedRegularMedium0, all.PlateStandardSlantedRegularMedium2] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.PlateStandardSlantedRegularMedium4, all.PlateStandardSlantedRegularMedium6, all.PlateStandardSlantedRegularMedium8, all.LineStandardSlantedRegularMedium0, all.LineStandardSlantedRegularMedium5,
                        all.PlateStandardSlantedBoldMedium0, all.PlateStandardSlantedBoldMedium2, all.PlateStandardSlantedBoldMedium4, all.PlateStandardSlantedBoldMedium6, all.PlateStandardSlantedBoldMedium8] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.LineStandardSlantedBoldMedium0, all.LineStandardSlantedBoldMedium5, all.PlateStandardSlantedLightLarge0, all.PlateStandardSlantedLightLarge2, all.PlateStandardSlantedLightLarge4,
                        all.PlateStandardSlantedLightLarge6, all.PlateStandardSlantedLightLarge8, all.LineStandardSlantedLightLarge0, all.LineStandardSlantedLightLarge5, all.PlateStandardSlantedRegularLarge0] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.PlateStandardSlantedRegularLarge2, all.PlateStandardSlantedRegularLarge4, all.PlateStandardSlantedRegularLarge6, all.PlateStandardSlantedRegularLarge8, all.LineStandardSlantedRegularLarge0,
                        all.LineStandardSlantedRegularLarge5, all.PlateStandardSlantedBoldLarge0, all.PlateStandardSlantedBoldLarge2, all.PlateStandardSlantedBoldLarge4, all.PlateStandardSlantedBoldLarge6] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.PlateStandardSlantedBoldLarge8, all.LineStandardSlantedBoldLarge0, all.LineStandardSlantedBoldLarge5, all.PlateChamferSlantedLightSmall0, all.PlateChamferSlantedLightSmall2,
                        all.PlateChamferSlantedLightSmall4, all.PlateChamferSlantedLightSmall6, all.PlateChamferSlantedLightSmall8, all.LineChamferSlantedLightSmall0, all.LineChamferSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.PlateChamferSlantedRegularSmall0, all.PlateChamferSlantedRegularSmall2, all.PlateChamferSlantedRegularSmall4, all.PlateChamferSlantedRegularSmall6, all.PlateChamferSlantedRegularSmall8,
                        all.LineChamferSlantedRegularSmall0, all.LineChamferSlantedRegularSmall5, all.PlateChamferSlantedBoldSmall0, all.PlateChamferSlantedBoldSmall2, all.PlateChamferSlantedBoldSmall4] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.PlateChamferSlantedBoldSmall6, all.PlateChamferSlantedBoldSmall8, all.LineChamferSlantedBoldSmall0, all.LineChamferSlantedBoldSmall5, all.PlateChamferSlantedLightMedium0,
                        all.PlateChamferSlantedLightMedium2, all.PlateChamferSlantedLightMedium4, all.PlateChamferSlantedLightMedium6, all.PlateChamferSlantedLightMedium8, all.LineChamferSlantedLightMedium0] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.LineChamferSlantedLightMedium5, all.PlateChamferSlantedRegularMedium0, all.PlateChamferSlantedRegularMedium2, all.PlateChamferSlantedRegularMedium4, all.PlateChamferSlantedRegularMedium6,
                        all.PlateChamferSlantedRegularMedium8, all.LineChamferSlantedRegularMedium0, all.LineChamferSlantedRegularMedium5, all.PlateChamferSlantedBoldMedium0, all.PlateChamferSlantedBoldMedium2] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.PlateChamferSlantedBoldMedium4, all.PlateChamferSlantedBoldMedium6, all.PlateChamferSlantedBoldMedium8, all.LineChamferSlantedBoldMedium0, all.LineChamferSlantedBoldMedium5,
                        all.PlateChamferSlantedLightLarge0, all.PlateChamferSlantedLightLarge2, all.PlateChamferSlantedLightLarge4, all.PlateChamferSlantedLightLarge6, all.PlateChamferSlantedLightLarge8] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.LineChamferSlantedLightLarge0, all.LineChamferSlantedLightLarge5, all.PlateChamferSlantedRegularLarge0, all.PlateChamferSlantedRegularLarge2, all.PlateChamferSlantedRegularLarge4,
                        all.PlateChamferSlantedRegularLarge6, all.PlateChamferSlantedRegularLarge8, all.LineChamferSlantedRegularLarge0, all.LineChamferSlantedRegularLarge5, all.PlateChamferSlantedBoldLarge0] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.PlateChamferSlantedBoldLarge2, all.PlateChamferSlantedBoldLarge4, all.PlateChamferSlantedBoldLarge6, all.PlateChamferSlantedBoldLarge8, all.LineChamferSlantedBoldLarge0,
                        all.LineChamferSlantedBoldLarge5, all.PlatePixelSlantedLightSmall0, all.PlatePixelSlantedLightSmall2, all.PlatePixelSlantedLightSmall4, all.PlatePixelSlantedLightSmall6] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.PlatePixelSlantedLightSmall8, all.LinePixelSlantedLightSmall0, all.LinePixelSlantedLightSmall5, all.PlatePixelSlantedRegularSmall0, all.PlatePixelSlantedRegularSmall2,
                        all.PlatePixelSlantedRegularSmall4, all.PlatePixelSlantedRegularSmall6, all.PlatePixelSlantedRegularSmall8, all.LinePixelSlantedRegularSmall0, all.LinePixelSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.PlatePixelSlantedBoldSmall0, all.PlatePixelSlantedBoldSmall2, all.PlatePixelSlantedBoldSmall4, all.PlatePixelSlantedBoldSmall6, all.PlatePixelSlantedBoldSmall8,
                        all.LinePixelSlantedBoldSmall0, all.LinePixelSlantedBoldSmall5, all.PlatePixelSlantedLightMedium0, all.PlatePixelSlantedLightMedium2, all.PlatePixelSlantedLightMedium4] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.PlatePixelSlantedLightMedium6, all.PlatePixelSlantedLightMedium8, all.LinePixelSlantedLightMedium0, all.LinePixelSlantedLightMedium5, all.PlatePixelSlantedRegularMedium0,
                        all.PlatePixelSlantedRegularMedium2, all.PlatePixelSlantedRegularMedium4, all.PlatePixelSlantedRegularMedium6, all.PlatePixelSlantedRegularMedium8, all.LinePixelSlantedRegularMedium0] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.LinePixelSlantedRegularMedium5, all.PlatePixelSlantedBoldMedium0, all.PlatePixelSlantedBoldMedium2, all.PlatePixelSlantedBoldMedium4, all.PlatePixelSlantedBoldMedium6,
                        all.PlatePixelSlantedBoldMedium8, all.LinePixelSlantedBoldMedium0, all.LinePixelSlantedBoldMedium5, all.PlatePixelSlantedLightLarge0, all.PlatePixelSlantedLightLarge2] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.PlatePixelSlantedLightLarge4, all.PlatePixelSlantedLightLarge6, all.PlatePixelSlantedLightLarge8, all.LinePixelSlantedLightLarge0, all.LinePixelSlantedLightLarge5,
                        all.PlatePixelSlantedRegularLarge0, all.PlatePixelSlantedRegularLarge2, all.PlatePixelSlantedRegularLarge4, all.PlatePixelSlantedRegularLarge6, all.PlatePixelSlantedRegularLarge8] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.LinePixelSlantedRegularLarge0, all.LinePixelSlantedRegularLarge5, all.PlatePixelSlantedBoldLarge0, all.PlatePixelSlantedBoldLarge2, all.PlatePixelSlantedBoldLarge4,
                        all.PlatePixelSlantedBoldLarge6, all.PlatePixelSlantedBoldLarge8, all.LinePixelSlantedBoldLarge0, all.LinePixelSlantedBoldLarge5, all.PlateInlineSlantedLightSmall0] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.PlateInlineSlantedLightSmall2, all.PlateInlineSlantedLightSmall4, all.PlateInlineSlantedLightSmall6, all.PlateInlineSlantedLightSmall8, all.LineInlineSlantedLightSmall0,
                        all.LineInlineSlantedLightSmall5, all.PlateInlineSlantedRegularSmall0, all.PlateInlineSlantedRegularSmall2, all.PlateInlineSlantedRegularSmall4, all.PlateInlineSlantedRegularSmall6] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.PlateInlineSlantedRegularSmall8, all.LineInlineSlantedRegularSmall0, all.LineInlineSlantedRegularSmall5, all.PlateInlineSlantedBoldSmall0, all.PlateInlineSlantedBoldSmall2,
                        all.PlateInlineSlantedBoldSmall4, all.PlateInlineSlantedBoldSmall6, all.PlateInlineSlantedBoldSmall8, all.LineInlineSlantedBoldSmall0, all.LineInlineSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.PlateInlineSlantedLightMedium0, all.PlateInlineSlantedLightMedium2, all.PlateInlineSlantedLightMedium4, all.PlateInlineSlantedLightMedium6, all.PlateInlineSlantedLightMedium8,
                        all.LineInlineSlantedLightMedium0, all.LineInlineSlantedLightMedium5, all.PlateInlineSlantedRegularMedium0, all.PlateInlineSlantedRegularMedium2, all.PlateInlineSlantedRegularMedium4] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.PlateInlineSlantedRegularMedium6, all.PlateInlineSlantedRegularMedium8, all.LineInlineSlantedRegularMedium0, all.LineInlineSlantedRegularMedium5, all.PlateInlineSlantedBoldMedium0,
                        all.PlateInlineSlantedBoldMedium2, all.PlateInlineSlantedBoldMedium4, all.PlateInlineSlantedBoldMedium6, all.PlateInlineSlantedBoldMedium8, all.LineInlineSlantedBoldMedium0] as Array<ResourceId>)[i % 10];
            case 23:
                return ([all.LineInlineSlantedBoldMedium5, all.PlateInlineSlantedLightLarge0, all.PlateInlineSlantedLightLarge2, all.PlateInlineSlantedLightLarge4, all.PlateInlineSlantedLightLarge6,
                        all.PlateInlineSlantedLightLarge8, all.LineInlineSlantedLightLarge0, all.LineInlineSlantedLightLarge5, all.PlateInlineSlantedRegularLarge0, all.PlateInlineSlantedRegularLarge2] as Array<ResourceId>)[i % 10];
            case 24:
                return ([all.PlateInlineSlantedRegularLarge4, all.PlateInlineSlantedRegularLarge6, all.PlateInlineSlantedRegularLarge8, all.LineInlineSlantedRegularLarge0, all.LineInlineSlantedRegularLarge5,
                        all.PlateInlineSlantedBoldLarge0, all.PlateInlineSlantedBoldLarge2, all.PlateInlineSlantedBoldLarge4, all.PlateInlineSlantedBoldLarge6, all.PlateInlineSlantedBoldLarge8] as Array<ResourceId>)[i % 10];
            case 25:
                return ([all.LineInlineSlantedBoldLarge0, all.LineInlineSlantedBoldLarge5, all.PlateShadowSlantedLightSmall0, all.PlateShadowSlantedLightSmall2, all.PlateShadowSlantedLightSmall4,
                        all.PlateShadowSlantedLightSmall6, all.PlateShadowSlantedLightSmall8, all.LineShadowSlantedLightSmall0, all.LineShadowSlantedLightSmall5, all.PlateShadowSlantedRegularSmall0] as Array<ResourceId>)[i % 10];
            case 26:
                return ([all.PlateShadowSlantedRegularSmall2, all.PlateShadowSlantedRegularSmall4, all.PlateShadowSlantedRegularSmall6, all.PlateShadowSlantedRegularSmall8, all.LineShadowSlantedRegularSmall0,
                        all.LineShadowSlantedRegularSmall5, all.PlateShadowSlantedBoldSmall0, all.PlateShadowSlantedBoldSmall2, all.PlateShadowSlantedBoldSmall4, all.PlateShadowSlantedBoldSmall6] as Array<ResourceId>)[i % 10];
            case 27:
                return ([all.PlateShadowSlantedBoldSmall8, all.LineShadowSlantedBoldSmall0, all.LineShadowSlantedBoldSmall5, all.PlateShadowSlantedLightMedium0, all.PlateShadowSlantedLightMedium2,
                        all.PlateShadowSlantedLightMedium4, all.PlateShadowSlantedLightMedium6, all.PlateShadowSlantedLightMedium8, all.LineShadowSlantedLightMedium0, all.LineShadowSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([all.PlateShadowSlantedRegularMedium0, all.PlateShadowSlantedRegularMedium2, all.PlateShadowSlantedRegularMedium4, all.PlateShadowSlantedRegularMedium6, all.PlateShadowSlantedRegularMedium8,
                        all.LineShadowSlantedRegularMedium0, all.LineShadowSlantedRegularMedium5, all.PlateShadowSlantedBoldMedium0, all.PlateShadowSlantedBoldMedium2, all.PlateShadowSlantedBoldMedium4] as Array<ResourceId>)[i % 10];
            case 29:
                return ([all.PlateShadowSlantedBoldMedium6, all.PlateShadowSlantedBoldMedium8, all.LineShadowSlantedBoldMedium0, all.LineShadowSlantedBoldMedium5, all.PlateShadowSlantedLightLarge0,
                        all.PlateShadowSlantedLightLarge2, all.PlateShadowSlantedLightLarge4, all.PlateShadowSlantedLightLarge6, all.PlateShadowSlantedLightLarge8, all.LineShadowSlantedLightLarge0] as Array<ResourceId>)[i % 10];
            case 30:
                return ([all.LineShadowSlantedLightLarge5, all.PlateShadowSlantedRegularLarge0, all.PlateShadowSlantedRegularLarge2, all.PlateShadowSlantedRegularLarge4, all.PlateShadowSlantedRegularLarge6,
                        all.PlateShadowSlantedRegularLarge8, all.LineShadowSlantedRegularLarge0, all.LineShadowSlantedRegularLarge5, all.PlateShadowSlantedBoldLarge0, all.PlateShadowSlantedBoldLarge2] as Array<ResourceId>)[i % 10];
            case 31:
                return ([all.PlateShadowSlantedBoldLarge4, all.PlateShadowSlantedBoldLarge6, all.PlateShadowSlantedBoldLarge8, all.LineShadowSlantedBoldLarge0, all.LineShadowSlantedBoldLarge5,
                        all.PlateHalftoneSlantedLightSmall0, all.PlateHalftoneSlantedLightSmall2, all.PlateHalftoneSlantedLightSmall4, all.PlateHalftoneSlantedLightSmall6, all.PlateHalftoneSlantedLightSmall8] as Array<ResourceId>)[i % 10];
            case 32:
                return ([all.LineHalftoneSlantedLightSmall0, all.LineHalftoneSlantedLightSmall5, all.PlateHalftoneSlantedRegularSmall0, all.PlateHalftoneSlantedRegularSmall2, all.PlateHalftoneSlantedRegularSmall4,
                        all.PlateHalftoneSlantedRegularSmall6, all.PlateHalftoneSlantedRegularSmall8, all.LineHalftoneSlantedRegularSmall0, all.LineHalftoneSlantedRegularSmall5, all.PlateHalftoneSlantedBoldSmall0] as Array<ResourceId>)[i % 10];
            case 33:
                return ([all.PlateHalftoneSlantedBoldSmall2, all.PlateHalftoneSlantedBoldSmall4, all.PlateHalftoneSlantedBoldSmall6, all.PlateHalftoneSlantedBoldSmall8, all.LineHalftoneSlantedBoldSmall0,
                        all.LineHalftoneSlantedBoldSmall5, all.PlateHalftoneSlantedLightMedium0, all.PlateHalftoneSlantedLightMedium2, all.PlateHalftoneSlantedLightMedium4, all.PlateHalftoneSlantedLightMedium6] as Array<ResourceId>)[i % 10];
            case 34:
                return ([all.PlateHalftoneSlantedLightMedium8, all.LineHalftoneSlantedLightMedium0, all.LineHalftoneSlantedLightMedium5, all.PlateHalftoneSlantedRegularMedium0, all.PlateHalftoneSlantedRegularMedium2,
                        all.PlateHalftoneSlantedRegularMedium4, all.PlateHalftoneSlantedRegularMedium6, all.PlateHalftoneSlantedRegularMedium8, all.LineHalftoneSlantedRegularMedium0, all.LineHalftoneSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([all.PlateHalftoneSlantedBoldMedium0, all.PlateHalftoneSlantedBoldMedium2, all.PlateHalftoneSlantedBoldMedium4, all.PlateHalftoneSlantedBoldMedium6, all.PlateHalftoneSlantedBoldMedium8,
                        all.LineHalftoneSlantedBoldMedium0, all.LineHalftoneSlantedBoldMedium5, all.PlateHalftoneSlantedLightLarge0, all.PlateHalftoneSlantedLightLarge2, all.PlateHalftoneSlantedLightLarge4] as Array<ResourceId>)[i % 10];
            case 36:
                return ([all.PlateHalftoneSlantedLightLarge6, all.PlateHalftoneSlantedLightLarge8, all.LineHalftoneSlantedLightLarge0, all.LineHalftoneSlantedLightLarge5, all.PlateHalftoneSlantedRegularLarge0,
                        all.PlateHalftoneSlantedRegularLarge2, all.PlateHalftoneSlantedRegularLarge4, all.PlateHalftoneSlantedRegularLarge6, all.PlateHalftoneSlantedRegularLarge8, all.LineHalftoneSlantedRegularLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([all.LineHalftoneSlantedRegularLarge5, all.PlateHalftoneSlantedBoldLarge0, all.PlateHalftoneSlantedBoldLarge2, all.PlateHalftoneSlantedBoldLarge4, all.PlateHalftoneSlantedBoldLarge6,
                        all.PlateHalftoneSlantedBoldLarge8, all.LineHalftoneSlantedBoldLarge0, all.LineHalftoneSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
        }
    }

    // 1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function cells(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [78, 108, 120, 106, 192, 90, 120, 192, 192, 176] as Array<Number>;
            case 1: return [92, 127, 106, 90, 192, 72, 106, 192, 192, 174] as Array<Number>;
            default: return [102, 141, 96, 78, 192, 57, 96, 192, 192, 171] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [120, 90, 150, 210] as Array<Number>;
            case 1: return [106, 72, 178, 247] as Array<Number>;
            default: return [96, 57, 198, 276] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[125, 112, 70, 183], [195, 96, 70, 183]] as Array<Array<Number>>;
            case 1: return [[112, 97, 83, 215], [195, 79, 83, 215]] as Array<Array<Number>>;
            default: return [[102, 85, 93, 241], [195, 64, 93, 241]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-150, 153, 300, 57, 300, 330, -150, 330] as Array<Number>;
            case 1: return [-136, 171, 314, 75, 314, 348, -136, 348] as Array<Number>;
            default: return [-126, 186, 324, 90, 324, 363, -126, 363] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[-150, 67, 300, -28, 300, -150, -150, -150], [-150, 238, 300, 143, 300, 390, -150, 390]] as Array<Array<Number>>;
            case 1: return [[-136, 69, 314, -26, 314, -132, -136, -132], [-136, 273, 314, 177, 314, 408, -136, 408]] as Array<Array<Number>>;
            default: return [[-126, 72, 324, -24, 324, -117, -126, -117], [-126, 299, 324, 204, 324, 423, -126, 423]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [112, 127, 139] as Array<Number>;

    // 1つの大きさの、色の帯の数
    const COLORS = 12;

    // そのうち、元の色の数。残りは選べる配色で、1つにつき PALETTE_VARIANTS 枚
    const OWN_COLORS = 1;

    // 選べる配色1つの、色の帯の数
    const PALETTE_VARIANTS = 1;

    // 色の帯の幅
    const STRIP = 16;

    // 右へ1つ進むごとに、帯を上にずらす量
    const STRIP_LEAN = 0;

    // 色の帯を並べ始める左上と、並べる数。大きさの順
    const COLOR_AT = [
        [120, 90, 10],
        [106, 72, 12],
        [96, 57, 13],
    ] as Array<Array<Number>>;

    // 大きさ * COLORS + 種類
    function color(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.ColorSmall0, all.ColorOceanSmall0, all.ColorAuroraSmall0, all.ColorForestSmall0, all.ColorFlameSmall0,
                        all.ColorSakuraSmall0, all.ColorMonoSmall0, all.ColorBlackSmall0, all.ColorWhitestoneSmall0, all.ColorTealGreenSmall0] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.ColorRedPinkSmall0, all.ColorSunriseSmall0, all.ColorMedium0, all.ColorOceanMedium0, all.ColorAuroraMedium0,
                        all.ColorForestMedium0, all.ColorFlameMedium0, all.ColorSakuraMedium0, all.ColorMonoMedium0, all.ColorBlackMedium0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.ColorWhitestoneMedium0, all.ColorTealGreenMedium0, all.ColorRedPinkMedium0, all.ColorSunriseMedium0, all.ColorLarge0,
                        all.ColorOceanLarge0, all.ColorAuroraLarge0, all.ColorForestLarge0, all.ColorFlameLarge0, all.ColorSakuraLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([all.ColorMonoLarge0, all.ColorBlackLarge0, all.ColorWhitestoneLarge0, all.ColorTealGreenLarge0, all.ColorRedPinkLarge0,
                        all.ColorSunriseLarge0] as Array<ResourceId>)[i % 10];
        }
    }

    // 1つの大きさの輪郭線の数
    const ECHO_SET = 202;

    // 上、下、左、右の最初の番号
    const ECHO_START = [0, 24, 84, 102] as Array<Number>;

    // 輪郭線。大きさごとに、上(時)、下(分)、左(時の十*6+分の十)、右(時の一*10+分の一)
    function echo(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.Top0Small, all.Top1Small, all.Top2Small, all.Top3Small, all.Top4Small,
                        all.Top5Small, all.Top6Small, all.Top7Small, all.Top8Small, all.Top9Small] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.Top10Small, all.Top11Small, all.Top12Small, all.Top13Small, all.Top14Small,
                        all.Top15Small, all.Top16Small, all.Top17Small, all.Top18Small, all.Top19Small] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.Top20Small, all.Top21Small, all.Top22Small, all.Top23Small, all.Bottom0Small,
                        all.Bottom1Small, all.Bottom2Small, all.Bottom3Small, all.Bottom4Small, all.Bottom5Small] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.Bottom6Small, all.Bottom7Small, all.Bottom8Small, all.Bottom9Small, all.Bottom10Small,
                        all.Bottom11Small, all.Bottom12Small, all.Bottom13Small, all.Bottom14Small, all.Bottom15Small] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.Bottom16Small, all.Bottom17Small, all.Bottom18Small, all.Bottom19Small, all.Bottom20Small,
                        all.Bottom21Small, all.Bottom22Small, all.Bottom23Small, all.Bottom24Small, all.Bottom25Small] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.Bottom26Small, all.Bottom27Small, all.Bottom28Small, all.Bottom29Small, all.Bottom30Small,
                        all.Bottom31Small, all.Bottom32Small, all.Bottom33Small, all.Bottom34Small, all.Bottom35Small] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.Bottom36Small, all.Bottom37Small, all.Bottom38Small, all.Bottom39Small, all.Bottom40Small,
                        all.Bottom41Small, all.Bottom42Small, all.Bottom43Small, all.Bottom44Small, all.Bottom45Small] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.Bottom46Small, all.Bottom47Small, all.Bottom48Small, all.Bottom49Small, all.Bottom50Small,
                        all.Bottom51Small, all.Bottom52Small, all.Bottom53Small, all.Bottom54Small, all.Bottom55Small] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.Bottom56Small, all.Bottom57Small, all.Bottom58Small, all.Bottom59Small, all.Left00Small,
                        all.Left01Small, all.Left02Small, all.Left03Small, all.Left04Small, all.Left05Small] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.Left10Small, all.Left11Small, all.Left12Small, all.Left13Small, all.Left14Small,
                        all.Left15Small, all.Left20Small, all.Left21Small, all.Left22Small, all.Left23Small] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.Left24Small, all.Left25Small, all.Right00Small, all.Right01Small, all.Right02Small,
                        all.Right03Small, all.Right04Small, all.Right05Small, all.Right06Small, all.Right07Small] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.Right08Small, all.Right09Small, all.Right10Small, all.Right11Small, all.Right12Small,
                        all.Right13Small, all.Right14Small, all.Right15Small, all.Right16Small, all.Right17Small] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.Right18Small, all.Right19Small, all.Right20Small, all.Right21Small, all.Right22Small,
                        all.Right23Small, all.Right24Small, all.Right25Small, all.Right26Small, all.Right27Small] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.Right28Small, all.Right29Small, all.Right30Small, all.Right31Small, all.Right32Small,
                        all.Right33Small, all.Right34Small, all.Right35Small, all.Right36Small, all.Right37Small] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.Right38Small, all.Right39Small, all.Right40Small, all.Right41Small, all.Right42Small,
                        all.Right43Small, all.Right44Small, all.Right45Small, all.Right46Small, all.Right47Small] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.Right48Small, all.Right49Small, all.Right50Small, all.Right51Small, all.Right52Small,
                        all.Right53Small, all.Right54Small, all.Right55Small, all.Right56Small, all.Right57Small] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.Right58Small, all.Right59Small, all.Right60Small, all.Right61Small, all.Right62Small,
                        all.Right63Small, all.Right64Small, all.Right65Small, all.Right66Small, all.Right67Small] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.Right68Small, all.Right69Small, all.Right70Small, all.Right71Small, all.Right72Small,
                        all.Right73Small, all.Right74Small, all.Right75Small, all.Right76Small, all.Right77Small] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.Right78Small, all.Right79Small, all.Right80Small, all.Right81Small, all.Right82Small,
                        all.Right83Small, all.Right84Small, all.Right85Small, all.Right86Small, all.Right87Small] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.Right88Small, all.Right89Small, all.Right90Small, all.Right91Small, all.Right92Small,
                        all.Right93Small, all.Right94Small, all.Right95Small, all.Right96Small, all.Right97Small] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.Right98Small, all.Right99Small, all.Top0Medium, all.Top1Medium, all.Top2Medium,
                        all.Top3Medium, all.Top4Medium, all.Top5Medium, all.Top6Medium, all.Top7Medium] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.Top8Medium, all.Top9Medium, all.Top10Medium, all.Top11Medium, all.Top12Medium,
                        all.Top13Medium, all.Top14Medium, all.Top15Medium, all.Top16Medium, all.Top17Medium] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.Top18Medium, all.Top19Medium, all.Top20Medium, all.Top21Medium, all.Top22Medium,
                        all.Top23Medium, all.Bottom0Medium, all.Bottom1Medium, all.Bottom2Medium, all.Bottom3Medium] as Array<ResourceId>)[i % 10];
            case 23:
                return ([all.Bottom4Medium, all.Bottom5Medium, all.Bottom6Medium, all.Bottom7Medium, all.Bottom8Medium,
                        all.Bottom9Medium, all.Bottom10Medium, all.Bottom11Medium, all.Bottom12Medium, all.Bottom13Medium] as Array<ResourceId>)[i % 10];
            case 24:
                return ([all.Bottom14Medium, all.Bottom15Medium, all.Bottom16Medium, all.Bottom17Medium, all.Bottom18Medium,
                        all.Bottom19Medium, all.Bottom20Medium, all.Bottom21Medium, all.Bottom22Medium, all.Bottom23Medium] as Array<ResourceId>)[i % 10];
            case 25:
                return ([all.Bottom24Medium, all.Bottom25Medium, all.Bottom26Medium, all.Bottom27Medium, all.Bottom28Medium,
                        all.Bottom29Medium, all.Bottom30Medium, all.Bottom31Medium, all.Bottom32Medium, all.Bottom33Medium] as Array<ResourceId>)[i % 10];
            case 26:
                return ([all.Bottom34Medium, all.Bottom35Medium, all.Bottom36Medium, all.Bottom37Medium, all.Bottom38Medium,
                        all.Bottom39Medium, all.Bottom40Medium, all.Bottom41Medium, all.Bottom42Medium, all.Bottom43Medium] as Array<ResourceId>)[i % 10];
            case 27:
                return ([all.Bottom44Medium, all.Bottom45Medium, all.Bottom46Medium, all.Bottom47Medium, all.Bottom48Medium,
                        all.Bottom49Medium, all.Bottom50Medium, all.Bottom51Medium, all.Bottom52Medium, all.Bottom53Medium] as Array<ResourceId>)[i % 10];
            case 28:
                return ([all.Bottom54Medium, all.Bottom55Medium, all.Bottom56Medium, all.Bottom57Medium, all.Bottom58Medium,
                        all.Bottom59Medium, all.Left00Medium, all.Left01Medium, all.Left02Medium, all.Left03Medium] as Array<ResourceId>)[i % 10];
            case 29:
                return ([all.Left04Medium, all.Left05Medium, all.Left10Medium, all.Left11Medium, all.Left12Medium,
                        all.Left13Medium, all.Left14Medium, all.Left15Medium, all.Left20Medium, all.Left21Medium] as Array<ResourceId>)[i % 10];
            case 30:
                return ([all.Left22Medium, all.Left23Medium, all.Left24Medium, all.Left25Medium, all.Right00Medium,
                        all.Right01Medium, all.Right02Medium, all.Right03Medium, all.Right04Medium, all.Right05Medium] as Array<ResourceId>)[i % 10];
            case 31:
                return ([all.Right06Medium, all.Right07Medium, all.Right08Medium, all.Right09Medium, all.Right10Medium,
                        all.Right11Medium, all.Right12Medium, all.Right13Medium, all.Right14Medium, all.Right15Medium] as Array<ResourceId>)[i % 10];
            case 32:
                return ([all.Right16Medium, all.Right17Medium, all.Right18Medium, all.Right19Medium, all.Right20Medium,
                        all.Right21Medium, all.Right22Medium, all.Right23Medium, all.Right24Medium, all.Right25Medium] as Array<ResourceId>)[i % 10];
            case 33:
                return ([all.Right26Medium, all.Right27Medium, all.Right28Medium, all.Right29Medium, all.Right30Medium,
                        all.Right31Medium, all.Right32Medium, all.Right33Medium, all.Right34Medium, all.Right35Medium] as Array<ResourceId>)[i % 10];
            case 34:
                return ([all.Right36Medium, all.Right37Medium, all.Right38Medium, all.Right39Medium, all.Right40Medium,
                        all.Right41Medium, all.Right42Medium, all.Right43Medium, all.Right44Medium, all.Right45Medium] as Array<ResourceId>)[i % 10];
            case 35:
                return ([all.Right46Medium, all.Right47Medium, all.Right48Medium, all.Right49Medium, all.Right50Medium,
                        all.Right51Medium, all.Right52Medium, all.Right53Medium, all.Right54Medium, all.Right55Medium] as Array<ResourceId>)[i % 10];
            case 36:
                return ([all.Right56Medium, all.Right57Medium, all.Right58Medium, all.Right59Medium, all.Right60Medium,
                        all.Right61Medium, all.Right62Medium, all.Right63Medium, all.Right64Medium, all.Right65Medium] as Array<ResourceId>)[i % 10];
            case 37:
                return ([all.Right66Medium, all.Right67Medium, all.Right68Medium, all.Right69Medium, all.Right70Medium,
                        all.Right71Medium, all.Right72Medium, all.Right73Medium, all.Right74Medium, all.Right75Medium] as Array<ResourceId>)[i % 10];
            case 38:
                return ([all.Right76Medium, all.Right77Medium, all.Right78Medium, all.Right79Medium, all.Right80Medium,
                        all.Right81Medium, all.Right82Medium, all.Right83Medium, all.Right84Medium, all.Right85Medium] as Array<ResourceId>)[i % 10];
            case 39:
                return ([all.Right86Medium, all.Right87Medium, all.Right88Medium, all.Right89Medium, all.Right90Medium,
                        all.Right91Medium, all.Right92Medium, all.Right93Medium, all.Right94Medium, all.Right95Medium] as Array<ResourceId>)[i % 10];
            case 40:
                return ([all.Right96Medium, all.Right97Medium, all.Right98Medium, all.Right99Medium, all.Top0Large,
                        all.Top1Large, all.Top2Large, all.Top3Large, all.Top4Large, all.Top5Large] as Array<ResourceId>)[i % 10];
            case 41:
                return ([all.Top6Large, all.Top7Large, all.Top8Large, all.Top9Large, all.Top10Large,
                        all.Top11Large, all.Top12Large, all.Top13Large, all.Top14Large, all.Top15Large] as Array<ResourceId>)[i % 10];
            case 42:
                return ([all.Top16Large, all.Top17Large, all.Top18Large, all.Top19Large, all.Top20Large,
                        all.Top21Large, all.Top22Large, all.Top23Large, all.Bottom0Large, all.Bottom1Large] as Array<ResourceId>)[i % 10];
            case 43:
                return ([all.Bottom2Large, all.Bottom3Large, all.Bottom4Large, all.Bottom5Large, all.Bottom6Large,
                        all.Bottom7Large, all.Bottom8Large, all.Bottom9Large, all.Bottom10Large, all.Bottom11Large] as Array<ResourceId>)[i % 10];
            case 44:
                return ([all.Bottom12Large, all.Bottom13Large, all.Bottom14Large, all.Bottom15Large, all.Bottom16Large,
                        all.Bottom17Large, all.Bottom18Large, all.Bottom19Large, all.Bottom20Large, all.Bottom21Large] as Array<ResourceId>)[i % 10];
            case 45:
                return ([all.Bottom22Large, all.Bottom23Large, all.Bottom24Large, all.Bottom25Large, all.Bottom26Large,
                        all.Bottom27Large, all.Bottom28Large, all.Bottom29Large, all.Bottom30Large, all.Bottom31Large] as Array<ResourceId>)[i % 10];
            case 46:
                return ([all.Bottom32Large, all.Bottom33Large, all.Bottom34Large, all.Bottom35Large, all.Bottom36Large,
                        all.Bottom37Large, all.Bottom38Large, all.Bottom39Large, all.Bottom40Large, all.Bottom41Large] as Array<ResourceId>)[i % 10];
            case 47:
                return ([all.Bottom42Large, all.Bottom43Large, all.Bottom44Large, all.Bottom45Large, all.Bottom46Large,
                        all.Bottom47Large, all.Bottom48Large, all.Bottom49Large, all.Bottom50Large, all.Bottom51Large] as Array<ResourceId>)[i % 10];
            case 48:
                return ([all.Bottom52Large, all.Bottom53Large, all.Bottom54Large, all.Bottom55Large, all.Bottom56Large,
                        all.Bottom57Large, all.Bottom58Large, all.Bottom59Large, all.Left00Large, all.Left01Large] as Array<ResourceId>)[i % 10];
            case 49:
                return ([all.Left02Large, all.Left03Large, all.Left04Large, all.Left05Large, all.Left10Large,
                        all.Left11Large, all.Left12Large, all.Left13Large, all.Left14Large, all.Left15Large] as Array<ResourceId>)[i % 10];
            case 50:
                return ([all.Left20Large, all.Left21Large, all.Left22Large, all.Left23Large, all.Left24Large,
                        all.Left25Large, all.Right00Large, all.Right01Large, all.Right02Large, all.Right03Large] as Array<ResourceId>)[i % 10];
            case 51:
                return ([all.Right04Large, all.Right05Large, all.Right06Large, all.Right07Large, all.Right08Large,
                        all.Right09Large, all.Right10Large, all.Right11Large, all.Right12Large, all.Right13Large] as Array<ResourceId>)[i % 10];
            case 52:
                return ([all.Right14Large, all.Right15Large, all.Right16Large, all.Right17Large, all.Right18Large,
                        all.Right19Large, all.Right20Large, all.Right21Large, all.Right22Large, all.Right23Large] as Array<ResourceId>)[i % 10];
            case 53:
                return ([all.Right24Large, all.Right25Large, all.Right26Large, all.Right27Large, all.Right28Large,
                        all.Right29Large, all.Right30Large, all.Right31Large, all.Right32Large, all.Right33Large] as Array<ResourceId>)[i % 10];
            case 54:
                return ([all.Right34Large, all.Right35Large, all.Right36Large, all.Right37Large, all.Right38Large,
                        all.Right39Large, all.Right40Large, all.Right41Large, all.Right42Large, all.Right43Large] as Array<ResourceId>)[i % 10];
            case 55:
                return ([all.Right44Large, all.Right45Large, all.Right46Large, all.Right47Large, all.Right48Large,
                        all.Right49Large, all.Right50Large, all.Right51Large, all.Right52Large, all.Right53Large] as Array<ResourceId>)[i % 10];
            case 56:
                return ([all.Right54Large, all.Right55Large, all.Right56Large, all.Right57Large, all.Right58Large,
                        all.Right59Large, all.Right60Large, all.Right61Large, all.Right62Large, all.Right63Large] as Array<ResourceId>)[i % 10];
            case 57:
                return ([all.Right64Large, all.Right65Large, all.Right66Large, all.Right67Large, all.Right68Large,
                        all.Right69Large, all.Right70Large, all.Right71Large, all.Right72Large, all.Right73Large] as Array<ResourceId>)[i % 10];
            case 58:
                return ([all.Right74Large, all.Right75Large, all.Right76Large, all.Right77Large, all.Right78Large,
                        all.Right79Large, all.Right80Large, all.Right81Large, all.Right82Large, all.Right83Large] as Array<ResourceId>)[i % 10];
            case 59:
                return ([all.Right84Large, all.Right85Large, all.Right86Large, all.Right87Large, all.Right88Large,
                        all.Right89Large, all.Right90Large, all.Right91Large, all.Right92Large, all.Right93Large] as Array<ResourceId>)[i % 10];
            default:
                return ([all.Right94Large, all.Right95Large, all.Right96Large, all.Right97Large, all.Right98Large,
                        all.Right99Large] as Array<ResourceId>)[i % 10];
        }
    }

    // 輪郭線の左上。xとyを3桁ずつ並べる
    const ECHO_AT = "063035063038063035063035063035063035063035063035063035063035065035065038065035065035065035065035065035065035065035065035063035063038063035063035063229063229063229063229063229063229063229063229063229063229064229064229064229064229064229064229064229064229064229064229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063129063129063129063129063129063129063129064129063129063129063129063129063129063129063129063129063129063129270129256129270129270129270129270129270129267129270129270129256129256129256129256129256129256129256129256129256129256129271129256129271129271129271129271129271129267129271129271129270129256129270129270129270129270129270129267129270129270129271129256129271129271129271129271129271129267129271129271129270129256129270129270129270129270129270129267129270129270129270129256129270129270129270129270129270129267129270129270129262129256129262129262129262129262129262129262129262129262129270129256129270129270129270129270129270129267129270129270129270129256129270129270129270129270129270129267129270129270129051018051022051018051018051018051018051018051018051018051018053018053022053018053018053018053018053018053018053018053018051018051022051018051018051235051235051235051235051235051235051235051235051235051235052235052235052235052235052235052235052235052235052235052235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051117051117051117051117051117051117051117052117051117051117051117051117051117051117051117051117051117051117282117265117282117282117282117282117282117280117282117282117265117265117265117265117265117265117265117265117265117265117283117265117283117283117284117284117284117280117283117283117282117265117282117282117282117282117282117280117282117282117283117265117283117283117284117284117284117280117283117283117282117265117282117282117282117282117282117280117282117282117282117265117282117282117282117282117282117280117282117282117273117265117273117273117273117273117273117273117273117273117282117265117282117282117282117282117282117280117282117282117282117265117282117282117282117282117282117280117282117282117041000041000041000041000041000041000041000041000041000041000043000043000043000043000043000043000043000043000043000043000041000041000041000041000041240041240041240041240041240041240041240041240041240041240042240042240042240042240042240042240042240042240042240042240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041107041107041107041107041107041107041107042107041107041107041107041107041107041107041107041107041107041107292107272107292107292107292107292107292107288107292107292107272107272107272107272107272107272107272107272107272107272107293107272107293107293107293107293107293107288107293107293107292107272107292107292107292107292107292107288107292107292107294107272107294107294107294107294107294107288107294107294107292107272107292107292107292107292107292107288107292107292107292107272107292107292107292107292107292107288107292107292107281107272107281107281107282107282107282107281107281107281107292107272107292107292107292107292107292107288107292107292107292107272107292107292107292107292107292107288107292107292107";

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;
}
