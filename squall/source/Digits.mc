// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 選べる最後の数字の形。DigitSettings.Shape の番号
    const LAST_SHAPE = 6;

    // 数字の傾きを選べるか
    const HAS_SLANTS = true;

    // 選ぶ前の傾き
    const SLANT = DigitSettings.UPRIGHT;

    // 分にも色を付けるか
    const MINUTE_COLORED = true;

    // 1つの画像に並ぶ、板の数
    const PLATES = 5;

    // 1つの画像に並ぶ、常時表示の輪郭の数
    const LINES = 5;

    // ((((形 * 傾きの数 + 傾き) * 3 + 大きさ) * 3 + 太さ) * 4 + 板なら 数字 / 5、輪郭なら 2 + 数字 / 5。ナガレは傾き0だけ
    function digit(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.PlateStandardSlantedLightSmall0, Rez.Drawables.PlateStandardSlantedLightSmall5, Rez.Drawables.LineStandardSlantedLightSmall0, Rez.Drawables.LineStandardSlantedLightSmall5, Rez.Drawables.PlateStandardSlantedRegularSmall0,
                        Rez.Drawables.PlateStandardSlantedRegularSmall5, Rez.Drawables.LineStandardSlantedRegularSmall0, Rez.Drawables.LineStandardSlantedRegularSmall5, Rez.Drawables.PlateStandardSlantedBoldSmall0, Rez.Drawables.PlateStandardSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.LineStandardSlantedBoldSmall0, Rez.Drawables.LineStandardSlantedBoldSmall5, Rez.Drawables.PlateStandardSlantedLightMedium0, Rez.Drawables.PlateStandardSlantedLightMedium5, Rez.Drawables.LineStandardSlantedLightMedium0,
                        Rez.Drawables.LineStandardSlantedLightMedium5, Rez.Drawables.PlateStandardSlantedRegularMedium0, Rez.Drawables.PlateStandardSlantedRegularMedium5, Rez.Drawables.LineStandardSlantedRegularMedium0, Rez.Drawables.LineStandardSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.PlateStandardSlantedBoldMedium0, Rez.Drawables.PlateStandardSlantedBoldMedium5, Rez.Drawables.LineStandardSlantedBoldMedium0, Rez.Drawables.LineStandardSlantedBoldMedium5, Rez.Drawables.PlateStandardSlantedLightLarge0,
                        Rez.Drawables.PlateStandardSlantedLightLarge5, Rez.Drawables.LineStandardSlantedLightLarge0, Rez.Drawables.LineStandardSlantedLightLarge5, Rez.Drawables.PlateStandardSlantedRegularLarge0, Rez.Drawables.PlateStandardSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.LineStandardSlantedRegularLarge0, Rez.Drawables.LineStandardSlantedRegularLarge5, Rez.Drawables.PlateStandardSlantedBoldLarge0, Rez.Drawables.PlateStandardSlantedBoldLarge5, Rez.Drawables.LineStandardSlantedBoldLarge0,
                        Rez.Drawables.LineStandardSlantedBoldLarge5, Rez.Drawables.PlateStandardUprightLightSmall0, Rez.Drawables.PlateStandardUprightLightSmall5, Rez.Drawables.LineStandardUprightLightSmall0, Rez.Drawables.LineStandardUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.PlateStandardUprightRegularSmall0, Rez.Drawables.PlateStandardUprightRegularSmall5, Rez.Drawables.LineStandardUprightRegularSmall0, Rez.Drawables.LineStandardUprightRegularSmall5, Rez.Drawables.PlateStandardUprightBoldSmall0,
                        Rez.Drawables.PlateStandardUprightBoldSmall5, Rez.Drawables.LineStandardUprightBoldSmall0, Rez.Drawables.LineStandardUprightBoldSmall5, Rez.Drawables.PlateStandardUprightLightMedium0, Rez.Drawables.PlateStandardUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.LineStandardUprightLightMedium0, Rez.Drawables.LineStandardUprightLightMedium5, Rez.Drawables.PlateStandardUprightRegularMedium0, Rez.Drawables.PlateStandardUprightRegularMedium5, Rez.Drawables.LineStandardUprightRegularMedium0,
                        Rez.Drawables.LineStandardUprightRegularMedium5, Rez.Drawables.PlateStandardUprightBoldMedium0, Rez.Drawables.PlateStandardUprightBoldMedium5, Rez.Drawables.LineStandardUprightBoldMedium0, Rez.Drawables.LineStandardUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.PlateStandardUprightLightLarge0, Rez.Drawables.PlateStandardUprightLightLarge5, Rez.Drawables.LineStandardUprightLightLarge0, Rez.Drawables.LineStandardUprightLightLarge5, Rez.Drawables.PlateStandardUprightRegularLarge0,
                        Rez.Drawables.PlateStandardUprightRegularLarge5, Rez.Drawables.LineStandardUprightRegularLarge0, Rez.Drawables.LineStandardUprightRegularLarge5, Rez.Drawables.PlateStandardUprightBoldLarge0, Rez.Drawables.PlateStandardUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.LineStandardUprightBoldLarge0, Rez.Drawables.LineStandardUprightBoldLarge5, Rez.Drawables.PlateChamferSlantedLightSmall0, Rez.Drawables.PlateChamferSlantedLightSmall5, Rez.Drawables.LineChamferSlantedLightSmall0,
                        Rez.Drawables.LineChamferSlantedLightSmall5, Rez.Drawables.PlateChamferSlantedRegularSmall0, Rez.Drawables.PlateChamferSlantedRegularSmall5, Rez.Drawables.LineChamferSlantedRegularSmall0, Rez.Drawables.LineChamferSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.PlateChamferSlantedBoldSmall0, Rez.Drawables.PlateChamferSlantedBoldSmall5, Rez.Drawables.LineChamferSlantedBoldSmall0, Rez.Drawables.LineChamferSlantedBoldSmall5, Rez.Drawables.PlateChamferSlantedLightMedium0,
                        Rez.Drawables.PlateChamferSlantedLightMedium5, Rez.Drawables.LineChamferSlantedLightMedium0, Rez.Drawables.LineChamferSlantedLightMedium5, Rez.Drawables.PlateChamferSlantedRegularMedium0, Rez.Drawables.PlateChamferSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.LineChamferSlantedRegularMedium0, Rez.Drawables.LineChamferSlantedRegularMedium5, Rez.Drawables.PlateChamferSlantedBoldMedium0, Rez.Drawables.PlateChamferSlantedBoldMedium5, Rez.Drawables.LineChamferSlantedBoldMedium0,
                        Rez.Drawables.LineChamferSlantedBoldMedium5, Rez.Drawables.PlateChamferSlantedLightLarge0, Rez.Drawables.PlateChamferSlantedLightLarge5, Rez.Drawables.LineChamferSlantedLightLarge0, Rez.Drawables.LineChamferSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.PlateChamferSlantedRegularLarge0, Rez.Drawables.PlateChamferSlantedRegularLarge5, Rez.Drawables.LineChamferSlantedRegularLarge0, Rez.Drawables.LineChamferSlantedRegularLarge5, Rez.Drawables.PlateChamferSlantedBoldLarge0,
                        Rez.Drawables.PlateChamferSlantedBoldLarge5, Rez.Drawables.LineChamferSlantedBoldLarge0, Rez.Drawables.LineChamferSlantedBoldLarge5, Rez.Drawables.PlateChamferUprightLightSmall0, Rez.Drawables.PlateChamferUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.LineChamferUprightLightSmall0, Rez.Drawables.LineChamferUprightLightSmall5, Rez.Drawables.PlateChamferUprightRegularSmall0, Rez.Drawables.PlateChamferUprightRegularSmall5, Rez.Drawables.LineChamferUprightRegularSmall0,
                        Rez.Drawables.LineChamferUprightRegularSmall5, Rez.Drawables.PlateChamferUprightBoldSmall0, Rez.Drawables.PlateChamferUprightBoldSmall5, Rez.Drawables.LineChamferUprightBoldSmall0, Rez.Drawables.LineChamferUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.PlateChamferUprightLightMedium0, Rez.Drawables.PlateChamferUprightLightMedium5, Rez.Drawables.LineChamferUprightLightMedium0, Rez.Drawables.LineChamferUprightLightMedium5, Rez.Drawables.PlateChamferUprightRegularMedium0,
                        Rez.Drawables.PlateChamferUprightRegularMedium5, Rez.Drawables.LineChamferUprightRegularMedium0, Rez.Drawables.LineChamferUprightRegularMedium5, Rez.Drawables.PlateChamferUprightBoldMedium0, Rez.Drawables.PlateChamferUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.LineChamferUprightBoldMedium0, Rez.Drawables.LineChamferUprightBoldMedium5, Rez.Drawables.PlateChamferUprightLightLarge0, Rez.Drawables.PlateChamferUprightLightLarge5, Rez.Drawables.LineChamferUprightLightLarge0,
                        Rez.Drawables.LineChamferUprightLightLarge5, Rez.Drawables.PlateChamferUprightRegularLarge0, Rez.Drawables.PlateChamferUprightRegularLarge5, Rez.Drawables.LineChamferUprightRegularLarge0, Rez.Drawables.LineChamferUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.PlateChamferUprightBoldLarge0, Rez.Drawables.PlateChamferUprightBoldLarge5, Rez.Drawables.LineChamferUprightBoldLarge0, Rez.Drawables.LineChamferUprightBoldLarge5, Rez.Drawables.PlatePixelSlantedLightSmall0,
                        Rez.Drawables.PlatePixelSlantedLightSmall5, Rez.Drawables.LinePixelSlantedLightSmall0, Rez.Drawables.LinePixelSlantedLightSmall5, Rez.Drawables.PlatePixelSlantedRegularSmall0, Rez.Drawables.PlatePixelSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.LinePixelSlantedRegularSmall0, Rez.Drawables.LinePixelSlantedRegularSmall5, Rez.Drawables.PlatePixelSlantedBoldSmall0, Rez.Drawables.PlatePixelSlantedBoldSmall5, Rez.Drawables.LinePixelSlantedBoldSmall0,
                        Rez.Drawables.LinePixelSlantedBoldSmall5, Rez.Drawables.PlatePixelSlantedLightMedium0, Rez.Drawables.PlatePixelSlantedLightMedium5, Rez.Drawables.LinePixelSlantedLightMedium0, Rez.Drawables.LinePixelSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.PlatePixelSlantedRegularMedium0, Rez.Drawables.PlatePixelSlantedRegularMedium5, Rez.Drawables.LinePixelSlantedRegularMedium0, Rez.Drawables.LinePixelSlantedRegularMedium5, Rez.Drawables.PlatePixelSlantedBoldMedium0,
                        Rez.Drawables.PlatePixelSlantedBoldMedium5, Rez.Drawables.LinePixelSlantedBoldMedium0, Rez.Drawables.LinePixelSlantedBoldMedium5, Rez.Drawables.PlatePixelSlantedLightLarge0, Rez.Drawables.PlatePixelSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.LinePixelSlantedLightLarge0, Rez.Drawables.LinePixelSlantedLightLarge5, Rez.Drawables.PlatePixelSlantedRegularLarge0, Rez.Drawables.PlatePixelSlantedRegularLarge5, Rez.Drawables.LinePixelSlantedRegularLarge0,
                        Rez.Drawables.LinePixelSlantedRegularLarge5, Rez.Drawables.PlatePixelSlantedBoldLarge0, Rez.Drawables.PlatePixelSlantedBoldLarge5, Rez.Drawables.LinePixelSlantedBoldLarge0, Rez.Drawables.LinePixelSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.PlatePixelUprightLightSmall0, Rez.Drawables.PlatePixelUprightLightSmall5, Rez.Drawables.LinePixelUprightLightSmall0, Rez.Drawables.LinePixelUprightLightSmall5, Rez.Drawables.PlatePixelUprightRegularSmall0,
                        Rez.Drawables.PlatePixelUprightRegularSmall5, Rez.Drawables.LinePixelUprightRegularSmall0, Rez.Drawables.LinePixelUprightRegularSmall5, Rez.Drawables.PlatePixelUprightBoldSmall0, Rez.Drawables.PlatePixelUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.LinePixelUprightBoldSmall0, Rez.Drawables.LinePixelUprightBoldSmall5, Rez.Drawables.PlatePixelUprightLightMedium0, Rez.Drawables.PlatePixelUprightLightMedium5, Rez.Drawables.LinePixelUprightLightMedium0,
                        Rez.Drawables.LinePixelUprightLightMedium5, Rez.Drawables.PlatePixelUprightRegularMedium0, Rez.Drawables.PlatePixelUprightRegularMedium5, Rez.Drawables.LinePixelUprightRegularMedium0, Rez.Drawables.LinePixelUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.PlatePixelUprightBoldMedium0, Rez.Drawables.PlatePixelUprightBoldMedium5, Rez.Drawables.LinePixelUprightBoldMedium0, Rez.Drawables.LinePixelUprightBoldMedium5, Rez.Drawables.PlatePixelUprightLightLarge0,
                        Rez.Drawables.PlatePixelUprightLightLarge5, Rez.Drawables.LinePixelUprightLightLarge0, Rez.Drawables.LinePixelUprightLightLarge5, Rez.Drawables.PlatePixelUprightRegularLarge0, Rez.Drawables.PlatePixelUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.LinePixelUprightRegularLarge0, Rez.Drawables.LinePixelUprightRegularLarge5, Rez.Drawables.PlatePixelUprightBoldLarge0, Rez.Drawables.PlatePixelUprightBoldLarge5, Rez.Drawables.LinePixelUprightBoldLarge0,
                        Rez.Drawables.LinePixelUprightBoldLarge5, Rez.Drawables.PlateInlineSlantedLightSmall0, Rez.Drawables.PlateInlineSlantedLightSmall5, Rez.Drawables.LineInlineSlantedLightSmall0, Rez.Drawables.LineInlineSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.PlateInlineSlantedRegularSmall0, Rez.Drawables.PlateInlineSlantedRegularSmall5, Rez.Drawables.LineInlineSlantedRegularSmall0, Rez.Drawables.LineInlineSlantedRegularSmall5, Rez.Drawables.PlateInlineSlantedBoldSmall0,
                        Rez.Drawables.PlateInlineSlantedBoldSmall5, Rez.Drawables.LineInlineSlantedBoldSmall0, Rez.Drawables.LineInlineSlantedBoldSmall5, Rez.Drawables.PlateInlineSlantedLightMedium0, Rez.Drawables.PlateInlineSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.LineInlineSlantedLightMedium0, Rez.Drawables.LineInlineSlantedLightMedium5, Rez.Drawables.PlateInlineSlantedRegularMedium0, Rez.Drawables.PlateInlineSlantedRegularMedium5, Rez.Drawables.LineInlineSlantedRegularMedium0,
                        Rez.Drawables.LineInlineSlantedRegularMedium5, Rez.Drawables.PlateInlineSlantedBoldMedium0, Rez.Drawables.PlateInlineSlantedBoldMedium5, Rez.Drawables.LineInlineSlantedBoldMedium0, Rez.Drawables.LineInlineSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.PlateInlineSlantedLightLarge0, Rez.Drawables.PlateInlineSlantedLightLarge5, Rez.Drawables.LineInlineSlantedLightLarge0, Rez.Drawables.LineInlineSlantedLightLarge5, Rez.Drawables.PlateInlineSlantedRegularLarge0,
                        Rez.Drawables.PlateInlineSlantedRegularLarge5, Rez.Drawables.LineInlineSlantedRegularLarge0, Rez.Drawables.LineInlineSlantedRegularLarge5, Rez.Drawables.PlateInlineSlantedBoldLarge0, Rez.Drawables.PlateInlineSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.LineInlineSlantedBoldLarge0, Rez.Drawables.LineInlineSlantedBoldLarge5, Rez.Drawables.PlateInlineUprightLightSmall0, Rez.Drawables.PlateInlineUprightLightSmall5, Rez.Drawables.LineInlineUprightLightSmall0,
                        Rez.Drawables.LineInlineUprightLightSmall5, Rez.Drawables.PlateInlineUprightRegularSmall0, Rez.Drawables.PlateInlineUprightRegularSmall5, Rez.Drawables.LineInlineUprightRegularSmall0, Rez.Drawables.LineInlineUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.PlateInlineUprightBoldSmall0, Rez.Drawables.PlateInlineUprightBoldSmall5, Rez.Drawables.LineInlineUprightBoldSmall0, Rez.Drawables.LineInlineUprightBoldSmall5, Rez.Drawables.PlateInlineUprightLightMedium0,
                        Rez.Drawables.PlateInlineUprightLightMedium5, Rez.Drawables.LineInlineUprightLightMedium0, Rez.Drawables.LineInlineUprightLightMedium5, Rez.Drawables.PlateInlineUprightRegularMedium0, Rez.Drawables.PlateInlineUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.LineInlineUprightRegularMedium0, Rez.Drawables.LineInlineUprightRegularMedium5, Rez.Drawables.PlateInlineUprightBoldMedium0, Rez.Drawables.PlateInlineUprightBoldMedium5, Rez.Drawables.LineInlineUprightBoldMedium0,
                        Rez.Drawables.LineInlineUprightBoldMedium5, Rez.Drawables.PlateInlineUprightLightLarge0, Rez.Drawables.PlateInlineUprightLightLarge5, Rez.Drawables.LineInlineUprightLightLarge0, Rez.Drawables.LineInlineUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.PlateInlineUprightRegularLarge0, Rez.Drawables.PlateInlineUprightRegularLarge5, Rez.Drawables.LineInlineUprightRegularLarge0, Rez.Drawables.LineInlineUprightRegularLarge5, Rez.Drawables.PlateInlineUprightBoldLarge0,
                        Rez.Drawables.PlateInlineUprightBoldLarge5, Rez.Drawables.LineInlineUprightBoldLarge0, Rez.Drawables.LineInlineUprightBoldLarge5, Rez.Drawables.PlateShadowSlantedLightSmall0, Rez.Drawables.PlateShadowSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.LineShadowSlantedLightSmall0, Rez.Drawables.LineShadowSlantedLightSmall5, Rez.Drawables.PlateShadowSlantedRegularSmall0, Rez.Drawables.PlateShadowSlantedRegularSmall5, Rez.Drawables.LineShadowSlantedRegularSmall0,
                        Rez.Drawables.LineShadowSlantedRegularSmall5, Rez.Drawables.PlateShadowSlantedBoldSmall0, Rez.Drawables.PlateShadowSlantedBoldSmall5, Rez.Drawables.LineShadowSlantedBoldSmall0, Rez.Drawables.LineShadowSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.PlateShadowSlantedLightMedium0, Rez.Drawables.PlateShadowSlantedLightMedium5, Rez.Drawables.LineShadowSlantedLightMedium0, Rez.Drawables.LineShadowSlantedLightMedium5, Rez.Drawables.PlateShadowSlantedRegularMedium0,
                        Rez.Drawables.PlateShadowSlantedRegularMedium5, Rez.Drawables.LineShadowSlantedRegularMedium0, Rez.Drawables.LineShadowSlantedRegularMedium5, Rez.Drawables.PlateShadowSlantedBoldMedium0, Rez.Drawables.PlateShadowSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.LineShadowSlantedBoldMedium0, Rez.Drawables.LineShadowSlantedBoldMedium5, Rez.Drawables.PlateShadowSlantedLightLarge0, Rez.Drawables.PlateShadowSlantedLightLarge5, Rez.Drawables.LineShadowSlantedLightLarge0,
                        Rez.Drawables.LineShadowSlantedLightLarge5, Rez.Drawables.PlateShadowSlantedRegularLarge0, Rez.Drawables.PlateShadowSlantedRegularLarge5, Rez.Drawables.LineShadowSlantedRegularLarge0, Rez.Drawables.LineShadowSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.PlateShadowSlantedBoldLarge0, Rez.Drawables.PlateShadowSlantedBoldLarge5, Rez.Drawables.LineShadowSlantedBoldLarge0, Rez.Drawables.LineShadowSlantedBoldLarge5, Rez.Drawables.PlateShadowUprightLightSmall0,
                        Rez.Drawables.PlateShadowUprightLightSmall5, Rez.Drawables.LineShadowUprightLightSmall0, Rez.Drawables.LineShadowUprightLightSmall5, Rez.Drawables.PlateShadowUprightRegularSmall0, Rez.Drawables.PlateShadowUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.LineShadowUprightRegularSmall0, Rez.Drawables.LineShadowUprightRegularSmall5, Rez.Drawables.PlateShadowUprightBoldSmall0, Rez.Drawables.PlateShadowUprightBoldSmall5, Rez.Drawables.LineShadowUprightBoldSmall0,
                        Rez.Drawables.LineShadowUprightBoldSmall5, Rez.Drawables.PlateShadowUprightLightMedium0, Rez.Drawables.PlateShadowUprightLightMedium5, Rez.Drawables.LineShadowUprightLightMedium0, Rez.Drawables.LineShadowUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.PlateShadowUprightRegularMedium0, Rez.Drawables.PlateShadowUprightRegularMedium5, Rez.Drawables.LineShadowUprightRegularMedium0, Rez.Drawables.LineShadowUprightRegularMedium5, Rez.Drawables.PlateShadowUprightBoldMedium0,
                        Rez.Drawables.PlateShadowUprightBoldMedium5, Rez.Drawables.LineShadowUprightBoldMedium0, Rez.Drawables.LineShadowUprightBoldMedium5, Rez.Drawables.PlateShadowUprightLightLarge0, Rez.Drawables.PlateShadowUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.LineShadowUprightLightLarge0, Rez.Drawables.LineShadowUprightLightLarge5, Rez.Drawables.PlateShadowUprightRegularLarge0, Rez.Drawables.PlateShadowUprightRegularLarge5, Rez.Drawables.LineShadowUprightRegularLarge0,
                        Rez.Drawables.LineShadowUprightRegularLarge5, Rez.Drawables.PlateShadowUprightBoldLarge0, Rez.Drawables.PlateShadowUprightBoldLarge5, Rez.Drawables.LineShadowUprightBoldLarge0, Rez.Drawables.LineShadowUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.PlateHalftoneSlantedLightSmall0, Rez.Drawables.PlateHalftoneSlantedLightSmall5, Rez.Drawables.LineHalftoneSlantedLightSmall0, Rez.Drawables.LineHalftoneSlantedLightSmall5, Rez.Drawables.PlateHalftoneSlantedRegularSmall0,
                        Rez.Drawables.PlateHalftoneSlantedRegularSmall5, Rez.Drawables.LineHalftoneSlantedRegularSmall0, Rez.Drawables.LineHalftoneSlantedRegularSmall5, Rez.Drawables.PlateHalftoneSlantedBoldSmall0, Rez.Drawables.PlateHalftoneSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 37:
                return ([Rez.Drawables.LineHalftoneSlantedBoldSmall0, Rez.Drawables.LineHalftoneSlantedBoldSmall5, Rez.Drawables.PlateHalftoneSlantedLightMedium0, Rez.Drawables.PlateHalftoneSlantedLightMedium5, Rez.Drawables.LineHalftoneSlantedLightMedium0,
                        Rez.Drawables.LineHalftoneSlantedLightMedium5, Rez.Drawables.PlateHalftoneSlantedRegularMedium0, Rez.Drawables.PlateHalftoneSlantedRegularMedium5, Rez.Drawables.LineHalftoneSlantedRegularMedium0, Rez.Drawables.LineHalftoneSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 38:
                return ([Rez.Drawables.PlateHalftoneSlantedBoldMedium0, Rez.Drawables.PlateHalftoneSlantedBoldMedium5, Rez.Drawables.LineHalftoneSlantedBoldMedium0, Rez.Drawables.LineHalftoneSlantedBoldMedium5, Rez.Drawables.PlateHalftoneSlantedLightLarge0,
                        Rez.Drawables.PlateHalftoneSlantedLightLarge5, Rez.Drawables.LineHalftoneSlantedLightLarge0, Rez.Drawables.LineHalftoneSlantedLightLarge5, Rez.Drawables.PlateHalftoneSlantedRegularLarge0, Rez.Drawables.PlateHalftoneSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 39:
                return ([Rez.Drawables.LineHalftoneSlantedRegularLarge0, Rez.Drawables.LineHalftoneSlantedRegularLarge5, Rez.Drawables.PlateHalftoneSlantedBoldLarge0, Rez.Drawables.PlateHalftoneSlantedBoldLarge5, Rez.Drawables.LineHalftoneSlantedBoldLarge0,
                        Rez.Drawables.LineHalftoneSlantedBoldLarge5, Rez.Drawables.PlateHalftoneUprightLightSmall0, Rez.Drawables.PlateHalftoneUprightLightSmall5, Rez.Drawables.LineHalftoneUprightLightSmall0, Rez.Drawables.LineHalftoneUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 40:
                return ([Rez.Drawables.PlateHalftoneUprightRegularSmall0, Rez.Drawables.PlateHalftoneUprightRegularSmall5, Rez.Drawables.LineHalftoneUprightRegularSmall0, Rez.Drawables.LineHalftoneUprightRegularSmall5, Rez.Drawables.PlateHalftoneUprightBoldSmall0,
                        Rez.Drawables.PlateHalftoneUprightBoldSmall5, Rez.Drawables.LineHalftoneUprightBoldSmall0, Rez.Drawables.LineHalftoneUprightBoldSmall5, Rez.Drawables.PlateHalftoneUprightLightMedium0, Rez.Drawables.PlateHalftoneUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 41:
                return ([Rez.Drawables.LineHalftoneUprightLightMedium0, Rez.Drawables.LineHalftoneUprightLightMedium5, Rez.Drawables.PlateHalftoneUprightRegularMedium0, Rez.Drawables.PlateHalftoneUprightRegularMedium5, Rez.Drawables.LineHalftoneUprightRegularMedium0,
                        Rez.Drawables.LineHalftoneUprightRegularMedium5, Rez.Drawables.PlateHalftoneUprightBoldMedium0, Rez.Drawables.PlateHalftoneUprightBoldMedium5, Rez.Drawables.LineHalftoneUprightBoldMedium0, Rez.Drawables.LineHalftoneUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([Rez.Drawables.PlateHalftoneUprightLightLarge0, Rez.Drawables.PlateHalftoneUprightLightLarge5, Rez.Drawables.LineHalftoneUprightLightLarge0, Rez.Drawables.LineHalftoneUprightLightLarge5, Rez.Drawables.PlateHalftoneUprightRegularLarge0,
                        Rez.Drawables.PlateHalftoneUprightRegularLarge5, Rez.Drawables.LineHalftoneUprightRegularLarge0, Rez.Drawables.LineHalftoneUprightRegularLarge5, Rez.Drawables.PlateHalftoneUprightBoldLarge0, Rez.Drawables.PlateHalftoneUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 43:
                return ([Rez.Drawables.LineHalftoneUprightBoldLarge0, Rez.Drawables.LineHalftoneUprightBoldLarge5, Rez.Drawables.PlateNagareSlantedLightSmall0, Rez.Drawables.PlateNagareSlantedLightSmall5, Rez.Drawables.LineNagareSlantedLightSmall0,
                        Rez.Drawables.LineNagareSlantedLightSmall5, Rez.Drawables.PlateNagareSlantedRegularSmall0, Rez.Drawables.PlateNagareSlantedRegularSmall5, Rez.Drawables.LineNagareSlantedRegularSmall0, Rez.Drawables.LineNagareSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 44:
                return ([Rez.Drawables.PlateNagareSlantedBoldSmall0, Rez.Drawables.PlateNagareSlantedBoldSmall5, Rez.Drawables.LineNagareSlantedBoldSmall0, Rez.Drawables.LineNagareSlantedBoldSmall5, Rez.Drawables.PlateNagareSlantedLightMedium0,
                        Rez.Drawables.PlateNagareSlantedLightMedium5, Rez.Drawables.LineNagareSlantedLightMedium0, Rez.Drawables.LineNagareSlantedLightMedium5, Rez.Drawables.PlateNagareSlantedRegularMedium0, Rez.Drawables.PlateNagareSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 45:
                return ([Rez.Drawables.LineNagareSlantedRegularMedium0, Rez.Drawables.LineNagareSlantedRegularMedium5, Rez.Drawables.PlateNagareSlantedBoldMedium0, Rez.Drawables.PlateNagareSlantedBoldMedium5, Rez.Drawables.LineNagareSlantedBoldMedium0,
                        Rez.Drawables.LineNagareSlantedBoldMedium5, Rez.Drawables.PlateNagareSlantedLightLarge0, Rez.Drawables.PlateNagareSlantedLightLarge5, Rez.Drawables.LineNagareSlantedLightLarge0, Rez.Drawables.LineNagareSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.PlateNagareSlantedRegularLarge0, Rez.Drawables.PlateNagareSlantedRegularLarge5, Rez.Drawables.LineNagareSlantedRegularLarge0, Rez.Drawables.LineNagareSlantedRegularLarge5, Rez.Drawables.PlateNagareSlantedBoldLarge0,
                        Rez.Drawables.PlateNagareSlantedBoldLarge5, Rez.Drawables.LineNagareSlantedBoldLarge0, Rez.Drawables.LineNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
        }
    }

    // 1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function cells(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [80, 115, 118, 99, 192, 83, 118, 191, 192, 175] as Array<Number>;
            case 1: return [94, 135, 104, 83, 191, 64, 104, 192, 191, 173] as Array<Number>;
            case 2: return [108, 156, 90, 65, 192, 43, 90, 193, 192, 171] as Array<Number>;
            case 3: return [80, 98, 118, 99, 192, 99, 118, 191, 192, 191] as Array<Number>;
            case 4: return [94, 116, 104, 83, 191, 83, 104, 192, 191, 192] as Array<Number>;
            case 5: return [108, 134, 90, 65, 192, 65, 90, 193, 192, 193] as Array<Number>;
            case 6: return [114, 112, 119, 85, 170, 82, 106, 182, 157, 178] as Array<Number>;
            case 7: return [130, 129, 107, 70, 166, 65, 94, 181, 152, 176] as Array<Number>;
            default: return [148, 146, 95, 54, 162, 48, 79, 181, 146, 176] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [118, 83, 154, 223] as Array<Number>;
            case 1: return [104, 64, 181, 263] as Array<Number>;
            case 2: return [90, 43, 210, 306] as Array<Number>;
            case 3: return [118, 99, 154, 190] as Array<Number>;
            case 4: return [104, 83, 181, 225] as Array<Number>;
            case 5: return [90, 65, 210, 262] as Array<Number>;
            case 6: return [106, 82, 178, 212] as Array<Number>;
            case 7: return [94, 65, 202, 245] as Array<Number>;
            default: return [79, 48, 231, 279] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[123, 105, 72, 184], [195, 89, 72, 184]] as Array<Array<Number>>;
            case 1: return [[110, 90, 85, 217], [195, 71, 84, 217]] as Array<Array<Number>>;
            case 2: return [[96, 72, 99, 254], [195, 50, 99, 254]] as Array<Array<Number>>;
            case 3: return [[123, 104, 72, 169], [195, 104, 72, 169]] as Array<Array<Number>>;
            case 4: return [[110, 89, 85, 199], [195, 89, 84, 199]] as Array<Array<Number>>;
            case 5: return [[96, 71, 99, 234], [195, 71, 99, 234]] as Array<Array<Number>>;
            case 6: return [[170, 87, 105, 25], [154, 112, 110, 25], [141, 137, 108, 25], [131, 162, 128, 25], [132, 187, 130, 25], [140, 212, 109, 25], [127, 237, 108, 25], [118, 262, 104, 26]] as Array<Array<Number>>;
            case 7: return [[166, 71, 120, 29], [148, 100, 125, 29], [133, 129, 123, 29], [120, 158, 149, 29], [122, 187, 150, 29], [132, 216, 125, 29], [117, 245, 124, 29], [107, 274, 117, 30]] as Array<Array<Number>>;
            default: return [[162, 54, 137, 33], [143, 87, 142, 33], [124, 120, 141, 34], [110, 154, 169, 33], [112, 187, 171, 33], [122, 220, 144, 34], [106, 254, 142, 33], [94, 287, 136, 34]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-148, 159, 302, 63, 302, 337, -148, 337] as Array<Number>;
            case 1: return [-134, 179, 316, 84, 316, 356, -134, 356] as Array<Number>;
            case 2: return [-120, 201, 330, 105, 330, 377, -120, 377] as Array<Number>;
            case 3: return [-148, 95, 302, 95, 302, 321, -148, 321] as Array<Number>;
            case 4: return [-134, 112, 316, 112, 316, 337, -134, 337] as Array<Number>;
            case 5: return [-120, 131, 330, 131, 330, 355, -120, 355] as Array<Number>;
            case 6: return [-136, 125, 314, 86, 314, 338, -136, 338] as Array<Number>;
            case 7: return [-124, 142, 326, 103, 326, 355, -124, 355] as Array<Number>;
            default: return [-109, 160, 341, 120, 341, 372, -109, 372] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[-148, 67, 302, -28, 302, -143, -148, -143], [-148, 251, 302, 155, 302, 397, -148, 397], [-148, 159, 302, 63, 302, 397, -148, 397]] as Array<Array<Number>>;
            case 1: return [[-134, 70, 316, -25, 316, -124, -134, -124], [-134, 288, 316, 192, 316, 416, -134, 416], [-134, 179, 316, 84, 316, 416, -134, 416]] as Array<Array<Number>>;
            case 2: return [[-120, 73, 330, -23, 330, -103, -120, -103], [-120, 329, 330, 233, 330, 437, -120, 437], [-120, 201, 330, 105, 330, 437, -120, 437]] as Array<Array<Number>>;
            case 3: return [[-148, 95, 302, 95, 302, 381, -148, 381]] as Array<Array<Number>>;
            case 4: return [[-134, 112, 316, 112, 316, 397, -134, 397]] as Array<Array<Number>>;
            case 5: return [[-120, 131, 330, 131, 330, 415, -120, 415]] as Array<Array<Number>>;
            case 6: return [[-136, 30, 314, -9, 314, -142, -136, -142], [-136, 221, 314, 181, 314, 398, -136, 398], [-136, 125, 314, 86, 314, 398, -136, 398], [76, 4, 16, 112, -136, 125, -136, 22], [179, -5, 120, 103, 314, 86, 314, -17], [59, 108, -2, 217, -136, 229, -136, 125], [162, 99, 102, 208, 314, 189, 314, 86]] as Array<Array<Number>>;
            case 7: return [[-124, 32, 326, -7, 326, -125, -124, -125], [-124, 253, 326, 213, 326, 415, -124, 415], [-124, 142, 326, 103, 326, 415, -124, 415], [85, 6, 16, 130, -124, 142, -124, 24], [203, -5, 135, 120, 326, 103, 326, -15], [67, 126, -2, 250, -124, 261, -124, 142], [184, 115, 116, 240, 326, 221, 326, 103]] as Array<Array<Number>>;
            default: return [[-109, 33, 341, -6, 341, -108, -109, -108], [-109, 286, 341, 246, 341, 432, -109, 432], [-109, 160, 341, 120, 341, 432, -109, 432], [98, 7, 20, 148, -109, 160, -109, 25], [232, -5, 154, 137, 341, 120, 341, -14], [77, 143, -1, 284, -109, 294, -109, 160], [212, 131, 134, 272, 341, 254, 341, 120]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [0, 0, 0, 0, 0, 0, 115, 128, 144] as Array<Number>;

    // 分の数字。白い字と、常時表示の輪郭。digit と同じ並び
    function minuteDigit(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.MinutePlateStandardSlantedLightSmall0, Rez.Drawables.MinutePlateStandardSlantedLightSmall5, Rez.Drawables.MinuteLineStandardSlantedLightSmall0, Rez.Drawables.MinuteLineStandardSlantedLightSmall5, Rez.Drawables.MinutePlateStandardSlantedRegularSmall0,
                        Rez.Drawables.MinutePlateStandardSlantedRegularSmall5, Rez.Drawables.MinuteLineStandardSlantedRegularSmall0, Rez.Drawables.MinuteLineStandardSlantedRegularSmall5, Rez.Drawables.MinutePlateStandardSlantedBoldSmall0, Rez.Drawables.MinutePlateStandardSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.MinuteLineStandardSlantedBoldSmall0, Rez.Drawables.MinuteLineStandardSlantedBoldSmall5, Rez.Drawables.MinutePlateStandardSlantedLightMedium0, Rez.Drawables.MinutePlateStandardSlantedLightMedium5, Rez.Drawables.MinuteLineStandardSlantedLightMedium0,
                        Rez.Drawables.MinuteLineStandardSlantedLightMedium5, Rez.Drawables.MinutePlateStandardSlantedRegularMedium0, Rez.Drawables.MinutePlateStandardSlantedRegularMedium5, Rez.Drawables.MinuteLineStandardSlantedRegularMedium0, Rez.Drawables.MinuteLineStandardSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.MinutePlateStandardSlantedBoldMedium0, Rez.Drawables.MinutePlateStandardSlantedBoldMedium5, Rez.Drawables.MinuteLineStandardSlantedBoldMedium0, Rez.Drawables.MinuteLineStandardSlantedBoldMedium5, Rez.Drawables.MinutePlateStandardSlantedLightLarge0,
                        Rez.Drawables.MinutePlateStandardSlantedLightLarge5, Rez.Drawables.MinuteLineStandardSlantedLightLarge0, Rez.Drawables.MinuteLineStandardSlantedLightLarge5, Rez.Drawables.MinutePlateStandardSlantedRegularLarge0, Rez.Drawables.MinutePlateStandardSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.MinuteLineStandardSlantedRegularLarge0, Rez.Drawables.MinuteLineStandardSlantedRegularLarge5, Rez.Drawables.MinutePlateStandardSlantedBoldLarge0, Rez.Drawables.MinutePlateStandardSlantedBoldLarge5, Rez.Drawables.MinuteLineStandardSlantedBoldLarge0,
                        Rez.Drawables.MinuteLineStandardSlantedBoldLarge5, Rez.Drawables.MinutePlateStandardUprightLightSmall0, Rez.Drawables.MinutePlateStandardUprightLightSmall5, Rez.Drawables.MinuteLineStandardUprightLightSmall0, Rez.Drawables.MinuteLineStandardUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.MinutePlateStandardUprightRegularSmall0, Rez.Drawables.MinutePlateStandardUprightRegularSmall5, Rez.Drawables.MinuteLineStandardUprightRegularSmall0, Rez.Drawables.MinuteLineStandardUprightRegularSmall5, Rez.Drawables.MinutePlateStandardUprightBoldSmall0,
                        Rez.Drawables.MinutePlateStandardUprightBoldSmall5, Rez.Drawables.MinuteLineStandardUprightBoldSmall0, Rez.Drawables.MinuteLineStandardUprightBoldSmall5, Rez.Drawables.MinutePlateStandardUprightLightMedium0, Rez.Drawables.MinutePlateStandardUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.MinuteLineStandardUprightLightMedium0, Rez.Drawables.MinuteLineStandardUprightLightMedium5, Rez.Drawables.MinutePlateStandardUprightRegularMedium0, Rez.Drawables.MinutePlateStandardUprightRegularMedium5, Rez.Drawables.MinuteLineStandardUprightRegularMedium0,
                        Rez.Drawables.MinuteLineStandardUprightRegularMedium5, Rez.Drawables.MinutePlateStandardUprightBoldMedium0, Rez.Drawables.MinutePlateStandardUprightBoldMedium5, Rez.Drawables.MinuteLineStandardUprightBoldMedium0, Rez.Drawables.MinuteLineStandardUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.MinutePlateStandardUprightLightLarge0, Rez.Drawables.MinutePlateStandardUprightLightLarge5, Rez.Drawables.MinuteLineStandardUprightLightLarge0, Rez.Drawables.MinuteLineStandardUprightLightLarge5, Rez.Drawables.MinutePlateStandardUprightRegularLarge0,
                        Rez.Drawables.MinutePlateStandardUprightRegularLarge5, Rez.Drawables.MinuteLineStandardUprightRegularLarge0, Rez.Drawables.MinuteLineStandardUprightRegularLarge5, Rez.Drawables.MinutePlateStandardUprightBoldLarge0, Rez.Drawables.MinutePlateStandardUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.MinuteLineStandardUprightBoldLarge0, Rez.Drawables.MinuteLineStandardUprightBoldLarge5, Rez.Drawables.MinutePlateChamferSlantedLightSmall0, Rez.Drawables.MinutePlateChamferSlantedLightSmall5, Rez.Drawables.MinuteLineChamferSlantedLightSmall0,
                        Rez.Drawables.MinuteLineChamferSlantedLightSmall5, Rez.Drawables.MinutePlateChamferSlantedRegularSmall0, Rez.Drawables.MinutePlateChamferSlantedRegularSmall5, Rez.Drawables.MinuteLineChamferSlantedRegularSmall0, Rez.Drawables.MinuteLineChamferSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.MinutePlateChamferSlantedBoldSmall0, Rez.Drawables.MinutePlateChamferSlantedBoldSmall5, Rez.Drawables.MinuteLineChamferSlantedBoldSmall0, Rez.Drawables.MinuteLineChamferSlantedBoldSmall5, Rez.Drawables.MinutePlateChamferSlantedLightMedium0,
                        Rez.Drawables.MinutePlateChamferSlantedLightMedium5, Rez.Drawables.MinuteLineChamferSlantedLightMedium0, Rez.Drawables.MinuteLineChamferSlantedLightMedium5, Rez.Drawables.MinutePlateChamferSlantedRegularMedium0, Rez.Drawables.MinutePlateChamferSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.MinuteLineChamferSlantedRegularMedium0, Rez.Drawables.MinuteLineChamferSlantedRegularMedium5, Rez.Drawables.MinutePlateChamferSlantedBoldMedium0, Rez.Drawables.MinutePlateChamferSlantedBoldMedium5, Rez.Drawables.MinuteLineChamferSlantedBoldMedium0,
                        Rez.Drawables.MinuteLineChamferSlantedBoldMedium5, Rez.Drawables.MinutePlateChamferSlantedLightLarge0, Rez.Drawables.MinutePlateChamferSlantedLightLarge5, Rez.Drawables.MinuteLineChamferSlantedLightLarge0, Rez.Drawables.MinuteLineChamferSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.MinutePlateChamferSlantedRegularLarge0, Rez.Drawables.MinutePlateChamferSlantedRegularLarge5, Rez.Drawables.MinuteLineChamferSlantedRegularLarge0, Rez.Drawables.MinuteLineChamferSlantedRegularLarge5, Rez.Drawables.MinutePlateChamferSlantedBoldLarge0,
                        Rez.Drawables.MinutePlateChamferSlantedBoldLarge5, Rez.Drawables.MinuteLineChamferSlantedBoldLarge0, Rez.Drawables.MinuteLineChamferSlantedBoldLarge5, Rez.Drawables.MinutePlateChamferUprightLightSmall0, Rez.Drawables.MinutePlateChamferUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.MinuteLineChamferUprightLightSmall0, Rez.Drawables.MinuteLineChamferUprightLightSmall5, Rez.Drawables.MinutePlateChamferUprightRegularSmall0, Rez.Drawables.MinutePlateChamferUprightRegularSmall5, Rez.Drawables.MinuteLineChamferUprightRegularSmall0,
                        Rez.Drawables.MinuteLineChamferUprightRegularSmall5, Rez.Drawables.MinutePlateChamferUprightBoldSmall0, Rez.Drawables.MinutePlateChamferUprightBoldSmall5, Rez.Drawables.MinuteLineChamferUprightBoldSmall0, Rez.Drawables.MinuteLineChamferUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.MinutePlateChamferUprightLightMedium0, Rez.Drawables.MinutePlateChamferUprightLightMedium5, Rez.Drawables.MinuteLineChamferUprightLightMedium0, Rez.Drawables.MinuteLineChamferUprightLightMedium5, Rez.Drawables.MinutePlateChamferUprightRegularMedium0,
                        Rez.Drawables.MinutePlateChamferUprightRegularMedium5, Rez.Drawables.MinuteLineChamferUprightRegularMedium0, Rez.Drawables.MinuteLineChamferUprightRegularMedium5, Rez.Drawables.MinutePlateChamferUprightBoldMedium0, Rez.Drawables.MinutePlateChamferUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.MinuteLineChamferUprightBoldMedium0, Rez.Drawables.MinuteLineChamferUprightBoldMedium5, Rez.Drawables.MinutePlateChamferUprightLightLarge0, Rez.Drawables.MinutePlateChamferUprightLightLarge5, Rez.Drawables.MinuteLineChamferUprightLightLarge0,
                        Rez.Drawables.MinuteLineChamferUprightLightLarge5, Rez.Drawables.MinutePlateChamferUprightRegularLarge0, Rez.Drawables.MinutePlateChamferUprightRegularLarge5, Rez.Drawables.MinuteLineChamferUprightRegularLarge0, Rez.Drawables.MinuteLineChamferUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.MinutePlateChamferUprightBoldLarge0, Rez.Drawables.MinutePlateChamferUprightBoldLarge5, Rez.Drawables.MinuteLineChamferUprightBoldLarge0, Rez.Drawables.MinuteLineChamferUprightBoldLarge5, Rez.Drawables.MinutePlatePixelSlantedLightSmall0,
                        Rez.Drawables.MinutePlatePixelSlantedLightSmall5, Rez.Drawables.MinuteLinePixelSlantedLightSmall0, Rez.Drawables.MinuteLinePixelSlantedLightSmall5, Rez.Drawables.MinutePlatePixelSlantedRegularSmall0, Rez.Drawables.MinutePlatePixelSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.MinuteLinePixelSlantedRegularSmall0, Rez.Drawables.MinuteLinePixelSlantedRegularSmall5, Rez.Drawables.MinutePlatePixelSlantedBoldSmall0, Rez.Drawables.MinutePlatePixelSlantedBoldSmall5, Rez.Drawables.MinuteLinePixelSlantedBoldSmall0,
                        Rez.Drawables.MinuteLinePixelSlantedBoldSmall5, Rez.Drawables.MinutePlatePixelSlantedLightMedium0, Rez.Drawables.MinutePlatePixelSlantedLightMedium5, Rez.Drawables.MinuteLinePixelSlantedLightMedium0, Rez.Drawables.MinuteLinePixelSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.MinutePlatePixelSlantedRegularMedium0, Rez.Drawables.MinutePlatePixelSlantedRegularMedium5, Rez.Drawables.MinuteLinePixelSlantedRegularMedium0, Rez.Drawables.MinuteLinePixelSlantedRegularMedium5, Rez.Drawables.MinutePlatePixelSlantedBoldMedium0,
                        Rez.Drawables.MinutePlatePixelSlantedBoldMedium5, Rez.Drawables.MinuteLinePixelSlantedBoldMedium0, Rez.Drawables.MinuteLinePixelSlantedBoldMedium5, Rez.Drawables.MinutePlatePixelSlantedLightLarge0, Rez.Drawables.MinutePlatePixelSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.MinuteLinePixelSlantedLightLarge0, Rez.Drawables.MinuteLinePixelSlantedLightLarge5, Rez.Drawables.MinutePlatePixelSlantedRegularLarge0, Rez.Drawables.MinutePlatePixelSlantedRegularLarge5, Rez.Drawables.MinuteLinePixelSlantedRegularLarge0,
                        Rez.Drawables.MinuteLinePixelSlantedRegularLarge5, Rez.Drawables.MinutePlatePixelSlantedBoldLarge0, Rez.Drawables.MinutePlatePixelSlantedBoldLarge5, Rez.Drawables.MinuteLinePixelSlantedBoldLarge0, Rez.Drawables.MinuteLinePixelSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.MinutePlatePixelUprightLightSmall0, Rez.Drawables.MinutePlatePixelUprightLightSmall5, Rez.Drawables.MinuteLinePixelUprightLightSmall0, Rez.Drawables.MinuteLinePixelUprightLightSmall5, Rez.Drawables.MinutePlatePixelUprightRegularSmall0,
                        Rez.Drawables.MinutePlatePixelUprightRegularSmall5, Rez.Drawables.MinuteLinePixelUprightRegularSmall0, Rez.Drawables.MinuteLinePixelUprightRegularSmall5, Rez.Drawables.MinutePlatePixelUprightBoldSmall0, Rez.Drawables.MinutePlatePixelUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.MinuteLinePixelUprightBoldSmall0, Rez.Drawables.MinuteLinePixelUprightBoldSmall5, Rez.Drawables.MinutePlatePixelUprightLightMedium0, Rez.Drawables.MinutePlatePixelUprightLightMedium5, Rez.Drawables.MinuteLinePixelUprightLightMedium0,
                        Rez.Drawables.MinuteLinePixelUprightLightMedium5, Rez.Drawables.MinutePlatePixelUprightRegularMedium0, Rez.Drawables.MinutePlatePixelUprightRegularMedium5, Rez.Drawables.MinuteLinePixelUprightRegularMedium0, Rez.Drawables.MinuteLinePixelUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.MinutePlatePixelUprightBoldMedium0, Rez.Drawables.MinutePlatePixelUprightBoldMedium5, Rez.Drawables.MinuteLinePixelUprightBoldMedium0, Rez.Drawables.MinuteLinePixelUprightBoldMedium5, Rez.Drawables.MinutePlatePixelUprightLightLarge0,
                        Rez.Drawables.MinutePlatePixelUprightLightLarge5, Rez.Drawables.MinuteLinePixelUprightLightLarge0, Rez.Drawables.MinuteLinePixelUprightLightLarge5, Rez.Drawables.MinutePlatePixelUprightRegularLarge0, Rez.Drawables.MinutePlatePixelUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.MinuteLinePixelUprightRegularLarge0, Rez.Drawables.MinuteLinePixelUprightRegularLarge5, Rez.Drawables.MinutePlatePixelUprightBoldLarge0, Rez.Drawables.MinutePlatePixelUprightBoldLarge5, Rez.Drawables.MinuteLinePixelUprightBoldLarge0,
                        Rez.Drawables.MinuteLinePixelUprightBoldLarge5, Rez.Drawables.MinutePlateInlineSlantedLightSmall0, Rez.Drawables.MinutePlateInlineSlantedLightSmall5, Rez.Drawables.MinuteLineInlineSlantedLightSmall0, Rez.Drawables.MinuteLineInlineSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.MinutePlateInlineSlantedRegularSmall0, Rez.Drawables.MinutePlateInlineSlantedRegularSmall5, Rez.Drawables.MinuteLineInlineSlantedRegularSmall0, Rez.Drawables.MinuteLineInlineSlantedRegularSmall5, Rez.Drawables.MinutePlateInlineSlantedBoldSmall0,
                        Rez.Drawables.MinutePlateInlineSlantedBoldSmall5, Rez.Drawables.MinuteLineInlineSlantedBoldSmall0, Rez.Drawables.MinuteLineInlineSlantedBoldSmall5, Rez.Drawables.MinutePlateInlineSlantedLightMedium0, Rez.Drawables.MinutePlateInlineSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.MinuteLineInlineSlantedLightMedium0, Rez.Drawables.MinuteLineInlineSlantedLightMedium5, Rez.Drawables.MinutePlateInlineSlantedRegularMedium0, Rez.Drawables.MinutePlateInlineSlantedRegularMedium5, Rez.Drawables.MinuteLineInlineSlantedRegularMedium0,
                        Rez.Drawables.MinuteLineInlineSlantedRegularMedium5, Rez.Drawables.MinutePlateInlineSlantedBoldMedium0, Rez.Drawables.MinutePlateInlineSlantedBoldMedium5, Rez.Drawables.MinuteLineInlineSlantedBoldMedium0, Rez.Drawables.MinuteLineInlineSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.MinutePlateInlineSlantedLightLarge0, Rez.Drawables.MinutePlateInlineSlantedLightLarge5, Rez.Drawables.MinuteLineInlineSlantedLightLarge0, Rez.Drawables.MinuteLineInlineSlantedLightLarge5, Rez.Drawables.MinutePlateInlineSlantedRegularLarge0,
                        Rez.Drawables.MinutePlateInlineSlantedRegularLarge5, Rez.Drawables.MinuteLineInlineSlantedRegularLarge0, Rez.Drawables.MinuteLineInlineSlantedRegularLarge5, Rez.Drawables.MinutePlateInlineSlantedBoldLarge0, Rez.Drawables.MinutePlateInlineSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.MinuteLineInlineSlantedBoldLarge0, Rez.Drawables.MinuteLineInlineSlantedBoldLarge5, Rez.Drawables.MinutePlateInlineUprightLightSmall0, Rez.Drawables.MinutePlateInlineUprightLightSmall5, Rez.Drawables.MinuteLineInlineUprightLightSmall0,
                        Rez.Drawables.MinuteLineInlineUprightLightSmall5, Rez.Drawables.MinutePlateInlineUprightRegularSmall0, Rez.Drawables.MinutePlateInlineUprightRegularSmall5, Rez.Drawables.MinuteLineInlineUprightRegularSmall0, Rez.Drawables.MinuteLineInlineUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.MinutePlateInlineUprightBoldSmall0, Rez.Drawables.MinutePlateInlineUprightBoldSmall5, Rez.Drawables.MinuteLineInlineUprightBoldSmall0, Rez.Drawables.MinuteLineInlineUprightBoldSmall5, Rez.Drawables.MinutePlateInlineUprightLightMedium0,
                        Rez.Drawables.MinutePlateInlineUprightLightMedium5, Rez.Drawables.MinuteLineInlineUprightLightMedium0, Rez.Drawables.MinuteLineInlineUprightLightMedium5, Rez.Drawables.MinutePlateInlineUprightRegularMedium0, Rez.Drawables.MinutePlateInlineUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.MinuteLineInlineUprightRegularMedium0, Rez.Drawables.MinuteLineInlineUprightRegularMedium5, Rez.Drawables.MinutePlateInlineUprightBoldMedium0, Rez.Drawables.MinutePlateInlineUprightBoldMedium5, Rez.Drawables.MinuteLineInlineUprightBoldMedium0,
                        Rez.Drawables.MinuteLineInlineUprightBoldMedium5, Rez.Drawables.MinutePlateInlineUprightLightLarge0, Rez.Drawables.MinutePlateInlineUprightLightLarge5, Rez.Drawables.MinuteLineInlineUprightLightLarge0, Rez.Drawables.MinuteLineInlineUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.MinutePlateInlineUprightRegularLarge0, Rez.Drawables.MinutePlateInlineUprightRegularLarge5, Rez.Drawables.MinuteLineInlineUprightRegularLarge0, Rez.Drawables.MinuteLineInlineUprightRegularLarge5, Rez.Drawables.MinutePlateInlineUprightBoldLarge0,
                        Rez.Drawables.MinutePlateInlineUprightBoldLarge5, Rez.Drawables.MinuteLineInlineUprightBoldLarge0, Rez.Drawables.MinuteLineInlineUprightBoldLarge5, Rez.Drawables.MinutePlateShadowSlantedLightSmall0, Rez.Drawables.MinutePlateShadowSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.MinuteLineShadowSlantedLightSmall0, Rez.Drawables.MinuteLineShadowSlantedLightSmall5, Rez.Drawables.MinutePlateShadowSlantedRegularSmall0, Rez.Drawables.MinutePlateShadowSlantedRegularSmall5, Rez.Drawables.MinuteLineShadowSlantedRegularSmall0,
                        Rez.Drawables.MinuteLineShadowSlantedRegularSmall5, Rez.Drawables.MinutePlateShadowSlantedBoldSmall0, Rez.Drawables.MinutePlateShadowSlantedBoldSmall5, Rez.Drawables.MinuteLineShadowSlantedBoldSmall0, Rez.Drawables.MinuteLineShadowSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.MinutePlateShadowSlantedLightMedium0, Rez.Drawables.MinutePlateShadowSlantedLightMedium5, Rez.Drawables.MinuteLineShadowSlantedLightMedium0, Rez.Drawables.MinuteLineShadowSlantedLightMedium5, Rez.Drawables.MinutePlateShadowSlantedRegularMedium0,
                        Rez.Drawables.MinutePlateShadowSlantedRegularMedium5, Rez.Drawables.MinuteLineShadowSlantedRegularMedium0, Rez.Drawables.MinuteLineShadowSlantedRegularMedium5, Rez.Drawables.MinutePlateShadowSlantedBoldMedium0, Rez.Drawables.MinutePlateShadowSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.MinuteLineShadowSlantedBoldMedium0, Rez.Drawables.MinuteLineShadowSlantedBoldMedium5, Rez.Drawables.MinutePlateShadowSlantedLightLarge0, Rez.Drawables.MinutePlateShadowSlantedLightLarge5, Rez.Drawables.MinuteLineShadowSlantedLightLarge0,
                        Rez.Drawables.MinuteLineShadowSlantedLightLarge5, Rez.Drawables.MinutePlateShadowSlantedRegularLarge0, Rez.Drawables.MinutePlateShadowSlantedRegularLarge5, Rez.Drawables.MinuteLineShadowSlantedRegularLarge0, Rez.Drawables.MinuteLineShadowSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.MinutePlateShadowSlantedBoldLarge0, Rez.Drawables.MinutePlateShadowSlantedBoldLarge5, Rez.Drawables.MinuteLineShadowSlantedBoldLarge0, Rez.Drawables.MinuteLineShadowSlantedBoldLarge5, Rez.Drawables.MinutePlateShadowUprightLightSmall0,
                        Rez.Drawables.MinutePlateShadowUprightLightSmall5, Rez.Drawables.MinuteLineShadowUprightLightSmall0, Rez.Drawables.MinuteLineShadowUprightLightSmall5, Rez.Drawables.MinutePlateShadowUprightRegularSmall0, Rez.Drawables.MinutePlateShadowUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.MinuteLineShadowUprightRegularSmall0, Rez.Drawables.MinuteLineShadowUprightRegularSmall5, Rez.Drawables.MinutePlateShadowUprightBoldSmall0, Rez.Drawables.MinutePlateShadowUprightBoldSmall5, Rez.Drawables.MinuteLineShadowUprightBoldSmall0,
                        Rez.Drawables.MinuteLineShadowUprightBoldSmall5, Rez.Drawables.MinutePlateShadowUprightLightMedium0, Rez.Drawables.MinutePlateShadowUprightLightMedium5, Rez.Drawables.MinuteLineShadowUprightLightMedium0, Rez.Drawables.MinuteLineShadowUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.MinutePlateShadowUprightRegularMedium0, Rez.Drawables.MinutePlateShadowUprightRegularMedium5, Rez.Drawables.MinuteLineShadowUprightRegularMedium0, Rez.Drawables.MinuteLineShadowUprightRegularMedium5, Rez.Drawables.MinutePlateShadowUprightBoldMedium0,
                        Rez.Drawables.MinutePlateShadowUprightBoldMedium5, Rez.Drawables.MinuteLineShadowUprightBoldMedium0, Rez.Drawables.MinuteLineShadowUprightBoldMedium5, Rez.Drawables.MinutePlateShadowUprightLightLarge0, Rez.Drawables.MinutePlateShadowUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.MinuteLineShadowUprightLightLarge0, Rez.Drawables.MinuteLineShadowUprightLightLarge5, Rez.Drawables.MinutePlateShadowUprightRegularLarge0, Rez.Drawables.MinutePlateShadowUprightRegularLarge5, Rez.Drawables.MinuteLineShadowUprightRegularLarge0,
                        Rez.Drawables.MinuteLineShadowUprightRegularLarge5, Rez.Drawables.MinutePlateShadowUprightBoldLarge0, Rez.Drawables.MinutePlateShadowUprightBoldLarge5, Rez.Drawables.MinuteLineShadowUprightBoldLarge0, Rez.Drawables.MinuteLineShadowUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.MinutePlateHalftoneSlantedLightSmall0, Rez.Drawables.MinutePlateHalftoneSlantedLightSmall5, Rez.Drawables.MinuteLineHalftoneSlantedLightSmall0, Rez.Drawables.MinuteLineHalftoneSlantedLightSmall5, Rez.Drawables.MinutePlateHalftoneSlantedRegularSmall0,
                        Rez.Drawables.MinutePlateHalftoneSlantedRegularSmall5, Rez.Drawables.MinuteLineHalftoneSlantedRegularSmall0, Rez.Drawables.MinuteLineHalftoneSlantedRegularSmall5, Rez.Drawables.MinutePlateHalftoneSlantedBoldSmall0, Rez.Drawables.MinutePlateHalftoneSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 37:
                return ([Rez.Drawables.MinuteLineHalftoneSlantedBoldSmall0, Rez.Drawables.MinuteLineHalftoneSlantedBoldSmall5, Rez.Drawables.MinutePlateHalftoneSlantedLightMedium0, Rez.Drawables.MinutePlateHalftoneSlantedLightMedium5, Rez.Drawables.MinuteLineHalftoneSlantedLightMedium0,
                        Rez.Drawables.MinuteLineHalftoneSlantedLightMedium5, Rez.Drawables.MinutePlateHalftoneSlantedRegularMedium0, Rez.Drawables.MinutePlateHalftoneSlantedRegularMedium5, Rez.Drawables.MinuteLineHalftoneSlantedRegularMedium0, Rez.Drawables.MinuteLineHalftoneSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 38:
                return ([Rez.Drawables.MinutePlateHalftoneSlantedBoldMedium0, Rez.Drawables.MinutePlateHalftoneSlantedBoldMedium5, Rez.Drawables.MinuteLineHalftoneSlantedBoldMedium0, Rez.Drawables.MinuteLineHalftoneSlantedBoldMedium5, Rez.Drawables.MinutePlateHalftoneSlantedLightLarge0,
                        Rez.Drawables.MinutePlateHalftoneSlantedLightLarge5, Rez.Drawables.MinuteLineHalftoneSlantedLightLarge0, Rez.Drawables.MinuteLineHalftoneSlantedLightLarge5, Rez.Drawables.MinutePlateHalftoneSlantedRegularLarge0, Rez.Drawables.MinutePlateHalftoneSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 39:
                return ([Rez.Drawables.MinuteLineHalftoneSlantedRegularLarge0, Rez.Drawables.MinuteLineHalftoneSlantedRegularLarge5, Rez.Drawables.MinutePlateHalftoneSlantedBoldLarge0, Rez.Drawables.MinutePlateHalftoneSlantedBoldLarge5, Rez.Drawables.MinuteLineHalftoneSlantedBoldLarge0,
                        Rez.Drawables.MinuteLineHalftoneSlantedBoldLarge5, Rez.Drawables.MinutePlateHalftoneUprightLightSmall0, Rez.Drawables.MinutePlateHalftoneUprightLightSmall5, Rez.Drawables.MinuteLineHalftoneUprightLightSmall0, Rez.Drawables.MinuteLineHalftoneUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 40:
                return ([Rez.Drawables.MinutePlateHalftoneUprightRegularSmall0, Rez.Drawables.MinutePlateHalftoneUprightRegularSmall5, Rez.Drawables.MinuteLineHalftoneUprightRegularSmall0, Rez.Drawables.MinuteLineHalftoneUprightRegularSmall5, Rez.Drawables.MinutePlateHalftoneUprightBoldSmall0,
                        Rez.Drawables.MinutePlateHalftoneUprightBoldSmall5, Rez.Drawables.MinuteLineHalftoneUprightBoldSmall0, Rez.Drawables.MinuteLineHalftoneUprightBoldSmall5, Rez.Drawables.MinutePlateHalftoneUprightLightMedium0, Rez.Drawables.MinutePlateHalftoneUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 41:
                return ([Rez.Drawables.MinuteLineHalftoneUprightLightMedium0, Rez.Drawables.MinuteLineHalftoneUprightLightMedium5, Rez.Drawables.MinutePlateHalftoneUprightRegularMedium0, Rez.Drawables.MinutePlateHalftoneUprightRegularMedium5, Rez.Drawables.MinuteLineHalftoneUprightRegularMedium0,
                        Rez.Drawables.MinuteLineHalftoneUprightRegularMedium5, Rez.Drawables.MinutePlateHalftoneUprightBoldMedium0, Rez.Drawables.MinutePlateHalftoneUprightBoldMedium5, Rez.Drawables.MinuteLineHalftoneUprightBoldMedium0, Rez.Drawables.MinuteLineHalftoneUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([Rez.Drawables.MinutePlateHalftoneUprightLightLarge0, Rez.Drawables.MinutePlateHalftoneUprightLightLarge5, Rez.Drawables.MinuteLineHalftoneUprightLightLarge0, Rez.Drawables.MinuteLineHalftoneUprightLightLarge5, Rez.Drawables.MinutePlateHalftoneUprightRegularLarge0,
                        Rez.Drawables.MinutePlateHalftoneUprightRegularLarge5, Rez.Drawables.MinuteLineHalftoneUprightRegularLarge0, Rez.Drawables.MinuteLineHalftoneUprightRegularLarge5, Rez.Drawables.MinutePlateHalftoneUprightBoldLarge0, Rez.Drawables.MinutePlateHalftoneUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 43:
                return ([Rez.Drawables.MinuteLineHalftoneUprightBoldLarge0, Rez.Drawables.MinuteLineHalftoneUprightBoldLarge5, Rez.Drawables.MinutePlateNagareSlantedLightSmall0, Rez.Drawables.MinutePlateNagareSlantedLightSmall5, Rez.Drawables.MinuteLineNagareSlantedLightSmall0,
                        Rez.Drawables.MinuteLineNagareSlantedLightSmall5, Rez.Drawables.MinutePlateNagareSlantedRegularSmall0, Rez.Drawables.MinutePlateNagareSlantedRegularSmall5, Rez.Drawables.MinuteLineNagareSlantedRegularSmall0, Rez.Drawables.MinuteLineNagareSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 44:
                return ([Rez.Drawables.MinutePlateNagareSlantedBoldSmall0, Rez.Drawables.MinutePlateNagareSlantedBoldSmall5, Rez.Drawables.MinuteLineNagareSlantedBoldSmall0, Rez.Drawables.MinuteLineNagareSlantedBoldSmall5, Rez.Drawables.MinutePlateNagareSlantedLightMedium0,
                        Rez.Drawables.MinutePlateNagareSlantedLightMedium5, Rez.Drawables.MinuteLineNagareSlantedLightMedium0, Rez.Drawables.MinuteLineNagareSlantedLightMedium5, Rez.Drawables.MinutePlateNagareSlantedRegularMedium0, Rez.Drawables.MinutePlateNagareSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 45:
                return ([Rez.Drawables.MinuteLineNagareSlantedRegularMedium0, Rez.Drawables.MinuteLineNagareSlantedRegularMedium5, Rez.Drawables.MinutePlateNagareSlantedBoldMedium0, Rez.Drawables.MinutePlateNagareSlantedBoldMedium5, Rez.Drawables.MinuteLineNagareSlantedBoldMedium0,
                        Rez.Drawables.MinuteLineNagareSlantedBoldMedium5, Rez.Drawables.MinutePlateNagareSlantedLightLarge0, Rez.Drawables.MinutePlateNagareSlantedLightLarge5, Rez.Drawables.MinuteLineNagareSlantedLightLarge0, Rez.Drawables.MinuteLineNagareSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.MinutePlateNagareSlantedRegularLarge0, Rez.Drawables.MinutePlateNagareSlantedRegularLarge5, Rez.Drawables.MinuteLineNagareSlantedRegularLarge0, Rez.Drawables.MinuteLineNagareSlantedRegularLarge5, Rez.Drawables.MinutePlateNagareSlantedBoldLarge0,
                        Rez.Drawables.MinutePlateNagareSlantedBoldLarge5, Rez.Drawables.MinuteLineNagareSlantedBoldLarge0, Rez.Drawables.MinuteLineNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
        }
    }

    // cells と同じ並びで、分の数字の分。時の置き場所は使わない
    function minuteCells(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [80, 104, 118, 99, 192, 83, 118, 191, 192, 175] as Array<Number>;
            case 1: return [94, 121, 104, 83, 191, 64, 104, 192, 191, 173] as Array<Number>;
            case 2: return [108, 140, 90, 65, 192, 43, 90, 193, 192, 171] as Array<Number>;
            case 3: return [80, 87, 118, 99, 192, 99, 118, 191, 192, 191] as Array<Number>;
            case 4: return [94, 102, 104, 83, 191, 83, 104, 192, 191, 192] as Array<Number>;
            case 5: return [108, 118, 90, 65, 192, 65, 90, 193, 192, 193] as Array<Number>;
            case 6: return [114, 112, 119, 85, 170, 82, 106, 182, 157, 178] as Array<Number>;
            case 7: return [130, 129, 107, 70, 166, 65, 94, 181, 152, 176] as Array<Number>;
            default: return [148, 146, 95, 54, 162, 48, 79, 181, 146, 176] as Array<Number>;
        }
    }

    // 時の数字の、画面の中央での上端と下端、右へ1画素進むごとに上がる量の1000倍。並べ方 * 3 + 大きさ
    const HOUR_ZONES = [
        [105, 191, 213],
        [90, 192, 213],
        [72, 192, 213],
        [105, 191, 0],
        [90, 192, 0],
        [72, 192, 0],
        [94, 185, 87],
        [79, 186, 87],
        [63, 187, 87],
    ] as Array<Array<Number>>;

    // 雪の粒。中心のx、yを3桁ずつ、半径の10倍を2桁で並べる
    const FLAKES = "2181383927913839106116222231502217114830203125222391122224508639217090222850802215515539266129221571082227810130157127222320943010314130109094221230993024214230140120302041043015814239128134301310843918711322163096391201142218615822285115302650943023213230236155301901403015408639121156302631483925810922171114222181153020408130137103221820853010715722186099221451432224810130201156392471283927815430172131301110812213214922167083221131293026708130251153301851263020514122142158391171423928909422";

    // 選べる配色ごとの、グラデーションの上、中、下の色
    const PALETTE_STOPS = [
        [0x2F5BEA, 0x18B6E8, 0xA8F5E6],
        [0x7A4BE8, 0x22B8C8, 0x8DFF9A],
        [0x0F9D6B, 0x5FD35A, 0xF0F27A],
        [0xE02F2F, 0xFF7A1F, 0xFFE04A],
        [0xC04BD8, 0xFF7FB2, 0xFFE0E6],
        [0x7D8694, 0xC3C9D2, 0xFFFFFF],
        [0x8AC400, 0xD6F000, 0xFBFF45],
        [0x1E9BFF, 0x7FD4FF, 0xFFFFFF],
        [0x00B8C4, 0x2FE6A6, 0xEAFF4D],
        [0xFF2F6E, 0xFF6A4A, 0xFFC21F],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72] as Array<Number>;
}
