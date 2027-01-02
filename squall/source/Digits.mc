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
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.MinutePlateStandardSlantedLightSmall0, all.MinutePlateStandardSlantedLightSmall5, all.MinuteLineStandardSlantedLightSmall0, all.MinuteLineStandardSlantedLightSmall5, all.MinutePlateStandardSlantedRegularSmall0,
                        all.MinutePlateStandardSlantedRegularSmall5, all.MinuteLineStandardSlantedRegularSmall0, all.MinuteLineStandardSlantedRegularSmall5, all.MinutePlateStandardSlantedBoldSmall0, all.MinutePlateStandardSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.MinuteLineStandardSlantedBoldSmall0, all.MinuteLineStandardSlantedBoldSmall5, all.MinutePlateStandardSlantedLightMedium0, all.MinutePlateStandardSlantedLightMedium5, all.MinuteLineStandardSlantedLightMedium0,
                        all.MinuteLineStandardSlantedLightMedium5, all.MinutePlateStandardSlantedRegularMedium0, all.MinutePlateStandardSlantedRegularMedium5, all.MinuteLineStandardSlantedRegularMedium0, all.MinuteLineStandardSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.MinutePlateStandardSlantedBoldMedium0, all.MinutePlateStandardSlantedBoldMedium5, all.MinuteLineStandardSlantedBoldMedium0, all.MinuteLineStandardSlantedBoldMedium5, all.MinutePlateStandardSlantedLightLarge0,
                        all.MinutePlateStandardSlantedLightLarge5, all.MinuteLineStandardSlantedLightLarge0, all.MinuteLineStandardSlantedLightLarge5, all.MinutePlateStandardSlantedRegularLarge0, all.MinutePlateStandardSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.MinuteLineStandardSlantedRegularLarge0, all.MinuteLineStandardSlantedRegularLarge5, all.MinutePlateStandardSlantedBoldLarge0, all.MinutePlateStandardSlantedBoldLarge5, all.MinuteLineStandardSlantedBoldLarge0,
                        all.MinuteLineStandardSlantedBoldLarge5, all.MinutePlateStandardUprightLightSmall0, all.MinutePlateStandardUprightLightSmall5, all.MinuteLineStandardUprightLightSmall0, all.MinuteLineStandardUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.MinutePlateStandardUprightRegularSmall0, all.MinutePlateStandardUprightRegularSmall5, all.MinuteLineStandardUprightRegularSmall0, all.MinuteLineStandardUprightRegularSmall5, all.MinutePlateStandardUprightBoldSmall0,
                        all.MinutePlateStandardUprightBoldSmall5, all.MinuteLineStandardUprightBoldSmall0, all.MinuteLineStandardUprightBoldSmall5, all.MinutePlateStandardUprightLightMedium0, all.MinutePlateStandardUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.MinuteLineStandardUprightLightMedium0, all.MinuteLineStandardUprightLightMedium5, all.MinutePlateStandardUprightRegularMedium0, all.MinutePlateStandardUprightRegularMedium5, all.MinuteLineStandardUprightRegularMedium0,
                        all.MinuteLineStandardUprightRegularMedium5, all.MinutePlateStandardUprightBoldMedium0, all.MinutePlateStandardUprightBoldMedium5, all.MinuteLineStandardUprightBoldMedium0, all.MinuteLineStandardUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.MinutePlateStandardUprightLightLarge0, all.MinutePlateStandardUprightLightLarge5, all.MinuteLineStandardUprightLightLarge0, all.MinuteLineStandardUprightLightLarge5, all.MinutePlateStandardUprightRegularLarge0,
                        all.MinutePlateStandardUprightRegularLarge5, all.MinuteLineStandardUprightRegularLarge0, all.MinuteLineStandardUprightRegularLarge5, all.MinutePlateStandardUprightBoldLarge0, all.MinutePlateStandardUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.MinuteLineStandardUprightBoldLarge0, all.MinuteLineStandardUprightBoldLarge5, all.MinutePlateChamferSlantedLightSmall0, all.MinutePlateChamferSlantedLightSmall5, all.MinuteLineChamferSlantedLightSmall0,
                        all.MinuteLineChamferSlantedLightSmall5, all.MinutePlateChamferSlantedRegularSmall0, all.MinutePlateChamferSlantedRegularSmall5, all.MinuteLineChamferSlantedRegularSmall0, all.MinuteLineChamferSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.MinutePlateChamferSlantedBoldSmall0, all.MinutePlateChamferSlantedBoldSmall5, all.MinuteLineChamferSlantedBoldSmall0, all.MinuteLineChamferSlantedBoldSmall5, all.MinutePlateChamferSlantedLightMedium0,
                        all.MinutePlateChamferSlantedLightMedium5, all.MinuteLineChamferSlantedLightMedium0, all.MinuteLineChamferSlantedLightMedium5, all.MinutePlateChamferSlantedRegularMedium0, all.MinutePlateChamferSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.MinuteLineChamferSlantedRegularMedium0, all.MinuteLineChamferSlantedRegularMedium5, all.MinutePlateChamferSlantedBoldMedium0, all.MinutePlateChamferSlantedBoldMedium5, all.MinuteLineChamferSlantedBoldMedium0,
                        all.MinuteLineChamferSlantedBoldMedium5, all.MinutePlateChamferSlantedLightLarge0, all.MinutePlateChamferSlantedLightLarge5, all.MinuteLineChamferSlantedLightLarge0, all.MinuteLineChamferSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.MinutePlateChamferSlantedRegularLarge0, all.MinutePlateChamferSlantedRegularLarge5, all.MinuteLineChamferSlantedRegularLarge0, all.MinuteLineChamferSlantedRegularLarge5, all.MinutePlateChamferSlantedBoldLarge0,
                        all.MinutePlateChamferSlantedBoldLarge5, all.MinuteLineChamferSlantedBoldLarge0, all.MinuteLineChamferSlantedBoldLarge5, all.MinutePlateChamferUprightLightSmall0, all.MinutePlateChamferUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.MinuteLineChamferUprightLightSmall0, all.MinuteLineChamferUprightLightSmall5, all.MinutePlateChamferUprightRegularSmall0, all.MinutePlateChamferUprightRegularSmall5, all.MinuteLineChamferUprightRegularSmall0,
                        all.MinuteLineChamferUprightRegularSmall5, all.MinutePlateChamferUprightBoldSmall0, all.MinutePlateChamferUprightBoldSmall5, all.MinuteLineChamferUprightBoldSmall0, all.MinuteLineChamferUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.MinutePlateChamferUprightLightMedium0, all.MinutePlateChamferUprightLightMedium5, all.MinuteLineChamferUprightLightMedium0, all.MinuteLineChamferUprightLightMedium5, all.MinutePlateChamferUprightRegularMedium0,
                        all.MinutePlateChamferUprightRegularMedium5, all.MinuteLineChamferUprightRegularMedium0, all.MinuteLineChamferUprightRegularMedium5, all.MinutePlateChamferUprightBoldMedium0, all.MinutePlateChamferUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.MinuteLineChamferUprightBoldMedium0, all.MinuteLineChamferUprightBoldMedium5, all.MinutePlateChamferUprightLightLarge0, all.MinutePlateChamferUprightLightLarge5, all.MinuteLineChamferUprightLightLarge0,
                        all.MinuteLineChamferUprightLightLarge5, all.MinutePlateChamferUprightRegularLarge0, all.MinutePlateChamferUprightRegularLarge5, all.MinuteLineChamferUprightRegularLarge0, all.MinuteLineChamferUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.MinutePlateChamferUprightBoldLarge0, all.MinutePlateChamferUprightBoldLarge5, all.MinuteLineChamferUprightBoldLarge0, all.MinuteLineChamferUprightBoldLarge5, all.MinutePlatePixelSlantedLightSmall0,
                        all.MinutePlatePixelSlantedLightSmall5, all.MinuteLinePixelSlantedLightSmall0, all.MinuteLinePixelSlantedLightSmall5, all.MinutePlatePixelSlantedRegularSmall0, all.MinutePlatePixelSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.MinuteLinePixelSlantedRegularSmall0, all.MinuteLinePixelSlantedRegularSmall5, all.MinutePlatePixelSlantedBoldSmall0, all.MinutePlatePixelSlantedBoldSmall5, all.MinuteLinePixelSlantedBoldSmall0,
                        all.MinuteLinePixelSlantedBoldSmall5, all.MinutePlatePixelSlantedLightMedium0, all.MinutePlatePixelSlantedLightMedium5, all.MinuteLinePixelSlantedLightMedium0, all.MinuteLinePixelSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.MinutePlatePixelSlantedRegularMedium0, all.MinutePlatePixelSlantedRegularMedium5, all.MinuteLinePixelSlantedRegularMedium0, all.MinuteLinePixelSlantedRegularMedium5, all.MinutePlatePixelSlantedBoldMedium0,
                        all.MinutePlatePixelSlantedBoldMedium5, all.MinuteLinePixelSlantedBoldMedium0, all.MinuteLinePixelSlantedBoldMedium5, all.MinutePlatePixelSlantedLightLarge0, all.MinutePlatePixelSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.MinuteLinePixelSlantedLightLarge0, all.MinuteLinePixelSlantedLightLarge5, all.MinutePlatePixelSlantedRegularLarge0, all.MinutePlatePixelSlantedRegularLarge5, all.MinuteLinePixelSlantedRegularLarge0,
                        all.MinuteLinePixelSlantedRegularLarge5, all.MinutePlatePixelSlantedBoldLarge0, all.MinutePlatePixelSlantedBoldLarge5, all.MinuteLinePixelSlantedBoldLarge0, all.MinuteLinePixelSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.MinutePlatePixelUprightLightSmall0, all.MinutePlatePixelUprightLightSmall5, all.MinuteLinePixelUprightLightSmall0, all.MinuteLinePixelUprightLightSmall5, all.MinutePlatePixelUprightRegularSmall0,
                        all.MinutePlatePixelUprightRegularSmall5, all.MinuteLinePixelUprightRegularSmall0, all.MinuteLinePixelUprightRegularSmall5, all.MinutePlatePixelUprightBoldSmall0, all.MinutePlatePixelUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.MinuteLinePixelUprightBoldSmall0, all.MinuteLinePixelUprightBoldSmall5, all.MinutePlatePixelUprightLightMedium0, all.MinutePlatePixelUprightLightMedium5, all.MinuteLinePixelUprightLightMedium0,
                        all.MinuteLinePixelUprightLightMedium5, all.MinutePlatePixelUprightRegularMedium0, all.MinutePlatePixelUprightRegularMedium5, all.MinuteLinePixelUprightRegularMedium0, all.MinuteLinePixelUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.MinutePlatePixelUprightBoldMedium0, all.MinutePlatePixelUprightBoldMedium5, all.MinuteLinePixelUprightBoldMedium0, all.MinuteLinePixelUprightBoldMedium5, all.MinutePlatePixelUprightLightLarge0,
                        all.MinutePlatePixelUprightLightLarge5, all.MinuteLinePixelUprightLightLarge0, all.MinuteLinePixelUprightLightLarge5, all.MinutePlatePixelUprightRegularLarge0, all.MinutePlatePixelUprightRegularLarge5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.MinuteLinePixelUprightRegularLarge0, all.MinuteLinePixelUprightRegularLarge5, all.MinutePlatePixelUprightBoldLarge0, all.MinutePlatePixelUprightBoldLarge5, all.MinuteLinePixelUprightBoldLarge0,
                        all.MinuteLinePixelUprightBoldLarge5, all.MinutePlateInlineSlantedLightSmall0, all.MinutePlateInlineSlantedLightSmall5, all.MinuteLineInlineSlantedLightSmall0, all.MinuteLineInlineSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.MinutePlateInlineSlantedRegularSmall0, all.MinutePlateInlineSlantedRegularSmall5, all.MinuteLineInlineSlantedRegularSmall0, all.MinuteLineInlineSlantedRegularSmall5, all.MinutePlateInlineSlantedBoldSmall0,
                        all.MinutePlateInlineSlantedBoldSmall5, all.MinuteLineInlineSlantedBoldSmall0, all.MinuteLineInlineSlantedBoldSmall5, all.MinutePlateInlineSlantedLightMedium0, all.MinutePlateInlineSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 23:
                return ([all.MinuteLineInlineSlantedLightMedium0, all.MinuteLineInlineSlantedLightMedium5, all.MinutePlateInlineSlantedRegularMedium0, all.MinutePlateInlineSlantedRegularMedium5, all.MinuteLineInlineSlantedRegularMedium0,
                        all.MinuteLineInlineSlantedRegularMedium5, all.MinutePlateInlineSlantedBoldMedium0, all.MinutePlateInlineSlantedBoldMedium5, all.MinuteLineInlineSlantedBoldMedium0, all.MinuteLineInlineSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 24:
                return ([all.MinutePlateInlineSlantedLightLarge0, all.MinutePlateInlineSlantedLightLarge5, all.MinuteLineInlineSlantedLightLarge0, all.MinuteLineInlineSlantedLightLarge5, all.MinutePlateInlineSlantedRegularLarge0,
                        all.MinutePlateInlineSlantedRegularLarge5, all.MinuteLineInlineSlantedRegularLarge0, all.MinuteLineInlineSlantedRegularLarge5, all.MinutePlateInlineSlantedBoldLarge0, all.MinutePlateInlineSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
            case 25:
                return ([all.MinuteLineInlineSlantedBoldLarge0, all.MinuteLineInlineSlantedBoldLarge5, all.MinutePlateInlineUprightLightSmall0, all.MinutePlateInlineUprightLightSmall5, all.MinuteLineInlineUprightLightSmall0,
                        all.MinuteLineInlineUprightLightSmall5, all.MinutePlateInlineUprightRegularSmall0, all.MinutePlateInlineUprightRegularSmall5, all.MinuteLineInlineUprightRegularSmall0, all.MinuteLineInlineUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 26:
                return ([all.MinutePlateInlineUprightBoldSmall0, all.MinutePlateInlineUprightBoldSmall5, all.MinuteLineInlineUprightBoldSmall0, all.MinuteLineInlineUprightBoldSmall5, all.MinutePlateInlineUprightLightMedium0,
                        all.MinutePlateInlineUprightLightMedium5, all.MinuteLineInlineUprightLightMedium0, all.MinuteLineInlineUprightLightMedium5, all.MinutePlateInlineUprightRegularMedium0, all.MinutePlateInlineUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 27:
                return ([all.MinuteLineInlineUprightRegularMedium0, all.MinuteLineInlineUprightRegularMedium5, all.MinutePlateInlineUprightBoldMedium0, all.MinutePlateInlineUprightBoldMedium5, all.MinuteLineInlineUprightBoldMedium0,
                        all.MinuteLineInlineUprightBoldMedium5, all.MinutePlateInlineUprightLightLarge0, all.MinutePlateInlineUprightLightLarge5, all.MinuteLineInlineUprightLightLarge0, all.MinuteLineInlineUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([all.MinutePlateInlineUprightRegularLarge0, all.MinutePlateInlineUprightRegularLarge5, all.MinuteLineInlineUprightRegularLarge0, all.MinuteLineInlineUprightRegularLarge5, all.MinutePlateInlineUprightBoldLarge0,
                        all.MinutePlateInlineUprightBoldLarge5, all.MinuteLineInlineUprightBoldLarge0, all.MinuteLineInlineUprightBoldLarge5, all.MinutePlateShadowSlantedLightSmall0, all.MinutePlateShadowSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 29:
                return ([all.MinuteLineShadowSlantedLightSmall0, all.MinuteLineShadowSlantedLightSmall5, all.MinutePlateShadowSlantedRegularSmall0, all.MinutePlateShadowSlantedRegularSmall5, all.MinuteLineShadowSlantedRegularSmall0,
                        all.MinuteLineShadowSlantedRegularSmall5, all.MinutePlateShadowSlantedBoldSmall0, all.MinutePlateShadowSlantedBoldSmall5, all.MinuteLineShadowSlantedBoldSmall0, all.MinuteLineShadowSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 30:
                return ([all.MinutePlateShadowSlantedLightMedium0, all.MinutePlateShadowSlantedLightMedium5, all.MinuteLineShadowSlantedLightMedium0, all.MinuteLineShadowSlantedLightMedium5, all.MinutePlateShadowSlantedRegularMedium0,
                        all.MinutePlateShadowSlantedRegularMedium5, all.MinuteLineShadowSlantedRegularMedium0, all.MinuteLineShadowSlantedRegularMedium5, all.MinutePlateShadowSlantedBoldMedium0, all.MinutePlateShadowSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 31:
                return ([all.MinuteLineShadowSlantedBoldMedium0, all.MinuteLineShadowSlantedBoldMedium5, all.MinutePlateShadowSlantedLightLarge0, all.MinutePlateShadowSlantedLightLarge5, all.MinuteLineShadowSlantedLightLarge0,
                        all.MinuteLineShadowSlantedLightLarge5, all.MinutePlateShadowSlantedRegularLarge0, all.MinutePlateShadowSlantedRegularLarge5, all.MinuteLineShadowSlantedRegularLarge0, all.MinuteLineShadowSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 32:
                return ([all.MinutePlateShadowSlantedBoldLarge0, all.MinutePlateShadowSlantedBoldLarge5, all.MinuteLineShadowSlantedBoldLarge0, all.MinuteLineShadowSlantedBoldLarge5, all.MinutePlateShadowUprightLightSmall0,
                        all.MinutePlateShadowUprightLightSmall5, all.MinuteLineShadowUprightLightSmall0, all.MinuteLineShadowUprightLightSmall5, all.MinutePlateShadowUprightRegularSmall0, all.MinutePlateShadowUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 33:
                return ([all.MinuteLineShadowUprightRegularSmall0, all.MinuteLineShadowUprightRegularSmall5, all.MinutePlateShadowUprightBoldSmall0, all.MinutePlateShadowUprightBoldSmall5, all.MinuteLineShadowUprightBoldSmall0,
                        all.MinuteLineShadowUprightBoldSmall5, all.MinutePlateShadowUprightLightMedium0, all.MinutePlateShadowUprightLightMedium5, all.MinuteLineShadowUprightLightMedium0, all.MinuteLineShadowUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 34:
                return ([all.MinutePlateShadowUprightRegularMedium0, all.MinutePlateShadowUprightRegularMedium5, all.MinuteLineShadowUprightRegularMedium0, all.MinuteLineShadowUprightRegularMedium5, all.MinutePlateShadowUprightBoldMedium0,
                        all.MinutePlateShadowUprightBoldMedium5, all.MinuteLineShadowUprightBoldMedium0, all.MinuteLineShadowUprightBoldMedium5, all.MinutePlateShadowUprightLightLarge0, all.MinutePlateShadowUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([all.MinuteLineShadowUprightLightLarge0, all.MinuteLineShadowUprightLightLarge5, all.MinutePlateShadowUprightRegularLarge0, all.MinutePlateShadowUprightRegularLarge5, all.MinuteLineShadowUprightRegularLarge0,
                        all.MinuteLineShadowUprightRegularLarge5, all.MinutePlateShadowUprightBoldLarge0, all.MinutePlateShadowUprightBoldLarge5, all.MinuteLineShadowUprightBoldLarge0, all.MinuteLineShadowUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 36:
                return ([all.MinutePlateHalftoneSlantedLightSmall0, all.MinutePlateHalftoneSlantedLightSmall5, all.MinuteLineHalftoneSlantedLightSmall0, all.MinuteLineHalftoneSlantedLightSmall5, all.MinutePlateHalftoneSlantedRegularSmall0,
                        all.MinutePlateHalftoneSlantedRegularSmall5, all.MinuteLineHalftoneSlantedRegularSmall0, all.MinuteLineHalftoneSlantedRegularSmall5, all.MinutePlateHalftoneSlantedBoldSmall0, all.MinutePlateHalftoneSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 37:
                return ([all.MinuteLineHalftoneSlantedBoldSmall0, all.MinuteLineHalftoneSlantedBoldSmall5, all.MinutePlateHalftoneSlantedLightMedium0, all.MinutePlateHalftoneSlantedLightMedium5, all.MinuteLineHalftoneSlantedLightMedium0,
                        all.MinuteLineHalftoneSlantedLightMedium5, all.MinutePlateHalftoneSlantedRegularMedium0, all.MinutePlateHalftoneSlantedRegularMedium5, all.MinuteLineHalftoneSlantedRegularMedium0, all.MinuteLineHalftoneSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 38:
                return ([all.MinutePlateHalftoneSlantedBoldMedium0, all.MinutePlateHalftoneSlantedBoldMedium5, all.MinuteLineHalftoneSlantedBoldMedium0, all.MinuteLineHalftoneSlantedBoldMedium5, all.MinutePlateHalftoneSlantedLightLarge0,
                        all.MinutePlateHalftoneSlantedLightLarge5, all.MinuteLineHalftoneSlantedLightLarge0, all.MinuteLineHalftoneSlantedLightLarge5, all.MinutePlateHalftoneSlantedRegularLarge0, all.MinutePlateHalftoneSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 39:
                return ([all.MinuteLineHalftoneSlantedRegularLarge0, all.MinuteLineHalftoneSlantedRegularLarge5, all.MinutePlateHalftoneSlantedBoldLarge0, all.MinutePlateHalftoneSlantedBoldLarge5, all.MinuteLineHalftoneSlantedBoldLarge0,
                        all.MinuteLineHalftoneSlantedBoldLarge5, all.MinutePlateHalftoneUprightLightSmall0, all.MinutePlateHalftoneUprightLightSmall5, all.MinuteLineHalftoneUprightLightSmall0, all.MinuteLineHalftoneUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 40:
                return ([all.MinutePlateHalftoneUprightRegularSmall0, all.MinutePlateHalftoneUprightRegularSmall5, all.MinuteLineHalftoneUprightRegularSmall0, all.MinuteLineHalftoneUprightRegularSmall5, all.MinutePlateHalftoneUprightBoldSmall0,
                        all.MinutePlateHalftoneUprightBoldSmall5, all.MinuteLineHalftoneUprightBoldSmall0, all.MinuteLineHalftoneUprightBoldSmall5, all.MinutePlateHalftoneUprightLightMedium0, all.MinutePlateHalftoneUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 41:
                return ([all.MinuteLineHalftoneUprightLightMedium0, all.MinuteLineHalftoneUprightLightMedium5, all.MinutePlateHalftoneUprightRegularMedium0, all.MinutePlateHalftoneUprightRegularMedium5, all.MinuteLineHalftoneUprightRegularMedium0,
                        all.MinuteLineHalftoneUprightRegularMedium5, all.MinutePlateHalftoneUprightBoldMedium0, all.MinutePlateHalftoneUprightBoldMedium5, all.MinuteLineHalftoneUprightBoldMedium0, all.MinuteLineHalftoneUprightBoldMedium5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([all.MinutePlateHalftoneUprightLightLarge0, all.MinutePlateHalftoneUprightLightLarge5, all.MinuteLineHalftoneUprightLightLarge0, all.MinuteLineHalftoneUprightLightLarge5, all.MinutePlateHalftoneUprightRegularLarge0,
                        all.MinutePlateHalftoneUprightRegularLarge5, all.MinuteLineHalftoneUprightRegularLarge0, all.MinuteLineHalftoneUprightRegularLarge5, all.MinutePlateHalftoneUprightBoldLarge0, all.MinutePlateHalftoneUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 43:
                return ([all.MinuteLineHalftoneUprightBoldLarge0, all.MinuteLineHalftoneUprightBoldLarge5, all.MinutePlateNagareSlantedLightSmall0, all.MinutePlateNagareSlantedLightSmall5, all.MinuteLineNagareSlantedLightSmall0,
                        all.MinuteLineNagareSlantedLightSmall5, all.MinutePlateNagareSlantedRegularSmall0, all.MinutePlateNagareSlantedRegularSmall5, all.MinuteLineNagareSlantedRegularSmall0, all.MinuteLineNagareSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 44:
                return ([all.MinutePlateNagareSlantedBoldSmall0, all.MinutePlateNagareSlantedBoldSmall5, all.MinuteLineNagareSlantedBoldSmall0, all.MinuteLineNagareSlantedBoldSmall5, all.MinutePlateNagareSlantedLightMedium0,
                        all.MinutePlateNagareSlantedLightMedium5, all.MinuteLineNagareSlantedLightMedium0, all.MinuteLineNagareSlantedLightMedium5, all.MinutePlateNagareSlantedRegularMedium0, all.MinutePlateNagareSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 45:
                return ([all.MinuteLineNagareSlantedRegularMedium0, all.MinuteLineNagareSlantedRegularMedium5, all.MinutePlateNagareSlantedBoldMedium0, all.MinutePlateNagareSlantedBoldMedium5, all.MinuteLineNagareSlantedBoldMedium0,
                        all.MinuteLineNagareSlantedBoldMedium5, all.MinutePlateNagareSlantedLightLarge0, all.MinutePlateNagareSlantedLightLarge5, all.MinuteLineNagareSlantedLightLarge0, all.MinuteLineNagareSlantedLightLarge5] as Array<ResourceId>)[i % 10];
            default:
                return ([all.MinutePlateNagareSlantedRegularLarge0, all.MinutePlateNagareSlantedRegularLarge5, all.MinuteLineNagareSlantedRegularLarge0, all.MinuteLineNagareSlantedRegularLarge5, all.MinutePlateNagareSlantedBoldLarge0,
                        all.MinutePlateNagareSlantedBoldLarge5, all.MinuteLineNagareSlantedBoldLarge0, all.MinuteLineNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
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
        [0x5B4BE0, 0xFF6F7D, 0xFFC65C],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;
}
