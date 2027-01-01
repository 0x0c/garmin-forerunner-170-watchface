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
            case 0: return [64, 91, 134, 120, 192, 107, 134, 192, 192, 179] as Array<Number>;
            case 1: return [76, 107, 122, 107, 191, 92, 122, 191, 191, 176] as Array<Number>;
            case 2: return [86, 123, 112, 93, 192, 76, 112, 192, 192, 175] as Array<Number>;
            case 3: return [64, 78, 134, 120, 192, 120, 134, 192, 192, 192] as Array<Number>;
            case 4: return [76, 92, 122, 107, 191, 107, 122, 191, 191, 191] as Array<Number>;
            case 5: return [86, 105, 112, 93, 192, 93, 112, 192, 192, 192] as Array<Number>;
            case 6: return [90, 89, 135, 115, 174, 112, 125, 190, 164, 187] as Array<Number>;
            case 7: return [102, 100, 127, 104, 172, 100, 116, 190, 161, 185] as Array<Number>;
            default: return [115, 113, 118, 92, 169, 88, 106, 189, 157, 185] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [134, 107, 122, 176] as Array<Number>;
            case 1: return [122, 92, 145, 206] as Array<Number>;
            case 2: return [112, 76, 166, 239] as Array<Number>;
            case 3: return [134, 120, 122, 150] as Array<Number>;
            case 4: return [122, 107, 145, 176] as Array<Number>;
            case 5: return [112, 93, 166, 204] as Array<Number>;
            case 6: return [125, 112, 139, 167] as Array<Number>;
            case 7: return [116, 100, 158, 190] as Array<Number>;
            default: return [106, 88, 178, 214] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[139, 126, 56, 152], [195, 113, 56, 152]] as Array<Array<Number>>;
            case 1: return [[128, 114, 67, 178], [195, 99, 66, 178]] as Array<Array<Number>>;
            case 2: return [[118, 100, 77, 208], [195, 83, 77, 208]] as Array<Array<Number>>;
            case 3: return [[139, 125, 112, 140]] as Array<Array<Number>>;
            case 4: return [[128, 113, 133, 164]] as Array<Array<Number>>;
            case 5: return [[118, 99, 154, 192]] as Array<Array<Number>>;
            case 6: return [[176, 117, 80, 19], [164, 136, 84, 20], [154, 156, 82, 19], [146, 175, 91, 20], [147, 195, 99, 19], [152, 214, 84, 20], [143, 234, 83, 19], [136, 253, 79, 20]] as Array<Array<Number>>;
            case 7: return [[173, 105, 92, 22], [159, 127, 97, 23], [148, 150, 94, 22], [138, 172, 115, 23], [139, 195, 115, 22], [146, 217, 96, 23], [135, 240, 96, 22], [127, 262, 88, 23]] as Array<Array<Number>>;
            default: return [[170, 93, 104, 25], [155, 118, 109, 25], [141, 143, 107, 26], [130, 169, 120, 25], [131, 194, 131, 25], [139, 219, 110, 26], [127, 245, 109, 25], [118, 270, 103, 26]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-164, 136, 286, 40, 286, 313, -164, 313] as Array<Number>;
            case 1: return [-152, 151, 298, 55, 298, 328, -152, 328] as Array<Number>;
            case 2: return [-142, 167, 308, 71, 308, 344, -142, 344] as Array<Number>;
            case 3: return [-164, 75, 286, 75, 286, 300, -164, 300] as Array<Number>;
            case 4: return [-152, 88, 298, 88, 298, 313, -152, 313] as Array<Number>;
            case 5: return [-142, 102, 308, 102, 308, 327, -142, 327] as Array<Number>;
            case 6: return [-155, 103, 295, 64, 295, 308, -155, 308] as Array<Number>;
            case 7: return [-146, 115, 304, 75, 304, 320, -146, 320] as Array<Number>;
            default: return [-136, 126, 314, 87, 314, 332, -136, 332] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[-164, 64, 286, -31, 286, -167, -164, -167], [-164, 208, 286, 112, 286, 373, -164, 373]] as Array<Array<Number>>;
            case 1: return [[-152, 66, 298, -29, 298, -152, -152, -152], [-152, 235, 298, 139, 298, 388, -152, 388]] as Array<Array<Number>>;
            case 2: return [[-142, 68, 308, -28, 308, -136, -142, -136], [-142, 266, 308, 170, 308, 404, -142, 404]] as Array<Array<Number>>;
            case 3: return [] as Array<Array<Number>>;
            case 4: return [] as Array<Array<Number>>;
            case 5: return [] as Array<Array<Number>>;
            case 6: return [[-155, 29, 295, -11, 295, -172, -155, -172], [-155, 177, 295, 138, 295, 368, -155, 368], [62, 2, 14, 88, -155, 103, -155, 21], [140, -5, 92, 81, 295, 64, 295, -19], [47, 85, -1, 172, -155, 185, -155, 103], [126, 78, 78, 165, 295, 146, 295, 64]] as Array<Array<Number>>;
            case 7: return [[-146, 30, 304, -10, 304, -160, -146, -160], [-146, 199, 304, 160, 304, 380, -146, 380], [69, 3, 15, 100, -146, 115, -146, 22], [159, -5, 105, 93, 304, 75, 304, -18], [53, 97, -1, 194, -146, 207, -146, 115], [143, 89, 89, 186, 304, 168, 304, 75]] as Array<Array<Number>>;
            default: return [[-136, 30, 314, -9, 314, -148, -136, -148], [-136, 222, 314, 183, 314, 392, -136, 392], [76, 4, 16, 113, -136, 126, -136, 22], [179, -5, 118, 104, 314, 87, 314, -17], [60, 109, -1, 218, -136, 230, -136, 126], [162, 100, 101, 209, 314, 191, 314, 87]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [98, 110, 124, 89, 101, 115, 94, 105, 115] as Array<Number>;

    // 時の数字の、画面の中央での上端と下端、右へ1画素進むごとに上がる量の1000倍。並べ方 * 3 + 大きさ
    const HOUR_ZONES = [
        [126, 192, 213],
        [114, 192, 213],
        [100, 191, 213],
        [126, 192, 0],
        [114, 192, 0],
        [100, 191, 0],
        [123, 194, 87],
        [111, 194, 87],
        [100, 193, 87],
    ] as Array<Array<Number>>;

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
