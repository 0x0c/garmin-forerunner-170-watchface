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
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.PlateStandardSlantedLightSmall0, all.PlateStandardSlantedLightSmall5, all.LineStandardSlantedLightSmall0, all.LineStandardSlantedLightSmall5, all.PlateStandardSlantedRegularSmall0,
                        all.PlateStandardSlantedRegularSmall5, all.LineStandardSlantedRegularSmall0, all.LineStandardSlantedRegularSmall5, all.PlateStandardSlantedBoldSmall0, all.PlateStandardSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.LineStandardSlantedBoldSmall0, all.LineStandardSlantedBoldSmall5, all.PlateStandardSlantedLightMedium0, all.PlateStandardSlantedLightMedium5, all.LineStandardSlantedLightMedium0,
                        all.LineStandardSlantedLightMedium5, all.PlateStandardSlantedRegularMedium0, all.PlateStandardSlantedRegularMedium5, all.LineStandardSlantedRegularMedium0, all.LineStandardSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.PlateStandardSlantedBoldMedium0, all.PlateStandardSlantedBoldMedium5, all.LineStandardSlantedBoldMedium0, all.LineStandardSlantedBoldMedium5, all.PlateStandardSlantedLightLarge0,
                        all.PlateStandardSlantedLightLarge5, all.LineStandardSlantedLightLarge0, all.LineStandardSlantedLightLarge5, all.PlateStandardSlantedRegularLarge0, all.PlateStandardSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.LineStandardSlantedRegularLarge0, all.LineStandardSlantedRegularLarge5, all.PlateStandardSlantedBoldLarge0, all.PlateStandardSlantedBoldLarge5, all.LineStandardSlantedBoldLarge0,
                        all.LineStandardSlantedBoldLarge5, all.PlateStandardUprightLightSmall0, all.PlateStandardUprightLightSmall5, all.LineStandardUprightLightSmall0, all.LineStandardUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.PlateStandardUprightRegularSmall0, all.PlateStandardUprightRegularSmall5, all.LineStandardUprightRegularSmall0, all.LineStandardUprightRegularSmall5, all.PlateStandardUprightBoldSmall0,
                        all.PlateStandardUprightBoldSmall5, all.LineStandardUprightBoldSmall0, all.LineStandardUprightBoldSmall5, all.PlateStandardUprightLightMedium0, all.PlateStandardUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.LineStandardUprightLightMedium0, all.LineStandardUprightLightMedium5, all.PlateStandardUprightRegularMedium0, all.PlateStandardUprightRegularMedium5, all.LineStandardUprightRegularMedium0,
                        all.LineStandardUprightRegularMedium5, all.PlateStandardUprightBoldMedium0, all.PlateStandardUprightBoldMedium5, all.LineStandardUprightBoldMedium0, all.LineStandardUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.PlateStandardUprightLightLarge0, all.PlateStandardUprightLightLarge5, all.LineStandardUprightLightLarge0, all.LineStandardUprightLightLarge5, all.PlateStandardUprightRegularLarge0,
                        all.PlateStandardUprightRegularLarge5, all.LineStandardUprightRegularLarge0, all.LineStandardUprightRegularLarge5, all.PlateStandardUprightBoldLarge0, all.PlateStandardUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.LineStandardUprightBoldLarge0, all.LineStandardUprightBoldLarge5, all.PlateChamferSlantedLightSmall0, all.PlateChamferSlantedLightSmall5, all.LineChamferSlantedLightSmall0,
                        all.LineChamferSlantedLightSmall5, all.PlateChamferSlantedRegularSmall0, all.PlateChamferSlantedRegularSmall5, all.LineChamferSlantedRegularSmall0, all.LineChamferSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.PlateChamferSlantedBoldSmall0, all.PlateChamferSlantedBoldSmall5, all.LineChamferSlantedBoldSmall0, all.LineChamferSlantedBoldSmall5, all.PlateChamferSlantedLightMedium0,
                        all.PlateChamferSlantedLightMedium5, all.LineChamferSlantedLightMedium0, all.LineChamferSlantedLightMedium5, all.PlateChamferSlantedRegularMedium0, all.PlateChamferSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.LineChamferSlantedRegularMedium0, all.LineChamferSlantedRegularMedium5, all.PlateChamferSlantedBoldMedium0, all.PlateChamferSlantedBoldMedium5, all.LineChamferSlantedBoldMedium0,
                        all.LineChamferSlantedBoldMedium5, all.PlateChamferSlantedLightLarge0, all.PlateChamferSlantedLightLarge5, all.LineChamferSlantedLightLarge0, all.LineChamferSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.PlateChamferSlantedRegularLarge0, all.PlateChamferSlantedRegularLarge5, all.LineChamferSlantedRegularLarge0, all.LineChamferSlantedRegularLarge5, all.PlateChamferSlantedBoldLarge0,
                        all.PlateChamferSlantedBoldLarge5, all.LineChamferSlantedBoldLarge0, all.LineChamferSlantedBoldLarge5, all.PlateChamferUprightLightSmall0, all.PlateChamferUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.LineChamferUprightLightSmall0, all.LineChamferUprightLightSmall5, all.PlateChamferUprightRegularSmall0, all.PlateChamferUprightRegularSmall5, all.LineChamferUprightRegularSmall0,
                        all.LineChamferUprightRegularSmall5, all.PlateChamferUprightBoldSmall0, all.PlateChamferUprightBoldSmall5, all.LineChamferUprightBoldSmall0, all.LineChamferUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.PlateChamferUprightLightMedium0, all.PlateChamferUprightLightMedium5, all.LineChamferUprightLightMedium0, all.LineChamferUprightLightMedium5, all.PlateChamferUprightRegularMedium0,
                        all.PlateChamferUprightRegularMedium5, all.LineChamferUprightRegularMedium0, all.LineChamferUprightRegularMedium5, all.PlateChamferUprightBoldMedium0, all.PlateChamferUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.LineChamferUprightBoldMedium0, all.LineChamferUprightBoldMedium5, all.PlateChamferUprightLightLarge0, all.PlateChamferUprightLightLarge5, all.LineChamferUprightLightLarge0,
                        all.LineChamferUprightLightLarge5, all.PlateChamferUprightRegularLarge0, all.PlateChamferUprightRegularLarge5, all.LineChamferUprightRegularLarge0, all.LineChamferUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.PlateChamferUprightBoldLarge0, all.PlateChamferUprightBoldLarge5, all.LineChamferUprightBoldLarge0, all.LineChamferUprightBoldLarge5, all.PlatePixelSlantedLightSmall0,
                        all.PlatePixelSlantedLightSmall5, all.LinePixelSlantedLightSmall0, all.LinePixelSlantedLightSmall5, all.PlatePixelSlantedRegularSmall0, all.PlatePixelSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.LinePixelSlantedRegularSmall0, all.LinePixelSlantedRegularSmall5, all.PlatePixelSlantedBoldSmall0, all.PlatePixelSlantedBoldSmall5, all.LinePixelSlantedBoldSmall0,
                        all.LinePixelSlantedBoldSmall5, all.PlatePixelSlantedLightMedium0, all.PlatePixelSlantedLightMedium5, all.LinePixelSlantedLightMedium0, all.LinePixelSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.PlatePixelSlantedRegularMedium0, all.PlatePixelSlantedRegularMedium5, all.LinePixelSlantedRegularMedium0, all.LinePixelSlantedRegularMedium5, all.PlatePixelSlantedBoldMedium0,
                        all.PlatePixelSlantedBoldMedium5, all.LinePixelSlantedBoldMedium0, all.LinePixelSlantedBoldMedium5, all.PlatePixelSlantedLightLarge0, all.PlatePixelSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.LinePixelSlantedLightLarge0, all.LinePixelSlantedLightLarge5, all.PlatePixelSlantedRegularLarge0, all.PlatePixelSlantedRegularLarge5, all.LinePixelSlantedRegularLarge0,
                        all.LinePixelSlantedRegularLarge5, all.PlatePixelSlantedBoldLarge0, all.PlatePixelSlantedBoldLarge5, all.LinePixelSlantedBoldLarge0, all.LinePixelSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.PlatePixelUprightLightSmall0, all.PlatePixelUprightLightSmall5, all.LinePixelUprightLightSmall0, all.LinePixelUprightLightSmall5, all.PlatePixelUprightRegularSmall0,
                        all.PlatePixelUprightRegularSmall5, all.LinePixelUprightRegularSmall0, all.LinePixelUprightRegularSmall5, all.PlatePixelUprightBoldSmall0, all.PlatePixelUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.LinePixelUprightBoldSmall0, all.LinePixelUprightBoldSmall5, all.PlatePixelUprightLightMedium0, all.PlatePixelUprightLightMedium5, all.LinePixelUprightLightMedium0,
                        all.LinePixelUprightLightMedium5, all.PlatePixelUprightRegularMedium0, all.PlatePixelUprightRegularMedium5, all.LinePixelUprightRegularMedium0, all.LinePixelUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.PlatePixelUprightBoldMedium0, all.PlatePixelUprightBoldMedium5, all.LinePixelUprightBoldMedium0, all.LinePixelUprightBoldMedium5, all.PlatePixelUprightLightLarge0,
                        all.PlatePixelUprightLightLarge5, all.LinePixelUprightLightLarge0, all.LinePixelUprightLightLarge5, all.PlatePixelUprightRegularLarge0, all.PlatePixelUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.LinePixelUprightRegularLarge0, all.LinePixelUprightRegularLarge5, all.PlatePixelUprightBoldLarge0, all.PlatePixelUprightBoldLarge5, all.LinePixelUprightBoldLarge0,
                        all.LinePixelUprightBoldLarge5, all.PlateInlineSlantedLightSmall0, all.PlateInlineSlantedLightSmall5, all.LineInlineSlantedLightSmall0, all.LineInlineSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.PlateInlineSlantedRegularSmall0, all.PlateInlineSlantedRegularSmall5, all.LineInlineSlantedRegularSmall0, all.LineInlineSlantedRegularSmall5, all.PlateInlineSlantedBoldSmall0,
                        all.PlateInlineSlantedBoldSmall5, all.LineInlineSlantedBoldSmall0, all.LineInlineSlantedBoldSmall5, all.PlateInlineSlantedLightMedium0, all.PlateInlineSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 23:
                return ([all.LineInlineSlantedLightMedium0, all.LineInlineSlantedLightMedium5, all.PlateInlineSlantedRegularMedium0, all.PlateInlineSlantedRegularMedium5, all.LineInlineSlantedRegularMedium0,
                        all.LineInlineSlantedRegularMedium5, all.PlateInlineSlantedBoldMedium0, all.PlateInlineSlantedBoldMedium5, all.LineInlineSlantedBoldMedium0, all.LineInlineSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 24:
                return ([all.PlateInlineSlantedLightLarge0, all.PlateInlineSlantedLightLarge5, all.LineInlineSlantedLightLarge0, all.LineInlineSlantedLightLarge5, all.PlateInlineSlantedRegularLarge0,
                        all.PlateInlineSlantedRegularLarge5, all.LineInlineSlantedRegularLarge0, all.LineInlineSlantedRegularLarge5, all.PlateInlineSlantedBoldLarge0, all.PlateInlineSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 25:
                return ([all.LineInlineSlantedBoldLarge0, all.LineInlineSlantedBoldLarge5, all.PlateInlineUprightLightSmall0, all.PlateInlineUprightLightSmall5, all.LineInlineUprightLightSmall0,
                        all.LineInlineUprightLightSmall5, all.PlateInlineUprightRegularSmall0, all.PlateInlineUprightRegularSmall5, all.LineInlineUprightRegularSmall0, all.LineInlineUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 26:
                return ([all.PlateInlineUprightBoldSmall0, all.PlateInlineUprightBoldSmall5, all.LineInlineUprightBoldSmall0, all.LineInlineUprightBoldSmall5, all.PlateInlineUprightLightMedium0,
                        all.PlateInlineUprightLightMedium5, all.LineInlineUprightLightMedium0, all.LineInlineUprightLightMedium5, all.PlateInlineUprightRegularMedium0, all.PlateInlineUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 27:
                return ([all.LineInlineUprightRegularMedium0, all.LineInlineUprightRegularMedium5, all.PlateInlineUprightBoldMedium0, all.PlateInlineUprightBoldMedium5, all.LineInlineUprightBoldMedium0,
                        all.LineInlineUprightBoldMedium5, all.PlateInlineUprightLightLarge0, all.PlateInlineUprightLightLarge5, all.LineInlineUprightLightLarge0, all.LineInlineUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([all.PlateInlineUprightRegularLarge0, all.PlateInlineUprightRegularLarge5, all.LineInlineUprightRegularLarge0, all.LineInlineUprightRegularLarge5, all.PlateInlineUprightBoldLarge0,
                        all.PlateInlineUprightBoldLarge5, all.LineInlineUprightBoldLarge0, all.LineInlineUprightBoldLarge5, all.PlateShadowSlantedLightSmall0, all.PlateShadowSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 29:
                return ([all.LineShadowSlantedLightSmall0, all.LineShadowSlantedLightSmall5, all.PlateShadowSlantedRegularSmall0, all.PlateShadowSlantedRegularSmall5, all.LineShadowSlantedRegularSmall0,
                        all.LineShadowSlantedRegularSmall5, all.PlateShadowSlantedBoldSmall0, all.PlateShadowSlantedBoldSmall5, all.LineShadowSlantedBoldSmall0, all.LineShadowSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 30:
                return ([all.PlateShadowSlantedLightMedium0, all.PlateShadowSlantedLightMedium5, all.LineShadowSlantedLightMedium0, all.LineShadowSlantedLightMedium5, all.PlateShadowSlantedRegularMedium0,
                        all.PlateShadowSlantedRegularMedium5, all.LineShadowSlantedRegularMedium0, all.LineShadowSlantedRegularMedium5, all.PlateShadowSlantedBoldMedium0, all.PlateShadowSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 31:
                return ([all.LineShadowSlantedBoldMedium0, all.LineShadowSlantedBoldMedium5, all.PlateShadowSlantedLightLarge0, all.PlateShadowSlantedLightLarge5, all.LineShadowSlantedLightLarge0,
                        all.LineShadowSlantedLightLarge5, all.PlateShadowSlantedRegularLarge0, all.PlateShadowSlantedRegularLarge5, all.LineShadowSlantedRegularLarge0, all.LineShadowSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 32:
                return ([all.PlateShadowSlantedBoldLarge0, all.PlateShadowSlantedBoldLarge5, all.LineShadowSlantedBoldLarge0, all.LineShadowSlantedBoldLarge5, all.PlateShadowUprightLightSmall0,
                        all.PlateShadowUprightLightSmall5, all.LineShadowUprightLightSmall0, all.LineShadowUprightLightSmall5, all.PlateShadowUprightRegularSmall0, all.PlateShadowUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 33:
                return ([all.LineShadowUprightRegularSmall0, all.LineShadowUprightRegularSmall5, all.PlateShadowUprightBoldSmall0, all.PlateShadowUprightBoldSmall5, all.LineShadowUprightBoldSmall0,
                        all.LineShadowUprightBoldSmall5, all.PlateShadowUprightLightMedium0, all.PlateShadowUprightLightMedium5, all.LineShadowUprightLightMedium0, all.LineShadowUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 34:
                return ([all.PlateShadowUprightRegularMedium0, all.PlateShadowUprightRegularMedium5, all.LineShadowUprightRegularMedium0, all.LineShadowUprightRegularMedium5, all.PlateShadowUprightBoldMedium0,
                        all.PlateShadowUprightBoldMedium5, all.LineShadowUprightBoldMedium0, all.LineShadowUprightBoldMedium5, all.PlateShadowUprightLightLarge0, all.PlateShadowUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([all.LineShadowUprightLightLarge0, all.LineShadowUprightLightLarge5, all.PlateShadowUprightRegularLarge0, all.PlateShadowUprightRegularLarge5, all.LineShadowUprightRegularLarge0,
                        all.LineShadowUprightRegularLarge5, all.PlateShadowUprightBoldLarge0, all.PlateShadowUprightBoldLarge5, all.LineShadowUprightBoldLarge0, all.LineShadowUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 36:
                return ([all.PlateHalftoneSlantedLightSmall0, all.PlateHalftoneSlantedLightSmall5, all.LineHalftoneSlantedLightSmall0, all.LineHalftoneSlantedLightSmall5, all.PlateHalftoneSlantedRegularSmall0,
                        all.PlateHalftoneSlantedRegularSmall5, all.LineHalftoneSlantedRegularSmall0, all.LineHalftoneSlantedRegularSmall5, all.PlateHalftoneSlantedBoldSmall0, all.PlateHalftoneSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 37:
                return ([all.LineHalftoneSlantedBoldSmall0, all.LineHalftoneSlantedBoldSmall5, all.PlateHalftoneSlantedLightMedium0, all.PlateHalftoneSlantedLightMedium5, all.LineHalftoneSlantedLightMedium0,
                        all.LineHalftoneSlantedLightMedium5, all.PlateHalftoneSlantedRegularMedium0, all.PlateHalftoneSlantedRegularMedium5, all.LineHalftoneSlantedRegularMedium0, all.LineHalftoneSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 38:
                return ([all.PlateHalftoneSlantedBoldMedium0, all.PlateHalftoneSlantedBoldMedium5, all.LineHalftoneSlantedBoldMedium0, all.LineHalftoneSlantedBoldMedium5, all.PlateHalftoneSlantedLightLarge0,
                        all.PlateHalftoneSlantedLightLarge5, all.LineHalftoneSlantedLightLarge0, all.LineHalftoneSlantedLightLarge5, all.PlateHalftoneSlantedRegularLarge0, all.PlateHalftoneSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 39:
                return ([all.LineHalftoneSlantedRegularLarge0, all.LineHalftoneSlantedRegularLarge5, all.PlateHalftoneSlantedBoldLarge0, all.PlateHalftoneSlantedBoldLarge5, all.LineHalftoneSlantedBoldLarge0,
                        all.LineHalftoneSlantedBoldLarge5, all.PlateHalftoneUprightLightSmall0, all.PlateHalftoneUprightLightSmall5, all.LineHalftoneUprightLightSmall0, all.LineHalftoneUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 40:
                return ([all.PlateHalftoneUprightRegularSmall0, all.PlateHalftoneUprightRegularSmall5, all.LineHalftoneUprightRegularSmall0, all.LineHalftoneUprightRegularSmall5, all.PlateHalftoneUprightBoldSmall0,
                        all.PlateHalftoneUprightBoldSmall5, all.LineHalftoneUprightBoldSmall0, all.LineHalftoneUprightBoldSmall5, all.PlateHalftoneUprightLightMedium0, all.PlateHalftoneUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 41:
                return ([all.LineHalftoneUprightLightMedium0, all.LineHalftoneUprightLightMedium5, all.PlateHalftoneUprightRegularMedium0, all.PlateHalftoneUprightRegularMedium5, all.LineHalftoneUprightRegularMedium0,
                        all.LineHalftoneUprightRegularMedium5, all.PlateHalftoneUprightBoldMedium0, all.PlateHalftoneUprightBoldMedium5, all.LineHalftoneUprightBoldMedium0, all.LineHalftoneUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([all.PlateHalftoneUprightLightLarge0, all.PlateHalftoneUprightLightLarge5, all.LineHalftoneUprightLightLarge0, all.LineHalftoneUprightLightLarge5, all.PlateHalftoneUprightRegularLarge0,
                        all.PlateHalftoneUprightRegularLarge5, all.LineHalftoneUprightRegularLarge0, all.LineHalftoneUprightRegularLarge5, all.PlateHalftoneUprightBoldLarge0, all.PlateHalftoneUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 43:
                return ([all.LineHalftoneUprightBoldLarge0, all.LineHalftoneUprightBoldLarge5, all.PlateNagareSlantedLightSmall0, all.PlateNagareSlantedLightSmall5, all.LineNagareSlantedLightSmall0,
                        all.LineNagareSlantedLightSmall5, all.PlateNagareSlantedRegularSmall0, all.PlateNagareSlantedRegularSmall5, all.LineNagareSlantedRegularSmall0, all.LineNagareSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 44:
                return ([all.PlateNagareSlantedBoldSmall0, all.PlateNagareSlantedBoldSmall5, all.LineNagareSlantedBoldSmall0, all.LineNagareSlantedBoldSmall5, all.PlateNagareSlantedLightMedium0,
                        all.PlateNagareSlantedLightMedium5, all.LineNagareSlantedLightMedium0, all.LineNagareSlantedLightMedium5, all.PlateNagareSlantedRegularMedium0, all.PlateNagareSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 45:
                return ([all.LineNagareSlantedRegularMedium0, all.LineNagareSlantedRegularMedium5, all.PlateNagareSlantedBoldMedium0, all.PlateNagareSlantedBoldMedium5, all.LineNagareSlantedBoldMedium0,
                        all.LineNagareSlantedBoldMedium5, all.PlateNagareSlantedLightLarge0, all.PlateNagareSlantedLightLarge5, all.LineNagareSlantedLightLarge0, all.LineNagareSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            default:
                return ([all.PlateNagareSlantedRegularLarge0, all.PlateNagareSlantedRegularLarge5, all.LineNagareSlantedRegularLarge0, all.LineNagareSlantedRegularLarge5, all.PlateNagareSlantedBoldLarge0,
                        all.PlateNagareSlantedBoldLarge5, all.LineNagareSlantedBoldLarge0, all.LineNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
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
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.TempPlateStandardSlantedLightSmall0, all.TempPlateStandardSlantedLightSmall5, all.TempPlateStandardSlantedRegularSmall0, all.TempPlateStandardSlantedRegularSmall5, all.TempPlateStandardSlantedBoldSmall0,
                        all.TempPlateStandardSlantedBoldSmall5, all.TempPlateStandardSlantedLightMedium0, all.TempPlateStandardSlantedLightMedium5, all.TempPlateStandardSlantedRegularMedium0, all.TempPlateStandardSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.TempPlateStandardSlantedBoldMedium0, all.TempPlateStandardSlantedBoldMedium5, all.TempPlateStandardSlantedLightLarge0, all.TempPlateStandardSlantedLightLarge5, all.TempPlateStandardSlantedRegularLarge0,
                        all.TempPlateStandardSlantedRegularLarge5, all.TempPlateStandardSlantedBoldLarge0, all.TempPlateStandardSlantedBoldLarge5, all.TempPlateStandardUprightLightSmall0, all.TempPlateStandardUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.TempPlateStandardUprightRegularSmall0, all.TempPlateStandardUprightRegularSmall5, all.TempPlateStandardUprightBoldSmall0, all.TempPlateStandardUprightBoldSmall5, all.TempPlateStandardUprightLightMedium0,
                        all.TempPlateStandardUprightLightMedium5, all.TempPlateStandardUprightRegularMedium0, all.TempPlateStandardUprightRegularMedium5, all.TempPlateStandardUprightBoldMedium0, all.TempPlateStandardUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.TempPlateStandardUprightLightLarge0, all.TempPlateStandardUprightLightLarge5, all.TempPlateStandardUprightRegularLarge0, all.TempPlateStandardUprightRegularLarge5, all.TempPlateStandardUprightBoldLarge0,
                        all.TempPlateStandardUprightBoldLarge5, all.TempPlateChamferSlantedLightSmall0, all.TempPlateChamferSlantedLightSmall5, all.TempPlateChamferSlantedRegularSmall0, all.TempPlateChamferSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.TempPlateChamferSlantedBoldSmall0, all.TempPlateChamferSlantedBoldSmall5, all.TempPlateChamferSlantedLightMedium0, all.TempPlateChamferSlantedLightMedium5, all.TempPlateChamferSlantedRegularMedium0,
                        all.TempPlateChamferSlantedRegularMedium5, all.TempPlateChamferSlantedBoldMedium0, all.TempPlateChamferSlantedBoldMedium5, all.TempPlateChamferSlantedLightLarge0, all.TempPlateChamferSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.TempPlateChamferSlantedRegularLarge0, all.TempPlateChamferSlantedRegularLarge5, all.TempPlateChamferSlantedBoldLarge0, all.TempPlateChamferSlantedBoldLarge5, all.TempPlateChamferUprightLightSmall0,
                        all.TempPlateChamferUprightLightSmall5, all.TempPlateChamferUprightRegularSmall0, all.TempPlateChamferUprightRegularSmall5, all.TempPlateChamferUprightBoldSmall0, all.TempPlateChamferUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.TempPlateChamferUprightLightMedium0, all.TempPlateChamferUprightLightMedium5, all.TempPlateChamferUprightRegularMedium0, all.TempPlateChamferUprightRegularMedium5, all.TempPlateChamferUprightBoldMedium0,
                        all.TempPlateChamferUprightBoldMedium5, all.TempPlateChamferUprightLightLarge0, all.TempPlateChamferUprightLightLarge5, all.TempPlateChamferUprightRegularLarge0, all.TempPlateChamferUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.TempPlateChamferUprightBoldLarge0, all.TempPlateChamferUprightBoldLarge5, all.TempPlatePixelSlantedLightSmall0, all.TempPlatePixelSlantedLightSmall5, all.TempPlatePixelSlantedRegularSmall0,
                        all.TempPlatePixelSlantedRegularSmall5, all.TempPlatePixelSlantedBoldSmall0, all.TempPlatePixelSlantedBoldSmall5, all.TempPlatePixelSlantedLightMedium0, all.TempPlatePixelSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.TempPlatePixelSlantedRegularMedium0, all.TempPlatePixelSlantedRegularMedium5, all.TempPlatePixelSlantedBoldMedium0, all.TempPlatePixelSlantedBoldMedium5, all.TempPlatePixelSlantedLightLarge0,
                        all.TempPlatePixelSlantedLightLarge5, all.TempPlatePixelSlantedRegularLarge0, all.TempPlatePixelSlantedRegularLarge5, all.TempPlatePixelSlantedBoldLarge0, all.TempPlatePixelSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.TempPlatePixelUprightLightSmall0, all.TempPlatePixelUprightLightSmall5, all.TempPlatePixelUprightRegularSmall0, all.TempPlatePixelUprightRegularSmall5, all.TempPlatePixelUprightBoldSmall0,
                        all.TempPlatePixelUprightBoldSmall5, all.TempPlatePixelUprightLightMedium0, all.TempPlatePixelUprightLightMedium5, all.TempPlatePixelUprightRegularMedium0, all.TempPlatePixelUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.TempPlatePixelUprightBoldMedium0, all.TempPlatePixelUprightBoldMedium5, all.TempPlatePixelUprightLightLarge0, all.TempPlatePixelUprightLightLarge5, all.TempPlatePixelUprightRegularLarge0,
                        all.TempPlatePixelUprightRegularLarge5, all.TempPlatePixelUprightBoldLarge0, all.TempPlatePixelUprightBoldLarge5, all.TempPlateInlineSlantedLightSmall0, all.TempPlateInlineSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.TempPlateInlineSlantedRegularSmall0, all.TempPlateInlineSlantedRegularSmall5, all.TempPlateInlineSlantedBoldSmall0, all.TempPlateInlineSlantedBoldSmall5, all.TempPlateInlineSlantedLightMedium0,
                        all.TempPlateInlineSlantedLightMedium5, all.TempPlateInlineSlantedRegularMedium0, all.TempPlateInlineSlantedRegularMedium5, all.TempPlateInlineSlantedBoldMedium0, all.TempPlateInlineSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.TempPlateInlineSlantedLightLarge0, all.TempPlateInlineSlantedLightLarge5, all.TempPlateInlineSlantedRegularLarge0, all.TempPlateInlineSlantedRegularLarge5, all.TempPlateInlineSlantedBoldLarge0,
                        all.TempPlateInlineSlantedBoldLarge5, all.TempPlateInlineUprightLightSmall0, all.TempPlateInlineUprightLightSmall5, all.TempPlateInlineUprightRegularSmall0, all.TempPlateInlineUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.TempPlateInlineUprightBoldSmall0, all.TempPlateInlineUprightBoldSmall5, all.TempPlateInlineUprightLightMedium0, all.TempPlateInlineUprightLightMedium5, all.TempPlateInlineUprightRegularMedium0,
                        all.TempPlateInlineUprightRegularMedium5, all.TempPlateInlineUprightBoldMedium0, all.TempPlateInlineUprightBoldMedium5, all.TempPlateInlineUprightLightLarge0, all.TempPlateInlineUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.TempPlateInlineUprightRegularLarge0, all.TempPlateInlineUprightRegularLarge5, all.TempPlateInlineUprightBoldLarge0, all.TempPlateInlineUprightBoldLarge5, all.TempPlateShadowSlantedLightSmall0,
                        all.TempPlateShadowSlantedLightSmall5, all.TempPlateShadowSlantedRegularSmall0, all.TempPlateShadowSlantedRegularSmall5, all.TempPlateShadowSlantedBoldSmall0, all.TempPlateShadowSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.TempPlateShadowSlantedLightMedium0, all.TempPlateShadowSlantedLightMedium5, all.TempPlateShadowSlantedRegularMedium0, all.TempPlateShadowSlantedRegularMedium5, all.TempPlateShadowSlantedBoldMedium0,
                        all.TempPlateShadowSlantedBoldMedium5, all.TempPlateShadowSlantedLightLarge0, all.TempPlateShadowSlantedLightLarge5, all.TempPlateShadowSlantedRegularLarge0, all.TempPlateShadowSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.TempPlateShadowSlantedBoldLarge0, all.TempPlateShadowSlantedBoldLarge5, all.TempPlateShadowUprightLightSmall0, all.TempPlateShadowUprightLightSmall5, all.TempPlateShadowUprightRegularSmall0,
                        all.TempPlateShadowUprightRegularSmall5, all.TempPlateShadowUprightBoldSmall0, all.TempPlateShadowUprightBoldSmall5, all.TempPlateShadowUprightLightMedium0, all.TempPlateShadowUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.TempPlateShadowUprightRegularMedium0, all.TempPlateShadowUprightRegularMedium5, all.TempPlateShadowUprightBoldMedium0, all.TempPlateShadowUprightBoldMedium5, all.TempPlateShadowUprightLightLarge0,
                        all.TempPlateShadowUprightLightLarge5, all.TempPlateShadowUprightRegularLarge0, all.TempPlateShadowUprightRegularLarge5, all.TempPlateShadowUprightBoldLarge0, all.TempPlateShadowUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.TempPlateHalftoneSlantedLightSmall0, all.TempPlateHalftoneSlantedLightSmall5, all.TempPlateHalftoneSlantedRegularSmall0, all.TempPlateHalftoneSlantedRegularSmall5, all.TempPlateHalftoneSlantedBoldSmall0,
                        all.TempPlateHalftoneSlantedBoldSmall5, all.TempPlateHalftoneSlantedLightMedium0, all.TempPlateHalftoneSlantedLightMedium5, all.TempPlateHalftoneSlantedRegularMedium0, all.TempPlateHalftoneSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.TempPlateHalftoneSlantedBoldMedium0, all.TempPlateHalftoneSlantedBoldMedium5, all.TempPlateHalftoneSlantedLightLarge0, all.TempPlateHalftoneSlantedLightLarge5, all.TempPlateHalftoneSlantedRegularLarge0,
                        all.TempPlateHalftoneSlantedRegularLarge5, all.TempPlateHalftoneSlantedBoldLarge0, all.TempPlateHalftoneSlantedBoldLarge5, all.TempPlateHalftoneUprightLightSmall0, all.TempPlateHalftoneUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.TempPlateHalftoneUprightRegularSmall0, all.TempPlateHalftoneUprightRegularSmall5, all.TempPlateHalftoneUprightBoldSmall0, all.TempPlateHalftoneUprightBoldSmall5, all.TempPlateHalftoneUprightLightMedium0,
                        all.TempPlateHalftoneUprightLightMedium5, all.TempPlateHalftoneUprightRegularMedium0, all.TempPlateHalftoneUprightRegularMedium5, all.TempPlateHalftoneUprightBoldMedium0, all.TempPlateHalftoneUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.TempPlateHalftoneUprightLightLarge0, all.TempPlateHalftoneUprightLightLarge5, all.TempPlateHalftoneUprightRegularLarge0, all.TempPlateHalftoneUprightRegularLarge5, all.TempPlateHalftoneUprightBoldLarge0,
                        all.TempPlateHalftoneUprightBoldLarge5, all.TempPlateNagareSlantedLightSmall0, all.TempPlateNagareSlantedLightSmall5, all.TempPlateNagareSlantedRegularSmall0, all.TempPlateNagareSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.TempPlateNagareSlantedBoldSmall0, all.TempPlateNagareSlantedBoldSmall5, all.TempPlateNagareSlantedLightMedium0, all.TempPlateNagareSlantedLightMedium5, all.TempPlateNagareSlantedRegularMedium0,
                        all.TempPlateNagareSlantedRegularMedium5, all.TempPlateNagareSlantedBoldMedium0, all.TempPlateNagareSlantedBoldMedium5, all.TempPlateNagareSlantedLightLarge0, all.TempPlateNagareSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            default:
                return ([all.TempPlateNagareSlantedRegularLarge0, all.TempPlateNagareSlantedRegularLarge5, all.TempPlateNagareSlantedBoldLarge0, all.TempPlateNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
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
        [0x8AC400, 0xD6F000, 0xFBFF45],
        [0x1E9BFF, 0x7FD4FF, 0xFFFFFF],
        [0x00B8C4, 0x2FE6A6, 0xEAFF4D],
        [0xFF2F6E, 0xFF6A4A, 0xFFC21F],
        [0x5B4BE0, 0xFF6F7D, 0xFFC65C],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;
}
