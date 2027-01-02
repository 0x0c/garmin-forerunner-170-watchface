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
            case 0: return [102, 109, 107, 89, 181, 89, 107, 192, 181, 192] as Array<Number>;
            case 1: return [119, 124, 92, 74, 179, 74, 92, 192, 179, 192] as Array<Number>;
            case 2: return [134, 143, 78, 56, 177, 56, 78, 191, 177, 191] as Array<Number>;
            case 3: return [124, 122, 112, 83, 168, 79, 98, 188, 154, 184] as Array<Number>;
            case 4: return [141, 139, 100, 67, 164, 61, 85, 189, 149, 183] as Array<Number>;
            default: return [160, 157, 87, 50, 160, 44, 69, 188, 142, 182] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [107, 89, 176, 212] as Array<Number>;
            case 1: return [92, 74, 206, 242] as Array<Number>;
            case 2: return [78, 56, 233, 278] as Array<Number>;
            case 3: return [98, 79, 194, 231] as Array<Number>;
            case 4: return [85, 61, 220, 267] as Array<Number>;
            default: return [69, 44, 251, 301] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[114, 95, 162, 200]] as Array<Array<Number>>;
            case 1: return [[101, 80, 188, 230]] as Array<Array<Number>>;
            case 2: return [[87, 63, 215, 264]] as Array<Array<Number>>;
            case 3: return [[168, 85, 114, 27], [151, 112, 119, 27], [136, 139, 118, 28], [125, 167, 130, 27], [126, 194, 142, 27], [134, 221, 120, 28], [120, 249, 119, 27], [111, 276, 113, 28]] as Array<Array<Number>>;
            case 4: return [[164, 67, 130, 31], [145, 98, 136, 32], [128, 130, 133, 32], [114, 162, 161, 32], [116, 194, 163, 32], [126, 226, 136, 32], [110, 258, 136, 32], [99, 290, 125, 32]] as Array<Array<Number>>;
            default: return [[160, 50, 148, 36], [138, 86, 155, 36], [118, 122, 153, 36], [103, 158, 183, 36], [105, 194, 185, 36], [116, 230, 156, 36], [98, 266, 155, 36], [85, 302, 146, 37]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-137, 106, 313, 106, 313, 331, -137, 331] as Array<Number>;
            case 1: return [-122, 121, 328, 121, 328, 346, -122, 346] as Array<Number>;
            case 2: return [-108, 139, 342, 139, 342, 364, -108, 364] as Array<Number>;
            case 3: return [-128, 135, 322, 96, 322, 341, -128, 341] as Array<Number>;
            case 4: return [-115, 153, 335, 114, 335, 359, -115, 359] as Array<Number>;
            default: return [-99, 170, 351, 131, 351, 376, -99, 376] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[27, -5, 3, 106, -137, 106, -137, -5], [175, -5, 151, 106, 313, 106, 313, -5], [25, 106, 1, 217, -137, 217, -137, 106], [173, 106, 149, 217, 313, 217, 313, 106]] as Array<Array<Number>>;
            case 1: return [[30, -5, 3, 121, -122, 121, -122, -5], [204, -5, 177, 121, 328, 121, 328, -5], [29, 121, 2, 247, -122, 247, -122, 121], [203, 121, 176, 247, 328, 247, 328, 121]] as Array<Array<Number>>;
            case 2: return [[34, -4, 3, 139, -108, 139, -108, -4], [232, -4, 201, 139, 342, 139, 342, -4], [32, 139, 1, 282, -108, 282, -108, 139], [230, 139, 199, 282, 342, 282, 342, 139]] as Array<Array<Number>>;
            case 3: return [[-128, 32, 322, -8, 322, -139, -128, -139], [-128, 239, 322, 200, 322, 401, -128, 401], [82, 5, 17, 123, -128, 135, -128, 24], [195, -5, 130, 113, 322, 96, 322, -16], [64, 119, -2, 236, -128, 247, -128, 135], [177, 109, 112, 226, 322, 208, 322, 96]] as Array<Array<Number>>;
            case 4: return [[-115, 33, 335, -6, 335, -121, -115, -121], [-115, 274, 335, 234, 335, 419, -115, 419], [93, 7, 18, 142, -115, 153, -115, 25], [221, -4, 146, 130, 335, 114, 335, -14], [74, 137, -1, 272, -115, 282, -115, 153], [201, 126, 127, 260, 335, 242, 335, 114]] as Array<Array<Number>>;
            default: return [[-99, 34, 351, -6, 351, -104, -99, -104], [-99, 307, 351, 267, 351, 436, -99, 436], [106, 8, 22, 160, -99, 170, -99, 26], [253, -5, 168, 147, 351, 131, 351, -14], [83, 154, -1, 306, -99, 315, -99, 170], [230, 141, 145, 293, 351, 275, 351, 131]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [120, 135, 152, 122, 138, 155] as Array<Number>;

    // 筋のアイコン。大きさ * 筋の数 + 筋
    function streakIcon(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.StreakBatterySmall, all.StreakStressSmall, all.StreakHeartSmall, all.StreakFloorsSmall, all.StreakActiveSmall,
                        all.StreakStepsSmall, all.StreakBodySmall, all.StreakBatteryMedium, all.StreakStressMedium, all.StreakHeartMedium] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.StreakFloorsMedium, all.StreakActiveMedium, all.StreakStepsMedium, all.StreakBodyMedium, all.StreakBatteryLarge,
                        all.StreakStressLarge, all.StreakHeartLarge, all.StreakFloorsLarge, all.StreakActiveLarge, all.StreakStepsLarge] as Array<ResourceId>)[i % 10];
            default:
                return ([all.StreakBodyLarge] as Array<ResourceId>)[i % 10];
        }
    }

    // 「大」を1とした数字の大きさ
    const SCALES = [0.752, 0.868, 1.0] as Array<Float>;

    // 時と分を左右にずらす量。(標準、ほかの形、ナガレ) * 3 + 大きさ
    const ROW_SHIFTS = [
        [25, -32],
        [29, -37],
        [33, -43],
        [25, -25],
        [29, -29],
        [33, -33],
        [13, 0],
        [15, 0],
        [17, 0],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;
}
