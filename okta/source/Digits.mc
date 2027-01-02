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
        [0x5B4BE0, 0xFF6F7D, 0xFFC65C],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;
}
