// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 選べる最後の数字の形。DigitSettings.Shape の番号
    const LAST_SHAPE = 6;

    // 数字の傾きを選べるか
    const HAS_SLANTS = false;

    // 選ぶ前の傾き
    const SLANT = DigitSettings.UPRIGHT;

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
                return ([all.PlateStandardUprightLightSmall0, all.PlateStandardUprightLightSmall2, all.PlateStandardUprightLightSmall4, all.PlateStandardUprightLightSmall6, all.PlateStandardUprightLightSmall8,
                        all.LineStandardUprightLightSmall0, all.LineStandardUprightLightSmall5, all.PlateStandardUprightRegularSmall0, all.PlateStandardUprightRegularSmall2, all.PlateStandardUprightRegularSmall4] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.PlateStandardUprightRegularSmall6, all.PlateStandardUprightRegularSmall8, all.LineStandardUprightRegularSmall0, all.LineStandardUprightRegularSmall5, all.PlateStandardUprightBoldSmall0,
                        all.PlateStandardUprightBoldSmall2, all.PlateStandardUprightBoldSmall4, all.PlateStandardUprightBoldSmall6, all.PlateStandardUprightBoldSmall8, all.LineStandardUprightBoldSmall0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.LineStandardUprightBoldSmall5, all.PlateStandardUprightLightMedium0, all.PlateStandardUprightLightMedium2, all.PlateStandardUprightLightMedium4, all.PlateStandardUprightLightMedium6,
                        all.PlateStandardUprightLightMedium8, all.LineStandardUprightLightMedium0, all.LineStandardUprightLightMedium5, all.PlateStandardUprightRegularMedium0, all.PlateStandardUprightRegularMedium2] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.PlateStandardUprightRegularMedium4, all.PlateStandardUprightRegularMedium6, all.PlateStandardUprightRegularMedium8, all.LineStandardUprightRegularMedium0, all.LineStandardUprightRegularMedium5,
                        all.PlateStandardUprightBoldMedium0, all.PlateStandardUprightBoldMedium2, all.PlateStandardUprightBoldMedium4, all.PlateStandardUprightBoldMedium6, all.PlateStandardUprightBoldMedium8] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.LineStandardUprightBoldMedium0, all.LineStandardUprightBoldMedium5, all.PlateStandardUprightLightLarge0, all.PlateStandardUprightLightLarge2, all.PlateStandardUprightLightLarge4,
                        all.PlateStandardUprightLightLarge6, all.PlateStandardUprightLightLarge8, all.LineStandardUprightLightLarge0, all.LineStandardUprightLightLarge5, all.PlateStandardUprightRegularLarge0] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.PlateStandardUprightRegularLarge2, all.PlateStandardUprightRegularLarge4, all.PlateStandardUprightRegularLarge6, all.PlateStandardUprightRegularLarge8, all.LineStandardUprightRegularLarge0,
                        all.LineStandardUprightRegularLarge5, all.PlateStandardUprightBoldLarge0, all.PlateStandardUprightBoldLarge2, all.PlateStandardUprightBoldLarge4, all.PlateStandardUprightBoldLarge6] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.PlateStandardUprightBoldLarge8, all.LineStandardUprightBoldLarge0, all.LineStandardUprightBoldLarge5, all.PlateChamferUprightLightSmall0, all.PlateChamferUprightLightSmall2,
                        all.PlateChamferUprightLightSmall4, all.PlateChamferUprightLightSmall6, all.PlateChamferUprightLightSmall8, all.LineChamferUprightLightSmall0, all.LineChamferUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.PlateChamferUprightRegularSmall0, all.PlateChamferUprightRegularSmall2, all.PlateChamferUprightRegularSmall4, all.PlateChamferUprightRegularSmall6, all.PlateChamferUprightRegularSmall8,
                        all.LineChamferUprightRegularSmall0, all.LineChamferUprightRegularSmall5, all.PlateChamferUprightBoldSmall0, all.PlateChamferUprightBoldSmall2, all.PlateChamferUprightBoldSmall4] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.PlateChamferUprightBoldSmall6, all.PlateChamferUprightBoldSmall8, all.LineChamferUprightBoldSmall0, all.LineChamferUprightBoldSmall5, all.PlateChamferUprightLightMedium0,
                        all.PlateChamferUprightLightMedium2, all.PlateChamferUprightLightMedium4, all.PlateChamferUprightLightMedium6, all.PlateChamferUprightLightMedium8, all.LineChamferUprightLightMedium0] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.LineChamferUprightLightMedium5, all.PlateChamferUprightRegularMedium0, all.PlateChamferUprightRegularMedium2, all.PlateChamferUprightRegularMedium4, all.PlateChamferUprightRegularMedium6,
                        all.PlateChamferUprightRegularMedium8, all.LineChamferUprightRegularMedium0, all.LineChamferUprightRegularMedium5, all.PlateChamferUprightBoldMedium0, all.PlateChamferUprightBoldMedium2] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.PlateChamferUprightBoldMedium4, all.PlateChamferUprightBoldMedium6, all.PlateChamferUprightBoldMedium8, all.LineChamferUprightBoldMedium0, all.LineChamferUprightBoldMedium5,
                        all.PlateChamferUprightLightLarge0, all.PlateChamferUprightLightLarge2, all.PlateChamferUprightLightLarge4, all.PlateChamferUprightLightLarge6, all.PlateChamferUprightLightLarge8] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.LineChamferUprightLightLarge0, all.LineChamferUprightLightLarge5, all.PlateChamferUprightRegularLarge0, all.PlateChamferUprightRegularLarge2, all.PlateChamferUprightRegularLarge4,
                        all.PlateChamferUprightRegularLarge6, all.PlateChamferUprightRegularLarge8, all.LineChamferUprightRegularLarge0, all.LineChamferUprightRegularLarge5, all.PlateChamferUprightBoldLarge0] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.PlateChamferUprightBoldLarge2, all.PlateChamferUprightBoldLarge4, all.PlateChamferUprightBoldLarge6, all.PlateChamferUprightBoldLarge8, all.LineChamferUprightBoldLarge0,
                        all.LineChamferUprightBoldLarge5, all.PlatePixelUprightLightSmall0, all.PlatePixelUprightLightSmall2, all.PlatePixelUprightLightSmall4, all.PlatePixelUprightLightSmall6] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.PlatePixelUprightLightSmall8, all.LinePixelUprightLightSmall0, all.LinePixelUprightLightSmall5, all.PlatePixelUprightRegularSmall0, all.PlatePixelUprightRegularSmall2,
                        all.PlatePixelUprightRegularSmall4, all.PlatePixelUprightRegularSmall6, all.PlatePixelUprightRegularSmall8, all.LinePixelUprightRegularSmall0, all.LinePixelUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.PlatePixelUprightBoldSmall0, all.PlatePixelUprightBoldSmall2, all.PlatePixelUprightBoldSmall4, all.PlatePixelUprightBoldSmall6, all.PlatePixelUprightBoldSmall8,
                        all.LinePixelUprightBoldSmall0, all.LinePixelUprightBoldSmall5, all.PlatePixelUprightLightMedium0, all.PlatePixelUprightLightMedium2, all.PlatePixelUprightLightMedium4] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.PlatePixelUprightLightMedium6, all.PlatePixelUprightLightMedium8, all.LinePixelUprightLightMedium0, all.LinePixelUprightLightMedium5, all.PlatePixelUprightRegularMedium0,
                        all.PlatePixelUprightRegularMedium2, all.PlatePixelUprightRegularMedium4, all.PlatePixelUprightRegularMedium6, all.PlatePixelUprightRegularMedium8, all.LinePixelUprightRegularMedium0] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.LinePixelUprightRegularMedium5, all.PlatePixelUprightBoldMedium0, all.PlatePixelUprightBoldMedium2, all.PlatePixelUprightBoldMedium4, all.PlatePixelUprightBoldMedium6,
                        all.PlatePixelUprightBoldMedium8, all.LinePixelUprightBoldMedium0, all.LinePixelUprightBoldMedium5, all.PlatePixelUprightLightLarge0, all.PlatePixelUprightLightLarge2] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.PlatePixelUprightLightLarge4, all.PlatePixelUprightLightLarge6, all.PlatePixelUprightLightLarge8, all.LinePixelUprightLightLarge0, all.LinePixelUprightLightLarge5,
                        all.PlatePixelUprightRegularLarge0, all.PlatePixelUprightRegularLarge2, all.PlatePixelUprightRegularLarge4, all.PlatePixelUprightRegularLarge6, all.PlatePixelUprightRegularLarge8] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.LinePixelUprightRegularLarge0, all.LinePixelUprightRegularLarge5, all.PlatePixelUprightBoldLarge0, all.PlatePixelUprightBoldLarge2, all.PlatePixelUprightBoldLarge4,
                        all.PlatePixelUprightBoldLarge6, all.PlatePixelUprightBoldLarge8, all.LinePixelUprightBoldLarge0, all.LinePixelUprightBoldLarge5, all.PlateInlineUprightLightSmall0] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.PlateInlineUprightLightSmall2, all.PlateInlineUprightLightSmall4, all.PlateInlineUprightLightSmall6, all.PlateInlineUprightLightSmall8, all.LineInlineUprightLightSmall0,
                        all.LineInlineUprightLightSmall5, all.PlateInlineUprightRegularSmall0, all.PlateInlineUprightRegularSmall2, all.PlateInlineUprightRegularSmall4, all.PlateInlineUprightRegularSmall6] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.PlateInlineUprightRegularSmall8, all.LineInlineUprightRegularSmall0, all.LineInlineUprightRegularSmall5, all.PlateInlineUprightBoldSmall0, all.PlateInlineUprightBoldSmall2,
                        all.PlateInlineUprightBoldSmall4, all.PlateInlineUprightBoldSmall6, all.PlateInlineUprightBoldSmall8, all.LineInlineUprightBoldSmall0, all.LineInlineUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.PlateInlineUprightLightMedium0, all.PlateInlineUprightLightMedium2, all.PlateInlineUprightLightMedium4, all.PlateInlineUprightLightMedium6, all.PlateInlineUprightLightMedium8,
                        all.LineInlineUprightLightMedium0, all.LineInlineUprightLightMedium5, all.PlateInlineUprightRegularMedium0, all.PlateInlineUprightRegularMedium2, all.PlateInlineUprightRegularMedium4] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.PlateInlineUprightRegularMedium6, all.PlateInlineUprightRegularMedium8, all.LineInlineUprightRegularMedium0, all.LineInlineUprightRegularMedium5, all.PlateInlineUprightBoldMedium0,
                        all.PlateInlineUprightBoldMedium2, all.PlateInlineUprightBoldMedium4, all.PlateInlineUprightBoldMedium6, all.PlateInlineUprightBoldMedium8, all.LineInlineUprightBoldMedium0] as Array<ResourceId>)[i % 10];
            case 23:
                return ([all.LineInlineUprightBoldMedium5, all.PlateInlineUprightLightLarge0, all.PlateInlineUprightLightLarge2, all.PlateInlineUprightLightLarge4, all.PlateInlineUprightLightLarge6,
                        all.PlateInlineUprightLightLarge8, all.LineInlineUprightLightLarge0, all.LineInlineUprightLightLarge5, all.PlateInlineUprightRegularLarge0, all.PlateInlineUprightRegularLarge2] as Array<ResourceId>)[i % 10];
            case 24:
                return ([all.PlateInlineUprightRegularLarge4, all.PlateInlineUprightRegularLarge6, all.PlateInlineUprightRegularLarge8, all.LineInlineUprightRegularLarge0, all.LineInlineUprightRegularLarge5,
                        all.PlateInlineUprightBoldLarge0, all.PlateInlineUprightBoldLarge2, all.PlateInlineUprightBoldLarge4, all.PlateInlineUprightBoldLarge6, all.PlateInlineUprightBoldLarge8] as Array<ResourceId>)[i % 10];
            case 25:
                return ([all.LineInlineUprightBoldLarge0, all.LineInlineUprightBoldLarge5, all.PlateShadowUprightLightSmall0, all.PlateShadowUprightLightSmall2, all.PlateShadowUprightLightSmall4,
                        all.PlateShadowUprightLightSmall6, all.PlateShadowUprightLightSmall8, all.LineShadowUprightLightSmall0, all.LineShadowUprightLightSmall5, all.PlateShadowUprightRegularSmall0] as Array<ResourceId>)[i % 10];
            case 26:
                return ([all.PlateShadowUprightRegularSmall2, all.PlateShadowUprightRegularSmall4, all.PlateShadowUprightRegularSmall6, all.PlateShadowUprightRegularSmall8, all.LineShadowUprightRegularSmall0,
                        all.LineShadowUprightRegularSmall5, all.PlateShadowUprightBoldSmall0, all.PlateShadowUprightBoldSmall2, all.PlateShadowUprightBoldSmall4, all.PlateShadowUprightBoldSmall6] as Array<ResourceId>)[i % 10];
            case 27:
                return ([all.PlateShadowUprightBoldSmall8, all.LineShadowUprightBoldSmall0, all.LineShadowUprightBoldSmall5, all.PlateShadowUprightLightMedium0, all.PlateShadowUprightLightMedium2,
                        all.PlateShadowUprightLightMedium4, all.PlateShadowUprightLightMedium6, all.PlateShadowUprightLightMedium8, all.LineShadowUprightLightMedium0, all.LineShadowUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([all.PlateShadowUprightRegularMedium0, all.PlateShadowUprightRegularMedium2, all.PlateShadowUprightRegularMedium4, all.PlateShadowUprightRegularMedium6, all.PlateShadowUprightRegularMedium8,
                        all.LineShadowUprightRegularMedium0, all.LineShadowUprightRegularMedium5, all.PlateShadowUprightBoldMedium0, all.PlateShadowUprightBoldMedium2, all.PlateShadowUprightBoldMedium4] as Array<ResourceId>)[i % 10];
            case 29:
                return ([all.PlateShadowUprightBoldMedium6, all.PlateShadowUprightBoldMedium8, all.LineShadowUprightBoldMedium0, all.LineShadowUprightBoldMedium5, all.PlateShadowUprightLightLarge0,
                        all.PlateShadowUprightLightLarge2, all.PlateShadowUprightLightLarge4, all.PlateShadowUprightLightLarge6, all.PlateShadowUprightLightLarge8, all.LineShadowUprightLightLarge0] as Array<ResourceId>)[i % 10];
            case 30:
                return ([all.LineShadowUprightLightLarge5, all.PlateShadowUprightRegularLarge0, all.PlateShadowUprightRegularLarge2, all.PlateShadowUprightRegularLarge4, all.PlateShadowUprightRegularLarge6,
                        all.PlateShadowUprightRegularLarge8, all.LineShadowUprightRegularLarge0, all.LineShadowUprightRegularLarge5, all.PlateShadowUprightBoldLarge0, all.PlateShadowUprightBoldLarge2] as Array<ResourceId>)[i % 10];
            case 31:
                return ([all.PlateShadowUprightBoldLarge4, all.PlateShadowUprightBoldLarge6, all.PlateShadowUprightBoldLarge8, all.LineShadowUprightBoldLarge0, all.LineShadowUprightBoldLarge5,
                        all.PlateHalftoneUprightLightSmall0, all.PlateHalftoneUprightLightSmall2, all.PlateHalftoneUprightLightSmall4, all.PlateHalftoneUprightLightSmall6, all.PlateHalftoneUprightLightSmall8] as Array<ResourceId>)[i % 10];
            case 32:
                return ([all.LineHalftoneUprightLightSmall0, all.LineHalftoneUprightLightSmall5, all.PlateHalftoneUprightRegularSmall0, all.PlateHalftoneUprightRegularSmall2, all.PlateHalftoneUprightRegularSmall4,
                        all.PlateHalftoneUprightRegularSmall6, all.PlateHalftoneUprightRegularSmall8, all.LineHalftoneUprightRegularSmall0, all.LineHalftoneUprightRegularSmall5, all.PlateHalftoneUprightBoldSmall0] as Array<ResourceId>)[i % 10];
            case 33:
                return ([all.PlateHalftoneUprightBoldSmall2, all.PlateHalftoneUprightBoldSmall4, all.PlateHalftoneUprightBoldSmall6, all.PlateHalftoneUprightBoldSmall8, all.LineHalftoneUprightBoldSmall0,
                        all.LineHalftoneUprightBoldSmall5, all.PlateHalftoneUprightLightMedium0, all.PlateHalftoneUprightLightMedium2, all.PlateHalftoneUprightLightMedium4, all.PlateHalftoneUprightLightMedium6] as Array<ResourceId>)[i % 10];
            case 34:
                return ([all.PlateHalftoneUprightLightMedium8, all.LineHalftoneUprightLightMedium0, all.LineHalftoneUprightLightMedium5, all.PlateHalftoneUprightRegularMedium0, all.PlateHalftoneUprightRegularMedium2,
                        all.PlateHalftoneUprightRegularMedium4, all.PlateHalftoneUprightRegularMedium6, all.PlateHalftoneUprightRegularMedium8, all.LineHalftoneUprightRegularMedium0, all.LineHalftoneUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([all.PlateHalftoneUprightBoldMedium0, all.PlateHalftoneUprightBoldMedium2, all.PlateHalftoneUprightBoldMedium4, all.PlateHalftoneUprightBoldMedium6, all.PlateHalftoneUprightBoldMedium8,
                        all.LineHalftoneUprightBoldMedium0, all.LineHalftoneUprightBoldMedium5, all.PlateHalftoneUprightLightLarge0, all.PlateHalftoneUprightLightLarge2, all.PlateHalftoneUprightLightLarge4] as Array<ResourceId>)[i % 10];
            case 36:
                return ([all.PlateHalftoneUprightLightLarge6, all.PlateHalftoneUprightLightLarge8, all.LineHalftoneUprightLightLarge0, all.LineHalftoneUprightLightLarge5, all.PlateHalftoneUprightRegularLarge0,
                        all.PlateHalftoneUprightRegularLarge2, all.PlateHalftoneUprightRegularLarge4, all.PlateHalftoneUprightRegularLarge6, all.PlateHalftoneUprightRegularLarge8, all.LineHalftoneUprightRegularLarge0] as Array<ResourceId>)[i % 10];
            case 37:
                return ([all.LineHalftoneUprightRegularLarge5, all.PlateHalftoneUprightBoldLarge0, all.PlateHalftoneUprightBoldLarge2, all.PlateHalftoneUprightBoldLarge4, all.PlateHalftoneUprightBoldLarge6,
                        all.PlateHalftoneUprightBoldLarge8, all.LineHalftoneUprightBoldLarge0, all.LineHalftoneUprightBoldLarge5, all.PlateNagareSlantedLightSmall0, all.PlateNagareSlantedLightSmall2] as Array<ResourceId>)[i % 10];
            case 38:
                return ([all.PlateNagareSlantedLightSmall4, all.PlateNagareSlantedLightSmall6, all.PlateNagareSlantedLightSmall8, all.LineNagareSlantedLightSmall0, all.LineNagareSlantedLightSmall5,
                        all.PlateNagareSlantedRegularSmall0, all.PlateNagareSlantedRegularSmall2, all.PlateNagareSlantedRegularSmall4, all.PlateNagareSlantedRegularSmall6, all.PlateNagareSlantedRegularSmall8] as Array<ResourceId>)[i % 10];
            case 39:
                return ([all.LineNagareSlantedRegularSmall0, all.LineNagareSlantedRegularSmall5, all.PlateNagareSlantedBoldSmall0, all.PlateNagareSlantedBoldSmall2, all.PlateNagareSlantedBoldSmall4,
                        all.PlateNagareSlantedBoldSmall6, all.PlateNagareSlantedBoldSmall8, all.LineNagareSlantedBoldSmall0, all.LineNagareSlantedBoldSmall5, all.PlateNagareSlantedLightMedium0] as Array<ResourceId>)[i % 10];
            case 40:
                return ([all.PlateNagareSlantedLightMedium2, all.PlateNagareSlantedLightMedium4, all.PlateNagareSlantedLightMedium6, all.PlateNagareSlantedLightMedium8, all.LineNagareSlantedLightMedium0,
                        all.LineNagareSlantedLightMedium5, all.PlateNagareSlantedRegularMedium0, all.PlateNagareSlantedRegularMedium2, all.PlateNagareSlantedRegularMedium4, all.PlateNagareSlantedRegularMedium6] as Array<ResourceId>)[i % 10];
            case 41:
                return ([all.PlateNagareSlantedRegularMedium8, all.LineNagareSlantedRegularMedium0, all.LineNagareSlantedRegularMedium5, all.PlateNagareSlantedBoldMedium0, all.PlateNagareSlantedBoldMedium2,
                        all.PlateNagareSlantedBoldMedium4, all.PlateNagareSlantedBoldMedium6, all.PlateNagareSlantedBoldMedium8, all.LineNagareSlantedBoldMedium0, all.LineNagareSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([all.PlateNagareSlantedLightLarge0, all.PlateNagareSlantedLightLarge2, all.PlateNagareSlantedLightLarge4, all.PlateNagareSlantedLightLarge6, all.PlateNagareSlantedLightLarge8,
                        all.LineNagareSlantedLightLarge0, all.LineNagareSlantedLightLarge5, all.PlateNagareSlantedRegularLarge0, all.PlateNagareSlantedRegularLarge2, all.PlateNagareSlantedRegularLarge4] as Array<ResourceId>)[i % 10];
            case 43:
                return ([all.PlateNagareSlantedRegularLarge6, all.PlateNagareSlantedRegularLarge8, all.LineNagareSlantedRegularLarge0, all.LineNagareSlantedRegularLarge5, all.PlateNagareSlantedBoldLarge0,
                        all.PlateNagareSlantedBoldLarge2, all.PlateNagareSlantedBoldLarge4, all.PlateNagareSlantedBoldLarge6, all.PlateNagareSlantedBoldLarge8, all.LineNagareSlantedBoldLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([all.LineNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
        }
    }

    // 1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function cells(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [77, 104, 121, 94, 192, 94, 121, 192, 192, 192] as Array<Number>;
            case 1: return [87, 119, 111, 79, 192, 79, 111, 192, 192, 192] as Array<Number>;
            case 2: return [100, 136, 98, 62, 192, 62, 98, 192, 192, 192] as Array<Number>;
            case 3: return [108, 106, 123, 98, 171, 95, 111, 189, 159, 186] as Array<Number>;
            case 4: return [122, 122, 112, 84, 167, 78, 99, 189, 154, 184] as Array<Number>;
            default: return [139, 137, 102, 69, 165, 64, 86, 188, 149, 183] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [121, 94, 148, 202] as Array<Number>;
            case 1: return [111, 79, 168, 232] as Array<Number>;
            case 2: return [98, 62, 194, 266] as Array<Number>;
            case 3: return [111, 95, 168, 200] as Array<Number>;
            case 4: return [99, 78, 190, 233] as Array<Number>;
            default: return [86, 64, 218, 261] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[127, 102, 136, 186]] as Array<Array<Number>>;
            case 1: return [[117, 88, 156, 214]] as Array<Array<Number>>;
            case 2: return [[105, 72, 180, 246]] as Array<Array<Number>>;
            case 3: return [[172, 100, 98, 23], [157, 123, 103, 24], [145, 147, 101, 23], [135, 170, 111, 24], [136, 194, 122, 24], [143, 218, 103, 23], [131, 241, 102, 24], [123, 265, 97, 24]] as Array<Array<Number>>;
            case 4: return [[168, 84, 112, 27], [152, 111, 116, 28], [137, 139, 114, 27], [125, 166, 129, 28], [127, 194, 140, 28], [136, 222, 117, 27], [121, 249, 117, 28], [112, 277, 109, 28]] as Array<Array<Number>>;
            default: return [[165, 70, 128, 31], [146, 101, 134, 31], [129, 132, 132, 31], [116, 163, 158, 31], [118, 194, 159, 31], [127, 225, 134, 31], [111, 256, 134, 31], [100, 287, 127, 32]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-151, 101, 299, 101, 299, 326, -151, 326] as Array<Number>;
            case 1: return [-141, 116, 309, 116, 309, 341, -141, 341] as Array<Number>;
            case 2: return [-128, 133, 322, 133, 322, 358, -128, 358] as Array<Number>;
            case 3: return [-141, 119, 309, 80, 309, 325, -141, 325] as Array<Number>;
            case 4: return [-129, 136, 321, 97, 321, 342, -129, 342] as Array<Number>;
            default: return [-116, 150, 334, 111, 334, 356, -116, 356] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [] as Array<Array<Number>>;
            case 1: return [] as Array<Array<Number>>;
            case 2: return [] as Array<Array<Number>>;
            case 3: return [[-141, 30, 309, -9, 309, -155, -141, -155], [-141, 209, 309, 169, 309, 385, -141, 385], [72, 3, 15, 106, -141, 119, -141, 22], [170, -5, 113, 97, 309, 80, 309, -17], [56, 102, -1, 205, -141, 217, -141, 119], [153, 94, 96, 196, 309, 177, 309, 80]] as Array<Array<Number>>;
            case 4: return [[-129, 33, 321, -7, 321, -138, -129, -138], [-129, 241, 321, 201, 321, 402, -129, 402], [82, 6, 17, 124, -129, 136, -129, 25], [191, -3, 126, 114, 321, 97, 321, -15], [65, 120, -1, 237, -129, 249, -129, 136], [174, 110, 109, 228, 321, 209, 321, 97]] as Array<Array<Number>>;
            default: return [[-116, 33, 334, -7, 334, -124, -116, -124], [-116, 268, 334, 229, 334, 416, -116, 416], [93, 6, 19, 138, -116, 150, -116, 25], [219, -5, 146, 127, 334, 111, 334, -15], [72, 134, -1, 266, -116, 276, -116, 150], [198, 123, 125, 255, 334, 237, 334, 111]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [112, 126, 142, 109, 121, 136] as Array<Number>;

    // 外周の絵の左上
    const RING_AT = [
        [99, 0],
        [195, 0],
        [40, 32],
        [284, 32],
        [4, 91],
        [349, 91],
        [40, 299],
        [284, 299],
        [99, 358],
        [195, 358],
    ] as Array<Array<Number>>;

    // 外周の絵。RING_AT の順
    function ring(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            default:
                return ([all.RingLeft0, all.RingRight0, all.RingLeft32, all.RingRight32, all.RingLeft91,
                        all.RingRight91, all.RingLeft299, all.RingRight299, all.RingLeft358, all.RingRight358] as Array<ResourceId>)[i % 10];
        }
    }

    // 波の絵の左上。xとyを3桁ずつ並べる
    const WAVE_AT = "023000035000113000151000192000035000047000132000171000203000047000062000151000192000214002062000077000171000204000225007077000094000192000217002235014094000113000207000229007246023113000132000222002241014255035132000151000237007252023264047151000171000251014262035272062171000192000265023272047279077192000210000277035281062285094210000228002288047288077290113228002246007293062293094294132246007263014297077297113297151263014279023300094300132299171279023294035302113302151300192263035279047300132300171299203246047263062297151297192297214228062246077293171293204294225210077228094288192288217290235192094210113277207281229285245171113192132265222272241279255151132171151251237262252272264132151151171237251252262264272113171132192222265241272255279094192113210207277229281246285077210094228192288217288235290062228077246171293204293225294047246062263151297192297214297035263047279132300171300203299023279035294113302151302192300014263023279094300132300171299007246014263077297113297151297002228007246062293094293132294000210002228047288077288113290000192000210035277062281094285000171000192023265047272077279000151000171014251035262062272000132000151007237023252047264000113000132002222014241035255000094000113000207007229023246000077000094000192002217014235000062000077000171000204007225000047000062000151000192002214000035000047000132000171000203000023000035000113000151000192000014000023000094000132000171000007000014000077000113002151000002000007000062000094007132000000000002000047002077014113000000000000000035007062023094000000000000002023014047035077000000000000007014023035047062000000000000014007035023062047000000000000023002047014077035000000000000035000062007094023000000002000047000077002113014002000007000062000094000132007007000014000077000113000151002014000023000094000132000171000";

    // 波の絵。分 * 5 + 重ねる順。最後は今の分の目盛り
    function wave(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.Wave0x0, all.Wave0x1, all.Wave0x2, all.Wave0x3, all.Wave0x4,
                        all.Wave1x0, all.Wave1x1, all.Wave1x2, all.Wave1x3, all.Wave1x4] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.Wave2x0, all.Wave2x1, all.Wave2x2, all.Wave2x3, all.Wave2x4,
                        all.Wave3x0, all.Wave3x1, all.Wave3x2, all.Wave3x3, all.Wave3x4] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.Wave4x0, all.Wave4x1, all.Wave4x2, all.Wave4x3, all.Wave4x4,
                        all.Wave5x0, all.Wave5x1, all.Wave5x2, all.Wave5x3, all.Wave5x4] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.Wave6x0, all.Wave6x1, all.Wave6x2, all.Wave6x3, all.Wave6x4,
                        all.Wave7x0, all.Wave7x1, all.Wave7x2, all.Wave7x3, all.Wave7x4] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.Wave8x0, all.Wave8x1, all.Wave8x2, all.Wave8x3, all.Wave8x4,
                        all.Wave9x0, all.Wave9x1, all.Wave9x2, all.Wave9x3, all.Wave9x4] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.Wave10x0, all.Wave10x1, all.Wave10x2, all.Wave10x3, all.Wave10x4,
                        all.Wave11x0, all.Wave11x1, all.Wave11x2, all.Wave11x3, all.Wave11x4] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.Wave12x0, all.Wave12x1, all.Wave12x2, all.Wave12x3, all.Wave12x4,
                        all.Wave13x0, all.Wave13x1, all.Wave13x2, all.Wave13x3, all.Wave13x4] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.Wave14x0, all.Wave14x1, all.Wave14x2, all.Wave14x3, all.Wave14x4,
                        all.Wave15x0, all.Wave15x1, all.Wave15x2, all.Wave15x3, all.Wave15x4] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.Wave16x0, all.Wave16x1, all.Wave16x2, all.Wave16x3, all.Wave16x4,
                        all.Wave17x0, all.Wave17x1, all.Wave17x2, all.Wave17x3, all.Wave17x4] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.Wave18x0, all.Wave18x1, all.Wave18x2, all.Wave18x3, all.Wave18x4,
                        all.Wave19x0, all.Wave19x1, all.Wave19x2, all.Wave19x3, all.Wave19x4] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.Wave20x0, all.Wave20x1, all.Wave20x2, all.Wave20x3, all.Wave20x4,
                        all.Wave21x0, all.Wave21x1, all.Wave21x2, all.Wave21x3, all.Wave21x4] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.Wave22x0, all.Wave22x1, all.Wave22x2, all.Wave22x3, all.Wave22x4,
                        all.Wave23x0, all.Wave23x1, all.Wave23x2, all.Wave23x3, all.Wave23x4] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.Wave24x0, all.Wave24x1, all.Wave24x2, all.Wave24x3, all.Wave24x4,
                        all.Wave25x0, all.Wave25x1, all.Wave25x2, all.Wave25x3, all.Wave25x4] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.Wave26x0, all.Wave26x1, all.Wave26x2, all.Wave26x3, all.Wave26x4,
                        all.Wave27x0, all.Wave27x1, all.Wave27x2, all.Wave27x3, all.Wave27x4] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.Wave28x0, all.Wave28x1, all.Wave28x2, all.Wave28x3, all.Wave28x4,
                        all.Wave29x0, all.Wave29x1, all.Wave29x2, all.Wave29x3, all.Wave29x4] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.Wave30x0, all.Wave30x1, all.Wave30x2, all.Wave30x3, all.Wave30x4,
                        all.Wave31x0, all.Wave31x1, all.Wave31x2, all.Wave31x3, all.Wave31x4] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.Wave32x0, all.Wave32x1, all.Wave32x2, all.Wave32x3, all.Wave32x4,
                        all.Wave33x0, all.Wave33x1, all.Wave33x2, all.Wave33x3, all.Wave33x4] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.Wave34x0, all.Wave34x1, all.Wave34x2, all.Wave34x3, all.Wave34x4,
                        all.Wave35x0, all.Wave35x1, all.Wave35x2, all.Wave35x3, all.Wave35x4] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.Wave36x0, all.Wave36x1, all.Wave36x2, all.Wave36x3, all.Wave36x4,
                        all.Wave37x0, all.Wave37x1, all.Wave37x2, all.Wave37x3, all.Wave37x4] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.Wave38x0, all.Wave38x1, all.Wave38x2, all.Wave38x3, all.Wave38x4,
                        all.Wave39x0, all.Wave39x1, all.Wave39x2, all.Wave39x3, all.Wave39x4] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.Wave40x0, all.Wave40x1, all.Wave40x2, all.Wave40x3, all.Wave40x4,
                        all.Wave41x0, all.Wave41x1, all.Wave41x2, all.Wave41x3, all.Wave41x4] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.Wave42x0, all.Wave42x1, all.Wave42x2, all.Wave42x3, all.Wave42x4,
                        all.Wave43x0, all.Wave43x1, all.Wave43x2, all.Wave43x3, all.Wave43x4] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.Wave44x0, all.Wave44x1, all.Wave44x2, all.Wave44x3, all.Wave44x4,
                        all.Wave45x0, all.Wave45x1, all.Wave45x2, all.Wave45x3, all.Wave45x4] as Array<ResourceId>)[i % 10];
            case 23:
                return ([all.Wave46x0, all.Wave46x1, all.Wave46x2, all.Wave46x3, all.Wave46x4,
                        all.Wave47x0, all.Wave47x1, all.Wave47x2, all.Wave47x3, all.Wave47x4] as Array<ResourceId>)[i % 10];
            case 24:
                return ([all.Wave48x0, all.Wave48x1, all.Wave48x2, all.Wave48x3, all.Wave48x4,
                        all.Wave49x0, all.Wave49x1, all.Wave49x2, all.Wave49x3, all.Wave49x4] as Array<ResourceId>)[i % 10];
            case 25:
                return ([all.Wave50x0, all.Wave50x1, all.Wave50x2, all.Wave50x3, all.Wave50x4,
                        all.Wave51x0, all.Wave51x1, all.Wave51x2, all.Wave51x3, all.Wave51x4] as Array<ResourceId>)[i % 10];
            case 26:
                return ([all.Wave52x0, all.Wave52x1, all.Wave52x2, all.Wave52x3, all.Wave52x4,
                        all.Wave53x0, all.Wave53x1, all.Wave53x2, all.Wave53x3, all.Wave53x4] as Array<ResourceId>)[i % 10];
            case 27:
                return ([all.Wave54x0, all.Wave54x1, all.Wave54x2, all.Wave54x3, all.Wave54x4,
                        all.Wave55x0, all.Wave55x1, all.Wave55x2, all.Wave55x3, all.Wave55x4] as Array<ResourceId>)[i % 10];
            case 28:
                return ([all.Wave56x0, all.Wave56x1, all.Wave56x2, all.Wave56x3, all.Wave56x4,
                        all.Wave57x0, all.Wave57x1, all.Wave57x2, all.Wave57x3, all.Wave57x4] as Array<ResourceId>)[i % 10];
            default:
                return ([all.Wave58x0, all.Wave58x1, all.Wave58x2, all.Wave58x3, all.Wave58x4,
                        all.Wave59x0, all.Wave59x1, all.Wave59x2, all.Wave59x3, all.Wave59x4] as Array<ResourceId>)[i % 10];
        }
    }

    // 波の色。重ねる順。元の色、続けて配色の順
    const WAVE_COLORS = [
        [0xF2F2F2, 0xF2F2F2, 0xF2F2F2, 0xF2F2F2, 0xFF5A32],
        [0xF2F2F2, 0xA8F5E6, 0x18B6E8, 0x2F5BEA, 0xFFFFFF],
        [0xF2F2F2, 0x8DFF9A, 0x22B8C8, 0x7A4BE8, 0xFFFFFF],
        [0xF2F2F2, 0xF0F27A, 0x5FD35A, 0x0F9D6B, 0xFFFFFF],
        [0xF2F2F2, 0xFFE04A, 0xFF7A1F, 0xE02F2F, 0xFFFFFF],
        [0xF2F2F2, 0xFFE0E6, 0xFF7FB2, 0xC04BD8, 0xFFFFFF],
        [0xF2F2F2, 0xFFFFFF, 0xC3C9D2, 0x7D8694, 0xFFFFFF],
        [0xF2F2F2, 0xFBFF45, 0xD6F000, 0x8AC400, 0xFFFFFF],
        [0xF2F2F2, 0xFFFFFF, 0x7FD4FF, 0x1E9BFF, 0xFFFFFF],
        [0xF2F2F2, 0xEAFF4D, 0x2FE6A6, 0x00B8C4, 0xFFFFFF],
        [0xF2F2F2, 0xFFC21F, 0xFF6A4A, 0xFF2F6E, 0xFFFFFF],
        [0xF2F2F2, 0xFFC65C, 0xFF6F7D, 0x5B4BE0, 0xFFFFFF],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;
}
