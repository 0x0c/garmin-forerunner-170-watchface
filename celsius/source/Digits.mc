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
    const MINUTE_COLORED = false;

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
            case 0: return [65, 67, 83, 100, 133, 100, 196, 100, 246, 100] as Array<Number>;
            case 1: return [75, 78, 65, 86, 124, 86, 197, 86, 256, 86] as Array<Number>;
            case 2: return [86, 90, 43, 71, 112, 71, 198, 71, 267, 71] as Array<Number>;
            case 3: return [51, 67, 90, 100, 140, 100, 203, 100, 253, 100] as Array<Number>;
            case 4: return [59, 78, 73, 86, 132, 86, 205, 86, 264, 86] as Array<Number>;
            case 5: return [68, 90, 52, 71, 121, 71, 207, 71, 276, 71] as Array<Number>;
            case 6: return [75, 82, 78, 93, 128, 93, 191, 93, 241, 93] as Array<Number>;
            case 7: return [86, 94, 59, 78, 119, 78, 191, 78, 251, 78] as Array<Number>;
            default: return [97, 106, 37, 63, 107, 63, 193, 63, 261, 63] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [83, 100, 228, 67] as Array<Number>;
            case 1: return [65, 86, 266, 78] as Array<Number>;
            case 2: return [43, 71, 310, 90] as Array<Number>;
            case 3: return [90, 100, 214, 67] as Array<Number>;
            case 4: return [73, 86, 250, 78] as Array<Number>;
            case 5: return [52, 71, 292, 90] as Array<Number>;
            case 6: return [78, 93, 238, 82] as Array<Number>;
            case 7: return [59, 78, 278, 94] as Array<Number>;
            default: return [37, 63, 321, 106] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[0, 0, 1, 1]] as Array<Array<Number>>;
            case 1: return [[0, 0, 1, 1]] as Array<Array<Number>>;
            case 2: return [[0, 0, 1, 1]] as Array<Array<Number>>;
            case 3: return [[0, 0, 1, 1]] as Array<Array<Number>>;
            case 4: return [[0, 0, 1, 1]] as Array<Array<Number>>;
            case 5: return [[0, 0, 1, 1]] as Array<Array<Number>>;
            case 6: return [[0, 0, 1, 1]] as Array<Array<Number>>;
            case 7: return [[0, 0, 1, 1]] as Array<Array<Number>>;
            default: return [[0, 0, 1, 1]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-113, 34, 337, 34, 337, 320, -113, 320] as Array<Number>;
            case 1: return [-95, 39, 355, 39, 355, 334, -95, 334] as Array<Number>;
            case 2: return [-73, 45, 377, 45, 377, 349, -73, 349] as Array<Number>;
            case 3: return [-120, 34, 330, 34, 330, 320, -120, 320] as Array<Number>;
            case 4: return [-103, 39, 347, 39, 347, 334, -103, 334] as Array<Number>;
            case 5: return [-82, 45, 368, 45, 368, 349, -82, 349] as Array<Number>;
            case 6: return [-108, 41, 342, 41, 342, 327, -108, 327] as Array<Number>;
            case 7: return [-89, 47, 361, 47, 361, 342, -89, 342] as Array<Number>;
            default: return [-67, 53, 383, 53, 383, 357, -67, 357] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [] as Array<Array<Number>>;
            case 1: return [] as Array<Array<Number>>;
            case 2: return [] as Array<Array<Number>>;
            case 3: return [] as Array<Array<Number>>;
            case 4: return [] as Array<Array<Number>>;
            case 5: return [] as Array<Array<Number>>;
            case 6: return [] as Array<Array<Number>>;
            case 7: return [] as Array<Array<Number>>;
            default: return [] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [0, 0, 0, 0, 0, 0, 0, 0, 0] as Array<Number>;

    // 時と分の間の点の、上の2つの端と、幅、高さ。大きさの順
    const COLONS = [
        [119, 142, 6, 7],
        [108, 135, 7, 8],
        [96, 127, 8, 9],
    ] as Array<Array<Number>>;

    // 気温の数字。(((形 * 2 + 傾き) * 3 + 大きさ) * 3 + 太さ) * 2 + 数字 / 5。ナガレは傾き0だけ
    function tempDigit(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.TempPlateStandardSlantedLightSmall0, Rez.Drawables.TempPlateStandardSlantedLightSmall5, Rez.Drawables.TempPlateStandardSlantedRegularSmall0, Rez.Drawables.TempPlateStandardSlantedRegularSmall5, Rez.Drawables.TempPlateStandardSlantedBoldSmall0,
                        Rez.Drawables.TempPlateStandardSlantedBoldSmall5, Rez.Drawables.TempPlateStandardSlantedLightMedium0, Rez.Drawables.TempPlateStandardSlantedLightMedium5, Rez.Drawables.TempPlateStandardSlantedRegularMedium0, Rez.Drawables.TempPlateStandardSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.TempPlateStandardSlantedBoldMedium0, Rez.Drawables.TempPlateStandardSlantedBoldMedium5, Rez.Drawables.TempPlateStandardSlantedLightLarge0, Rez.Drawables.TempPlateStandardSlantedLightLarge5, Rez.Drawables.TempPlateStandardSlantedRegularLarge0,
                        Rez.Drawables.TempPlateStandardSlantedRegularLarge5, Rez.Drawables.TempPlateStandardSlantedBoldLarge0, Rez.Drawables.TempPlateStandardSlantedBoldLarge5, Rez.Drawables.TempPlateStandardUprightLightSmall0, Rez.Drawables.TempPlateStandardUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.TempPlateStandardUprightRegularSmall0, Rez.Drawables.TempPlateStandardUprightRegularSmall5, Rez.Drawables.TempPlateStandardUprightBoldSmall0, Rez.Drawables.TempPlateStandardUprightBoldSmall5, Rez.Drawables.TempPlateStandardUprightLightMedium0,
                        Rez.Drawables.TempPlateStandardUprightLightMedium5, Rez.Drawables.TempPlateStandardUprightRegularMedium0, Rez.Drawables.TempPlateStandardUprightRegularMedium5, Rez.Drawables.TempPlateStandardUprightBoldMedium0, Rez.Drawables.TempPlateStandardUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.TempPlateStandardUprightLightLarge0, Rez.Drawables.TempPlateStandardUprightLightLarge5, Rez.Drawables.TempPlateStandardUprightRegularLarge0, Rez.Drawables.TempPlateStandardUprightRegularLarge5, Rez.Drawables.TempPlateStandardUprightBoldLarge0,
                        Rez.Drawables.TempPlateStandardUprightBoldLarge5, Rez.Drawables.TempPlateChamferSlantedLightSmall0, Rez.Drawables.TempPlateChamferSlantedLightSmall5, Rez.Drawables.TempPlateChamferSlantedRegularSmall0, Rez.Drawables.TempPlateChamferSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.TempPlateChamferSlantedBoldSmall0, Rez.Drawables.TempPlateChamferSlantedBoldSmall5, Rez.Drawables.TempPlateChamferSlantedLightMedium0, Rez.Drawables.TempPlateChamferSlantedLightMedium5, Rez.Drawables.TempPlateChamferSlantedRegularMedium0,
                        Rez.Drawables.TempPlateChamferSlantedRegularMedium5, Rez.Drawables.TempPlateChamferSlantedBoldMedium0, Rez.Drawables.TempPlateChamferSlantedBoldMedium5, Rez.Drawables.TempPlateChamferSlantedLightLarge0, Rez.Drawables.TempPlateChamferSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.TempPlateChamferSlantedRegularLarge0, Rez.Drawables.TempPlateChamferSlantedRegularLarge5, Rez.Drawables.TempPlateChamferSlantedBoldLarge0, Rez.Drawables.TempPlateChamferSlantedBoldLarge5, Rez.Drawables.TempPlateChamferUprightLightSmall0,
                        Rez.Drawables.TempPlateChamferUprightLightSmall5, Rez.Drawables.TempPlateChamferUprightRegularSmall0, Rez.Drawables.TempPlateChamferUprightRegularSmall5, Rez.Drawables.TempPlateChamferUprightBoldSmall0, Rez.Drawables.TempPlateChamferUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.TempPlateChamferUprightLightMedium0, Rez.Drawables.TempPlateChamferUprightLightMedium5, Rez.Drawables.TempPlateChamferUprightRegularMedium0, Rez.Drawables.TempPlateChamferUprightRegularMedium5, Rez.Drawables.TempPlateChamferUprightBoldMedium0,
                        Rez.Drawables.TempPlateChamferUprightBoldMedium5, Rez.Drawables.TempPlateChamferUprightLightLarge0, Rez.Drawables.TempPlateChamferUprightLightLarge5, Rez.Drawables.TempPlateChamferUprightRegularLarge0, Rez.Drawables.TempPlateChamferUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.TempPlateChamferUprightBoldLarge0, Rez.Drawables.TempPlateChamferUprightBoldLarge5, Rez.Drawables.TempPlatePixelSlantedLightSmall0, Rez.Drawables.TempPlatePixelSlantedLightSmall5, Rez.Drawables.TempPlatePixelSlantedRegularSmall0,
                        Rez.Drawables.TempPlatePixelSlantedRegularSmall5, Rez.Drawables.TempPlatePixelSlantedBoldSmall0, Rez.Drawables.TempPlatePixelSlantedBoldSmall5, Rez.Drawables.TempPlatePixelSlantedLightMedium0, Rez.Drawables.TempPlatePixelSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.TempPlatePixelSlantedRegularMedium0, Rez.Drawables.TempPlatePixelSlantedRegularMedium5, Rez.Drawables.TempPlatePixelSlantedBoldMedium0, Rez.Drawables.TempPlatePixelSlantedBoldMedium5, Rez.Drawables.TempPlatePixelSlantedLightLarge0,
                        Rez.Drawables.TempPlatePixelSlantedLightLarge5, Rez.Drawables.TempPlatePixelSlantedRegularLarge0, Rez.Drawables.TempPlatePixelSlantedRegularLarge5, Rez.Drawables.TempPlatePixelSlantedBoldLarge0, Rez.Drawables.TempPlatePixelSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.TempPlatePixelUprightLightSmall0, Rez.Drawables.TempPlatePixelUprightLightSmall5, Rez.Drawables.TempPlatePixelUprightRegularSmall0, Rez.Drawables.TempPlatePixelUprightRegularSmall5, Rez.Drawables.TempPlatePixelUprightBoldSmall0,
                        Rez.Drawables.TempPlatePixelUprightBoldSmall5, Rez.Drawables.TempPlatePixelUprightLightMedium0, Rez.Drawables.TempPlatePixelUprightLightMedium5, Rez.Drawables.TempPlatePixelUprightRegularMedium0, Rez.Drawables.TempPlatePixelUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.TempPlatePixelUprightBoldMedium0, Rez.Drawables.TempPlatePixelUprightBoldMedium5, Rez.Drawables.TempPlatePixelUprightLightLarge0, Rez.Drawables.TempPlatePixelUprightLightLarge5, Rez.Drawables.TempPlatePixelUprightRegularLarge0,
                        Rez.Drawables.TempPlatePixelUprightRegularLarge5, Rez.Drawables.TempPlatePixelUprightBoldLarge0, Rez.Drawables.TempPlatePixelUprightBoldLarge5, Rez.Drawables.TempPlateInlineSlantedLightSmall0, Rez.Drawables.TempPlateInlineSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.TempPlateInlineSlantedRegularSmall0, Rez.Drawables.TempPlateInlineSlantedRegularSmall5, Rez.Drawables.TempPlateInlineSlantedBoldSmall0, Rez.Drawables.TempPlateInlineSlantedBoldSmall5, Rez.Drawables.TempPlateInlineSlantedLightMedium0,
                        Rez.Drawables.TempPlateInlineSlantedLightMedium5, Rez.Drawables.TempPlateInlineSlantedRegularMedium0, Rez.Drawables.TempPlateInlineSlantedRegularMedium5, Rez.Drawables.TempPlateInlineSlantedBoldMedium0, Rez.Drawables.TempPlateInlineSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.TempPlateInlineSlantedLightLarge0, Rez.Drawables.TempPlateInlineSlantedLightLarge5, Rez.Drawables.TempPlateInlineSlantedRegularLarge0, Rez.Drawables.TempPlateInlineSlantedRegularLarge5, Rez.Drawables.TempPlateInlineSlantedBoldLarge0,
                        Rez.Drawables.TempPlateInlineSlantedBoldLarge5, Rez.Drawables.TempPlateInlineUprightLightSmall0, Rez.Drawables.TempPlateInlineUprightLightSmall5, Rez.Drawables.TempPlateInlineUprightRegularSmall0, Rez.Drawables.TempPlateInlineUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.TempPlateInlineUprightBoldSmall0, Rez.Drawables.TempPlateInlineUprightBoldSmall5, Rez.Drawables.TempPlateInlineUprightLightMedium0, Rez.Drawables.TempPlateInlineUprightLightMedium5, Rez.Drawables.TempPlateInlineUprightRegularMedium0,
                        Rez.Drawables.TempPlateInlineUprightRegularMedium5, Rez.Drawables.TempPlateInlineUprightBoldMedium0, Rez.Drawables.TempPlateInlineUprightBoldMedium5, Rez.Drawables.TempPlateInlineUprightLightLarge0, Rez.Drawables.TempPlateInlineUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.TempPlateInlineUprightRegularLarge0, Rez.Drawables.TempPlateInlineUprightRegularLarge5, Rez.Drawables.TempPlateInlineUprightBoldLarge0, Rez.Drawables.TempPlateInlineUprightBoldLarge5, Rez.Drawables.TempPlateShadowSlantedLightSmall0,
                        Rez.Drawables.TempPlateShadowSlantedLightSmall5, Rez.Drawables.TempPlateShadowSlantedRegularSmall0, Rez.Drawables.TempPlateShadowSlantedRegularSmall5, Rez.Drawables.TempPlateShadowSlantedBoldSmall0, Rez.Drawables.TempPlateShadowSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.TempPlateShadowSlantedLightMedium0, Rez.Drawables.TempPlateShadowSlantedLightMedium5, Rez.Drawables.TempPlateShadowSlantedRegularMedium0, Rez.Drawables.TempPlateShadowSlantedRegularMedium5, Rez.Drawables.TempPlateShadowSlantedBoldMedium0,
                        Rez.Drawables.TempPlateShadowSlantedBoldMedium5, Rez.Drawables.TempPlateShadowSlantedLightLarge0, Rez.Drawables.TempPlateShadowSlantedLightLarge5, Rez.Drawables.TempPlateShadowSlantedRegularLarge0, Rez.Drawables.TempPlateShadowSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.TempPlateShadowSlantedBoldLarge0, Rez.Drawables.TempPlateShadowSlantedBoldLarge5, Rez.Drawables.TempPlateShadowUprightLightSmall0, Rez.Drawables.TempPlateShadowUprightLightSmall5, Rez.Drawables.TempPlateShadowUprightRegularSmall0,
                        Rez.Drawables.TempPlateShadowUprightRegularSmall5, Rez.Drawables.TempPlateShadowUprightBoldSmall0, Rez.Drawables.TempPlateShadowUprightBoldSmall5, Rez.Drawables.TempPlateShadowUprightLightMedium0, Rez.Drawables.TempPlateShadowUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.TempPlateShadowUprightRegularMedium0, Rez.Drawables.TempPlateShadowUprightRegularMedium5, Rez.Drawables.TempPlateShadowUprightBoldMedium0, Rez.Drawables.TempPlateShadowUprightBoldMedium5, Rez.Drawables.TempPlateShadowUprightLightLarge0,
                        Rez.Drawables.TempPlateShadowUprightLightLarge5, Rez.Drawables.TempPlateShadowUprightRegularLarge0, Rez.Drawables.TempPlateShadowUprightRegularLarge5, Rez.Drawables.TempPlateShadowUprightBoldLarge0, Rez.Drawables.TempPlateShadowUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.TempPlateHalftoneSlantedLightSmall0, Rez.Drawables.TempPlateHalftoneSlantedLightSmall5, Rez.Drawables.TempPlateHalftoneSlantedRegularSmall0, Rez.Drawables.TempPlateHalftoneSlantedRegularSmall5, Rez.Drawables.TempPlateHalftoneSlantedBoldSmall0,
                        Rez.Drawables.TempPlateHalftoneSlantedBoldSmall5, Rez.Drawables.TempPlateHalftoneSlantedLightMedium0, Rez.Drawables.TempPlateHalftoneSlantedLightMedium5, Rez.Drawables.TempPlateHalftoneSlantedRegularMedium0, Rez.Drawables.TempPlateHalftoneSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.TempPlateHalftoneSlantedBoldMedium0, Rez.Drawables.TempPlateHalftoneSlantedBoldMedium5, Rez.Drawables.TempPlateHalftoneSlantedLightLarge0, Rez.Drawables.TempPlateHalftoneSlantedLightLarge5, Rez.Drawables.TempPlateHalftoneSlantedRegularLarge0,
                        Rez.Drawables.TempPlateHalftoneSlantedRegularLarge5, Rez.Drawables.TempPlateHalftoneSlantedBoldLarge0, Rez.Drawables.TempPlateHalftoneSlantedBoldLarge5, Rez.Drawables.TempPlateHalftoneUprightLightSmall0, Rez.Drawables.TempPlateHalftoneUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.TempPlateHalftoneUprightRegularSmall0, Rez.Drawables.TempPlateHalftoneUprightRegularSmall5, Rez.Drawables.TempPlateHalftoneUprightBoldSmall0, Rez.Drawables.TempPlateHalftoneUprightBoldSmall5, Rez.Drawables.TempPlateHalftoneUprightLightMedium0,
                        Rez.Drawables.TempPlateHalftoneUprightLightMedium5, Rez.Drawables.TempPlateHalftoneUprightRegularMedium0, Rez.Drawables.TempPlateHalftoneUprightRegularMedium5, Rez.Drawables.TempPlateHalftoneUprightBoldMedium0, Rez.Drawables.TempPlateHalftoneUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.TempPlateHalftoneUprightLightLarge0, Rez.Drawables.TempPlateHalftoneUprightLightLarge5, Rez.Drawables.TempPlateHalftoneUprightRegularLarge0, Rez.Drawables.TempPlateHalftoneUprightRegularLarge5, Rez.Drawables.TempPlateHalftoneUprightBoldLarge0,
                        Rez.Drawables.TempPlateHalftoneUprightBoldLarge5, Rez.Drawables.TempPlateNagareSlantedLightSmall0, Rez.Drawables.TempPlateNagareSlantedLightSmall5, Rez.Drawables.TempPlateNagareSlantedRegularSmall0, Rez.Drawables.TempPlateNagareSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.TempPlateNagareSlantedBoldSmall0, Rez.Drawables.TempPlateNagareSlantedBoldSmall5, Rez.Drawables.TempPlateNagareSlantedLightMedium0, Rez.Drawables.TempPlateNagareSlantedLightMedium5, Rez.Drawables.TempPlateNagareSlantedRegularMedium0,
                        Rez.Drawables.TempPlateNagareSlantedRegularMedium5, Rez.Drawables.TempPlateNagareSlantedBoldMedium0, Rez.Drawables.TempPlateNagareSlantedBoldMedium5, Rez.Drawables.TempPlateNagareSlantedLightLarge0, Rez.Drawables.TempPlateNagareSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.TempPlateNagareSlantedRegularLarge0, Rez.Drawables.TempPlateNagareSlantedRegularLarge5, Rez.Drawables.TempPlateNagareSlantedBoldLarge0, Rez.Drawables.TempPlateNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
        }
    }

    // 気温の1文字の画像の幅と高さ、字の左上から見た画像の左上、字の幅と高さ。並べ方 * 3 + 大きさ
    const TEMP_CELLS = [
        [78, 88, -12, -3, 54, 82],
        [92, 102, -14, -3, 64, 96],
        [104, 118, -15, -3, 74, 112],
        [60, 88, -3, -3, 54, 82],
        [70, 102, -3, -3, 64, 96],
        [80, 118, -3, -3, 74, 112],
        [95, 103, -21, -11, 54, 82],
        [109, 118, -23, -11, 64, 96],
        [123, 135, -25, -11, 74, 112],
    ] as Array<Array<Number>>;

    // 気温の中央の高さ。大きさの順
    const TEMP_MIDDLES = [218, 225, 232] as Array<Number>;

    // 選べる配色ごとの、グラデーションの上、中、下の色
    const PALETTE_STOPS = [
        [0x2F5BEA, 0x18B6E8, 0xA8F5E6],
        [0x7A4BE8, 0x22B8C8, 0x8DFF9A],
        [0x0F9D6B, 0x5FD35A, 0xF0F27A],
        [0xE02F2F, 0xFF7A1F, 0xFFE04A],
        [0xC04BD8, 0xFF7FB2, 0xFFE0E6],
        [0x7D8694, 0xC3C9D2, 0xFFFFFF],
        [0x858A8F, 0xCDD45A, 0xF7FD7C],
        [0x7FB0C6, 0xC2DBE5, 0xF4F6F8],
        [0x2F9292, 0x80C8A4, 0xECF1BB],
        [0xDC6A60, 0xEC9257, 0xF8C454],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;
}
