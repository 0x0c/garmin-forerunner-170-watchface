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
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.PlateStandardUprightLightSmall0, Rez.Drawables.PlateStandardUprightLightSmall2, Rez.Drawables.PlateStandardUprightLightSmall4, Rez.Drawables.PlateStandardUprightLightSmall6, Rez.Drawables.PlateStandardUprightLightSmall8,
                        Rez.Drawables.LineStandardUprightLightSmall0, Rez.Drawables.LineStandardUprightLightSmall5, Rez.Drawables.PlateStandardUprightRegularSmall0, Rez.Drawables.PlateStandardUprightRegularSmall2, Rez.Drawables.PlateStandardUprightRegularSmall4] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.PlateStandardUprightRegularSmall6, Rez.Drawables.PlateStandardUprightRegularSmall8, Rez.Drawables.LineStandardUprightRegularSmall0, Rez.Drawables.LineStandardUprightRegularSmall5, Rez.Drawables.PlateStandardUprightBoldSmall0,
                        Rez.Drawables.PlateStandardUprightBoldSmall2, Rez.Drawables.PlateStandardUprightBoldSmall4, Rez.Drawables.PlateStandardUprightBoldSmall6, Rez.Drawables.PlateStandardUprightBoldSmall8, Rez.Drawables.LineStandardUprightBoldSmall0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.LineStandardUprightBoldSmall5, Rez.Drawables.PlateStandardUprightLightMedium0, Rez.Drawables.PlateStandardUprightLightMedium2, Rez.Drawables.PlateStandardUprightLightMedium4, Rez.Drawables.PlateStandardUprightLightMedium6,
                        Rez.Drawables.PlateStandardUprightLightMedium8, Rez.Drawables.LineStandardUprightLightMedium0, Rez.Drawables.LineStandardUprightLightMedium5, Rez.Drawables.PlateStandardUprightRegularMedium0, Rez.Drawables.PlateStandardUprightRegularMedium2] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.PlateStandardUprightRegularMedium4, Rez.Drawables.PlateStandardUprightRegularMedium6, Rez.Drawables.PlateStandardUprightRegularMedium8, Rez.Drawables.LineStandardUprightRegularMedium0, Rez.Drawables.LineStandardUprightRegularMedium5,
                        Rez.Drawables.PlateStandardUprightBoldMedium0, Rez.Drawables.PlateStandardUprightBoldMedium2, Rez.Drawables.PlateStandardUprightBoldMedium4, Rez.Drawables.PlateStandardUprightBoldMedium6, Rez.Drawables.PlateStandardUprightBoldMedium8] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.LineStandardUprightBoldMedium0, Rez.Drawables.LineStandardUprightBoldMedium5, Rez.Drawables.PlateStandardUprightLightLarge0, Rez.Drawables.PlateStandardUprightLightLarge2, Rez.Drawables.PlateStandardUprightLightLarge4,
                        Rez.Drawables.PlateStandardUprightLightLarge6, Rez.Drawables.PlateStandardUprightLightLarge8, Rez.Drawables.LineStandardUprightLightLarge0, Rez.Drawables.LineStandardUprightLightLarge5, Rez.Drawables.PlateStandardUprightRegularLarge0] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.PlateStandardUprightRegularLarge2, Rez.Drawables.PlateStandardUprightRegularLarge4, Rez.Drawables.PlateStandardUprightRegularLarge6, Rez.Drawables.PlateStandardUprightRegularLarge8, Rez.Drawables.LineStandardUprightRegularLarge0,
                        Rez.Drawables.LineStandardUprightRegularLarge5, Rez.Drawables.PlateStandardUprightBoldLarge0, Rez.Drawables.PlateStandardUprightBoldLarge2, Rez.Drawables.PlateStandardUprightBoldLarge4, Rez.Drawables.PlateStandardUprightBoldLarge6] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.PlateStandardUprightBoldLarge8, Rez.Drawables.LineStandardUprightBoldLarge0, Rez.Drawables.LineStandardUprightBoldLarge5, Rez.Drawables.PlateChamferUprightLightSmall0, Rez.Drawables.PlateChamferUprightLightSmall2,
                        Rez.Drawables.PlateChamferUprightLightSmall4, Rez.Drawables.PlateChamferUprightLightSmall6, Rez.Drawables.PlateChamferUprightLightSmall8, Rez.Drawables.LineChamferUprightLightSmall0, Rez.Drawables.LineChamferUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.PlateChamferUprightRegularSmall0, Rez.Drawables.PlateChamferUprightRegularSmall2, Rez.Drawables.PlateChamferUprightRegularSmall4, Rez.Drawables.PlateChamferUprightRegularSmall6, Rez.Drawables.PlateChamferUprightRegularSmall8,
                        Rez.Drawables.LineChamferUprightRegularSmall0, Rez.Drawables.LineChamferUprightRegularSmall5, Rez.Drawables.PlateChamferUprightBoldSmall0, Rez.Drawables.PlateChamferUprightBoldSmall2, Rez.Drawables.PlateChamferUprightBoldSmall4] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.PlateChamferUprightBoldSmall6, Rez.Drawables.PlateChamferUprightBoldSmall8, Rez.Drawables.LineChamferUprightBoldSmall0, Rez.Drawables.LineChamferUprightBoldSmall5, Rez.Drawables.PlateChamferUprightLightMedium0,
                        Rez.Drawables.PlateChamferUprightLightMedium2, Rez.Drawables.PlateChamferUprightLightMedium4, Rez.Drawables.PlateChamferUprightLightMedium6, Rez.Drawables.PlateChamferUprightLightMedium8, Rez.Drawables.LineChamferUprightLightMedium0] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.LineChamferUprightLightMedium5, Rez.Drawables.PlateChamferUprightRegularMedium0, Rez.Drawables.PlateChamferUprightRegularMedium2, Rez.Drawables.PlateChamferUprightRegularMedium4, Rez.Drawables.PlateChamferUprightRegularMedium6,
                        Rez.Drawables.PlateChamferUprightRegularMedium8, Rez.Drawables.LineChamferUprightRegularMedium0, Rez.Drawables.LineChamferUprightRegularMedium5, Rez.Drawables.PlateChamferUprightBoldMedium0, Rez.Drawables.PlateChamferUprightBoldMedium2] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.PlateChamferUprightBoldMedium4, Rez.Drawables.PlateChamferUprightBoldMedium6, Rez.Drawables.PlateChamferUprightBoldMedium8, Rez.Drawables.LineChamferUprightBoldMedium0, Rez.Drawables.LineChamferUprightBoldMedium5,
                        Rez.Drawables.PlateChamferUprightLightLarge0, Rez.Drawables.PlateChamferUprightLightLarge2, Rez.Drawables.PlateChamferUprightLightLarge4, Rez.Drawables.PlateChamferUprightLightLarge6, Rez.Drawables.PlateChamferUprightLightLarge8] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.LineChamferUprightLightLarge0, Rez.Drawables.LineChamferUprightLightLarge5, Rez.Drawables.PlateChamferUprightRegularLarge0, Rez.Drawables.PlateChamferUprightRegularLarge2, Rez.Drawables.PlateChamferUprightRegularLarge4,
                        Rez.Drawables.PlateChamferUprightRegularLarge6, Rez.Drawables.PlateChamferUprightRegularLarge8, Rez.Drawables.LineChamferUprightRegularLarge0, Rez.Drawables.LineChamferUprightRegularLarge5, Rez.Drawables.PlateChamferUprightBoldLarge0] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.PlateChamferUprightBoldLarge2, Rez.Drawables.PlateChamferUprightBoldLarge4, Rez.Drawables.PlateChamferUprightBoldLarge6, Rez.Drawables.PlateChamferUprightBoldLarge8, Rez.Drawables.LineChamferUprightBoldLarge0,
                        Rez.Drawables.LineChamferUprightBoldLarge5, Rez.Drawables.PlatePixelUprightLightSmall0, Rez.Drawables.PlatePixelUprightLightSmall2, Rez.Drawables.PlatePixelUprightLightSmall4, Rez.Drawables.PlatePixelUprightLightSmall6] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.PlatePixelUprightLightSmall8, Rez.Drawables.LinePixelUprightLightSmall0, Rez.Drawables.LinePixelUprightLightSmall5, Rez.Drawables.PlatePixelUprightRegularSmall0, Rez.Drawables.PlatePixelUprightRegularSmall2,
                        Rez.Drawables.PlatePixelUprightRegularSmall4, Rez.Drawables.PlatePixelUprightRegularSmall6, Rez.Drawables.PlatePixelUprightRegularSmall8, Rez.Drawables.LinePixelUprightRegularSmall0, Rez.Drawables.LinePixelUprightRegularSmall5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.PlatePixelUprightBoldSmall0, Rez.Drawables.PlatePixelUprightBoldSmall2, Rez.Drawables.PlatePixelUprightBoldSmall4, Rez.Drawables.PlatePixelUprightBoldSmall6, Rez.Drawables.PlatePixelUprightBoldSmall8,
                        Rez.Drawables.LinePixelUprightBoldSmall0, Rez.Drawables.LinePixelUprightBoldSmall5, Rez.Drawables.PlatePixelUprightLightMedium0, Rez.Drawables.PlatePixelUprightLightMedium2, Rez.Drawables.PlatePixelUprightLightMedium4] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.PlatePixelUprightLightMedium6, Rez.Drawables.PlatePixelUprightLightMedium8, Rez.Drawables.LinePixelUprightLightMedium0, Rez.Drawables.LinePixelUprightLightMedium5, Rez.Drawables.PlatePixelUprightRegularMedium0,
                        Rez.Drawables.PlatePixelUprightRegularMedium2, Rez.Drawables.PlatePixelUprightRegularMedium4, Rez.Drawables.PlatePixelUprightRegularMedium6, Rez.Drawables.PlatePixelUprightRegularMedium8, Rez.Drawables.LinePixelUprightRegularMedium0] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.LinePixelUprightRegularMedium5, Rez.Drawables.PlatePixelUprightBoldMedium0, Rez.Drawables.PlatePixelUprightBoldMedium2, Rez.Drawables.PlatePixelUprightBoldMedium4, Rez.Drawables.PlatePixelUprightBoldMedium6,
                        Rez.Drawables.PlatePixelUprightBoldMedium8, Rez.Drawables.LinePixelUprightBoldMedium0, Rez.Drawables.LinePixelUprightBoldMedium5, Rez.Drawables.PlatePixelUprightLightLarge0, Rez.Drawables.PlatePixelUprightLightLarge2] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.PlatePixelUprightLightLarge4, Rez.Drawables.PlatePixelUprightLightLarge6, Rez.Drawables.PlatePixelUprightLightLarge8, Rez.Drawables.LinePixelUprightLightLarge0, Rez.Drawables.LinePixelUprightLightLarge5,
                        Rez.Drawables.PlatePixelUprightRegularLarge0, Rez.Drawables.PlatePixelUprightRegularLarge2, Rez.Drawables.PlatePixelUprightRegularLarge4, Rez.Drawables.PlatePixelUprightRegularLarge6, Rez.Drawables.PlatePixelUprightRegularLarge8] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.LinePixelUprightRegularLarge0, Rez.Drawables.LinePixelUprightRegularLarge5, Rez.Drawables.PlatePixelUprightBoldLarge0, Rez.Drawables.PlatePixelUprightBoldLarge2, Rez.Drawables.PlatePixelUprightBoldLarge4,
                        Rez.Drawables.PlatePixelUprightBoldLarge6, Rez.Drawables.PlatePixelUprightBoldLarge8, Rez.Drawables.LinePixelUprightBoldLarge0, Rez.Drawables.LinePixelUprightBoldLarge5, Rez.Drawables.PlateInlineUprightLightSmall0] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.PlateInlineUprightLightSmall2, Rez.Drawables.PlateInlineUprightLightSmall4, Rez.Drawables.PlateInlineUprightLightSmall6, Rez.Drawables.PlateInlineUprightLightSmall8, Rez.Drawables.LineInlineUprightLightSmall0,
                        Rez.Drawables.LineInlineUprightLightSmall5, Rez.Drawables.PlateInlineUprightRegularSmall0, Rez.Drawables.PlateInlineUprightRegularSmall2, Rez.Drawables.PlateInlineUprightRegularSmall4, Rez.Drawables.PlateInlineUprightRegularSmall6] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.PlateInlineUprightRegularSmall8, Rez.Drawables.LineInlineUprightRegularSmall0, Rez.Drawables.LineInlineUprightRegularSmall5, Rez.Drawables.PlateInlineUprightBoldSmall0, Rez.Drawables.PlateInlineUprightBoldSmall2,
                        Rez.Drawables.PlateInlineUprightBoldSmall4, Rez.Drawables.PlateInlineUprightBoldSmall6, Rez.Drawables.PlateInlineUprightBoldSmall8, Rez.Drawables.LineInlineUprightBoldSmall0, Rez.Drawables.LineInlineUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.PlateInlineUprightLightMedium0, Rez.Drawables.PlateInlineUprightLightMedium2, Rez.Drawables.PlateInlineUprightLightMedium4, Rez.Drawables.PlateInlineUprightLightMedium6, Rez.Drawables.PlateInlineUprightLightMedium8,
                        Rez.Drawables.LineInlineUprightLightMedium0, Rez.Drawables.LineInlineUprightLightMedium5, Rez.Drawables.PlateInlineUprightRegularMedium0, Rez.Drawables.PlateInlineUprightRegularMedium2, Rez.Drawables.PlateInlineUprightRegularMedium4] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.PlateInlineUprightRegularMedium6, Rez.Drawables.PlateInlineUprightRegularMedium8, Rez.Drawables.LineInlineUprightRegularMedium0, Rez.Drawables.LineInlineUprightRegularMedium5, Rez.Drawables.PlateInlineUprightBoldMedium0,
                        Rez.Drawables.PlateInlineUprightBoldMedium2, Rez.Drawables.PlateInlineUprightBoldMedium4, Rez.Drawables.PlateInlineUprightBoldMedium6, Rez.Drawables.PlateInlineUprightBoldMedium8, Rez.Drawables.LineInlineUprightBoldMedium0] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.LineInlineUprightBoldMedium5, Rez.Drawables.PlateInlineUprightLightLarge0, Rez.Drawables.PlateInlineUprightLightLarge2, Rez.Drawables.PlateInlineUprightLightLarge4, Rez.Drawables.PlateInlineUprightLightLarge6,
                        Rez.Drawables.PlateInlineUprightLightLarge8, Rez.Drawables.LineInlineUprightLightLarge0, Rez.Drawables.LineInlineUprightLightLarge5, Rez.Drawables.PlateInlineUprightRegularLarge0, Rez.Drawables.PlateInlineUprightRegularLarge2] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.PlateInlineUprightRegularLarge4, Rez.Drawables.PlateInlineUprightRegularLarge6, Rez.Drawables.PlateInlineUprightRegularLarge8, Rez.Drawables.LineInlineUprightRegularLarge0, Rez.Drawables.LineInlineUprightRegularLarge5,
                        Rez.Drawables.PlateInlineUprightBoldLarge0, Rez.Drawables.PlateInlineUprightBoldLarge2, Rez.Drawables.PlateInlineUprightBoldLarge4, Rez.Drawables.PlateInlineUprightBoldLarge6, Rez.Drawables.PlateInlineUprightBoldLarge8] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.LineInlineUprightBoldLarge0, Rez.Drawables.LineInlineUprightBoldLarge5, Rez.Drawables.PlateShadowUprightLightSmall0, Rez.Drawables.PlateShadowUprightLightSmall2, Rez.Drawables.PlateShadowUprightLightSmall4,
                        Rez.Drawables.PlateShadowUprightLightSmall6, Rez.Drawables.PlateShadowUprightLightSmall8, Rez.Drawables.LineShadowUprightLightSmall0, Rez.Drawables.LineShadowUprightLightSmall5, Rez.Drawables.PlateShadowUprightRegularSmall0] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.PlateShadowUprightRegularSmall2, Rez.Drawables.PlateShadowUprightRegularSmall4, Rez.Drawables.PlateShadowUprightRegularSmall6, Rez.Drawables.PlateShadowUprightRegularSmall8, Rez.Drawables.LineShadowUprightRegularSmall0,
                        Rez.Drawables.LineShadowUprightRegularSmall5, Rez.Drawables.PlateShadowUprightBoldSmall0, Rez.Drawables.PlateShadowUprightBoldSmall2, Rez.Drawables.PlateShadowUprightBoldSmall4, Rez.Drawables.PlateShadowUprightBoldSmall6] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.PlateShadowUprightBoldSmall8, Rez.Drawables.LineShadowUprightBoldSmall0, Rez.Drawables.LineShadowUprightBoldSmall5, Rez.Drawables.PlateShadowUprightLightMedium0, Rez.Drawables.PlateShadowUprightLightMedium2,
                        Rez.Drawables.PlateShadowUprightLightMedium4, Rez.Drawables.PlateShadowUprightLightMedium6, Rez.Drawables.PlateShadowUprightLightMedium8, Rez.Drawables.LineShadowUprightLightMedium0, Rez.Drawables.LineShadowUprightLightMedium5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.PlateShadowUprightRegularMedium0, Rez.Drawables.PlateShadowUprightRegularMedium2, Rez.Drawables.PlateShadowUprightRegularMedium4, Rez.Drawables.PlateShadowUprightRegularMedium6, Rez.Drawables.PlateShadowUprightRegularMedium8,
                        Rez.Drawables.LineShadowUprightRegularMedium0, Rez.Drawables.LineShadowUprightRegularMedium5, Rez.Drawables.PlateShadowUprightBoldMedium0, Rez.Drawables.PlateShadowUprightBoldMedium2, Rez.Drawables.PlateShadowUprightBoldMedium4] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.PlateShadowUprightBoldMedium6, Rez.Drawables.PlateShadowUprightBoldMedium8, Rez.Drawables.LineShadowUprightBoldMedium0, Rez.Drawables.LineShadowUprightBoldMedium5, Rez.Drawables.PlateShadowUprightLightLarge0,
                        Rez.Drawables.PlateShadowUprightLightLarge2, Rez.Drawables.PlateShadowUprightLightLarge4, Rez.Drawables.PlateShadowUprightLightLarge6, Rez.Drawables.PlateShadowUprightLightLarge8, Rez.Drawables.LineShadowUprightLightLarge0] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.LineShadowUprightLightLarge5, Rez.Drawables.PlateShadowUprightRegularLarge0, Rez.Drawables.PlateShadowUprightRegularLarge2, Rez.Drawables.PlateShadowUprightRegularLarge4, Rez.Drawables.PlateShadowUprightRegularLarge6,
                        Rez.Drawables.PlateShadowUprightRegularLarge8, Rez.Drawables.LineShadowUprightRegularLarge0, Rez.Drawables.LineShadowUprightRegularLarge5, Rez.Drawables.PlateShadowUprightBoldLarge0, Rez.Drawables.PlateShadowUprightBoldLarge2] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.PlateShadowUprightBoldLarge4, Rez.Drawables.PlateShadowUprightBoldLarge6, Rez.Drawables.PlateShadowUprightBoldLarge8, Rez.Drawables.LineShadowUprightBoldLarge0, Rez.Drawables.LineShadowUprightBoldLarge5,
                        Rez.Drawables.PlateHalftoneUprightLightSmall0, Rez.Drawables.PlateHalftoneUprightLightSmall2, Rez.Drawables.PlateHalftoneUprightLightSmall4, Rez.Drawables.PlateHalftoneUprightLightSmall6, Rez.Drawables.PlateHalftoneUprightLightSmall8] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.LineHalftoneUprightLightSmall0, Rez.Drawables.LineHalftoneUprightLightSmall5, Rez.Drawables.PlateHalftoneUprightRegularSmall0, Rez.Drawables.PlateHalftoneUprightRegularSmall2, Rez.Drawables.PlateHalftoneUprightRegularSmall4,
                        Rez.Drawables.PlateHalftoneUprightRegularSmall6, Rez.Drawables.PlateHalftoneUprightRegularSmall8, Rez.Drawables.LineHalftoneUprightRegularSmall0, Rez.Drawables.LineHalftoneUprightRegularSmall5, Rez.Drawables.PlateHalftoneUprightBoldSmall0] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.PlateHalftoneUprightBoldSmall2, Rez.Drawables.PlateHalftoneUprightBoldSmall4, Rez.Drawables.PlateHalftoneUprightBoldSmall6, Rez.Drawables.PlateHalftoneUprightBoldSmall8, Rez.Drawables.LineHalftoneUprightBoldSmall0,
                        Rez.Drawables.LineHalftoneUprightBoldSmall5, Rez.Drawables.PlateHalftoneUprightLightMedium0, Rez.Drawables.PlateHalftoneUprightLightMedium2, Rez.Drawables.PlateHalftoneUprightLightMedium4, Rez.Drawables.PlateHalftoneUprightLightMedium6] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.PlateHalftoneUprightLightMedium8, Rez.Drawables.LineHalftoneUprightLightMedium0, Rez.Drawables.LineHalftoneUprightLightMedium5, Rez.Drawables.PlateHalftoneUprightRegularMedium0, Rez.Drawables.PlateHalftoneUprightRegularMedium2,
                        Rez.Drawables.PlateHalftoneUprightRegularMedium4, Rez.Drawables.PlateHalftoneUprightRegularMedium6, Rez.Drawables.PlateHalftoneUprightRegularMedium8, Rez.Drawables.LineHalftoneUprightRegularMedium0, Rez.Drawables.LineHalftoneUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.PlateHalftoneUprightBoldMedium0, Rez.Drawables.PlateHalftoneUprightBoldMedium2, Rez.Drawables.PlateHalftoneUprightBoldMedium4, Rez.Drawables.PlateHalftoneUprightBoldMedium6, Rez.Drawables.PlateHalftoneUprightBoldMedium8,
                        Rez.Drawables.LineHalftoneUprightBoldMedium0, Rez.Drawables.LineHalftoneUprightBoldMedium5, Rez.Drawables.PlateHalftoneUprightLightLarge0, Rez.Drawables.PlateHalftoneUprightLightLarge2, Rez.Drawables.PlateHalftoneUprightLightLarge4] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.PlateHalftoneUprightLightLarge6, Rez.Drawables.PlateHalftoneUprightLightLarge8, Rez.Drawables.LineHalftoneUprightLightLarge0, Rez.Drawables.LineHalftoneUprightLightLarge5, Rez.Drawables.PlateHalftoneUprightRegularLarge0,
                        Rez.Drawables.PlateHalftoneUprightRegularLarge2, Rez.Drawables.PlateHalftoneUprightRegularLarge4, Rez.Drawables.PlateHalftoneUprightRegularLarge6, Rez.Drawables.PlateHalftoneUprightRegularLarge8, Rez.Drawables.LineHalftoneUprightRegularLarge0] as Array<ResourceId>)[i % 10];
            case 37:
                return ([Rez.Drawables.LineHalftoneUprightRegularLarge5, Rez.Drawables.PlateHalftoneUprightBoldLarge0, Rez.Drawables.PlateHalftoneUprightBoldLarge2, Rez.Drawables.PlateHalftoneUprightBoldLarge4, Rez.Drawables.PlateHalftoneUprightBoldLarge6,
                        Rez.Drawables.PlateHalftoneUprightBoldLarge8, Rez.Drawables.LineHalftoneUprightBoldLarge0, Rez.Drawables.LineHalftoneUprightBoldLarge5, Rez.Drawables.PlateNagareSlantedLightSmall0, Rez.Drawables.PlateNagareSlantedLightSmall2] as Array<ResourceId>)[i % 10];
            case 38:
                return ([Rez.Drawables.PlateNagareSlantedLightSmall4, Rez.Drawables.PlateNagareSlantedLightSmall6, Rez.Drawables.PlateNagareSlantedLightSmall8, Rez.Drawables.LineNagareSlantedLightSmall0, Rez.Drawables.LineNagareSlantedLightSmall5,
                        Rez.Drawables.PlateNagareSlantedRegularSmall0, Rez.Drawables.PlateNagareSlantedRegularSmall2, Rez.Drawables.PlateNagareSlantedRegularSmall4, Rez.Drawables.PlateNagareSlantedRegularSmall6, Rez.Drawables.PlateNagareSlantedRegularSmall8] as Array<ResourceId>)[i % 10];
            case 39:
                return ([Rez.Drawables.LineNagareSlantedRegularSmall0, Rez.Drawables.LineNagareSlantedRegularSmall5, Rez.Drawables.PlateNagareSlantedBoldSmall0, Rez.Drawables.PlateNagareSlantedBoldSmall2, Rez.Drawables.PlateNagareSlantedBoldSmall4,
                        Rez.Drawables.PlateNagareSlantedBoldSmall6, Rez.Drawables.PlateNagareSlantedBoldSmall8, Rez.Drawables.LineNagareSlantedBoldSmall0, Rez.Drawables.LineNagareSlantedBoldSmall5, Rez.Drawables.PlateNagareSlantedLightMedium0] as Array<ResourceId>)[i % 10];
            case 40:
                return ([Rez.Drawables.PlateNagareSlantedLightMedium2, Rez.Drawables.PlateNagareSlantedLightMedium4, Rez.Drawables.PlateNagareSlantedLightMedium6, Rez.Drawables.PlateNagareSlantedLightMedium8, Rez.Drawables.LineNagareSlantedLightMedium0,
                        Rez.Drawables.LineNagareSlantedLightMedium5, Rez.Drawables.PlateNagareSlantedRegularMedium0, Rez.Drawables.PlateNagareSlantedRegularMedium2, Rez.Drawables.PlateNagareSlantedRegularMedium4, Rez.Drawables.PlateNagareSlantedRegularMedium6] as Array<ResourceId>)[i % 10];
            case 41:
                return ([Rez.Drawables.PlateNagareSlantedRegularMedium8, Rez.Drawables.LineNagareSlantedRegularMedium0, Rez.Drawables.LineNagareSlantedRegularMedium5, Rez.Drawables.PlateNagareSlantedBoldMedium0, Rez.Drawables.PlateNagareSlantedBoldMedium2,
                        Rez.Drawables.PlateNagareSlantedBoldMedium4, Rez.Drawables.PlateNagareSlantedBoldMedium6, Rez.Drawables.PlateNagareSlantedBoldMedium8, Rez.Drawables.LineNagareSlantedBoldMedium0, Rez.Drawables.LineNagareSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([Rez.Drawables.PlateNagareSlantedLightLarge0, Rez.Drawables.PlateNagareSlantedLightLarge2, Rez.Drawables.PlateNagareSlantedLightLarge4, Rez.Drawables.PlateNagareSlantedLightLarge6, Rez.Drawables.PlateNagareSlantedLightLarge8,
                        Rez.Drawables.LineNagareSlantedLightLarge0, Rez.Drawables.LineNagareSlantedLightLarge5, Rez.Drawables.PlateNagareSlantedRegularLarge0, Rez.Drawables.PlateNagareSlantedRegularLarge2, Rez.Drawables.PlateNagareSlantedRegularLarge4] as Array<ResourceId>)[i % 10];
            case 43:
                return ([Rez.Drawables.PlateNagareSlantedRegularLarge6, Rez.Drawables.PlateNagareSlantedRegularLarge8, Rez.Drawables.LineNagareSlantedRegularLarge0, Rez.Drawables.LineNagareSlantedRegularLarge5, Rez.Drawables.PlateNagareSlantedBoldLarge0,
                        Rez.Drawables.PlateNagareSlantedBoldLarge2, Rez.Drawables.PlateNagareSlantedBoldLarge4, Rez.Drawables.PlateNagareSlantedBoldLarge6, Rez.Drawables.PlateNagareSlantedBoldLarge8, Rez.Drawables.LineNagareSlantedBoldLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.LineNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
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
        switch (i / 10) {
            default:
                return ([Rez.Drawables.RingLeft0, Rez.Drawables.RingRight0, Rez.Drawables.RingLeft32, Rez.Drawables.RingRight32, Rez.Drawables.RingLeft91,
                        Rez.Drawables.RingRight91, Rez.Drawables.RingLeft299, Rez.Drawables.RingRight299, Rez.Drawables.RingLeft358, Rez.Drawables.RingRight358] as Array<ResourceId>)[i % 10];
        }
    }

    // 波の絵の左上。xとyを3桁ずつ並べる
    const WAVE_AT = "023000035000113000151000192000035000047000132000171000203000047000062000151000192000214002062000077000171000204000225007077000094000192000217002235014094000113000207000229007246023113000132000222002241014255035132000151000237007252023264047151000171000251014262035272062171000192000265023272047279077192000210000277035281062285094210000228002288047288077290113228002246007293062293094294132246007263014297077297113297151263014279023300094300132299171279023294035302113302151300192263035279047300132300171299203246047263062297151297192297214228062246077293171293204294225210077228094288192288217290235192094210113277207281229285245171113192132265222272241279255151132171151251237262252272264132151151171237251252262264272113171132192222265241272255279094192113210207277229281246285077210094228192288217288235290062228077246171293204293225294047246062263151297192297214297035263047279132300171300203299023279035294113302151302192300014263023279094300132300171299007246014263077297113297151297002228007246062293094293132294000210002228047288077288113290000192000210035277062281094285000171000192023265047272077279000151000171014251035262062272000132000151007237023252047264000113000132002222014241035255000094000113000207007229023246000077000094000192002217014235000062000077000171000204007225000047000062000151000192002214000035000047000132000171000203000023000035000113000151000192000014000023000094000132000171000007000014000077000113002151000002000007000062000094007132000000000002000047002077014113000000000000000035007062023094000000000000002023014047035077000000000000007014023035047062000000000000014007035023062047000000000000023002047014077035000000000000035000062007094023000000002000047000077002113014002000007000062000094000132007007000014000077000113000151002014000023000094000132000171000";

    // 波の絵。分 * 5 + 重ねる順。最後は今の分の目盛り
    function wave(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Wave0x0, Rez.Drawables.Wave0x1, Rez.Drawables.Wave0x2, Rez.Drawables.Wave0x3, Rez.Drawables.Wave0x4,
                        Rez.Drawables.Wave1x0, Rez.Drawables.Wave1x1, Rez.Drawables.Wave1x2, Rez.Drawables.Wave1x3, Rez.Drawables.Wave1x4] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Wave2x0, Rez.Drawables.Wave2x1, Rez.Drawables.Wave2x2, Rez.Drawables.Wave2x3, Rez.Drawables.Wave2x4,
                        Rez.Drawables.Wave3x0, Rez.Drawables.Wave3x1, Rez.Drawables.Wave3x2, Rez.Drawables.Wave3x3, Rez.Drawables.Wave3x4] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.Wave4x0, Rez.Drawables.Wave4x1, Rez.Drawables.Wave4x2, Rez.Drawables.Wave4x3, Rez.Drawables.Wave4x4,
                        Rez.Drawables.Wave5x0, Rez.Drawables.Wave5x1, Rez.Drawables.Wave5x2, Rez.Drawables.Wave5x3, Rez.Drawables.Wave5x4] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.Wave6x0, Rez.Drawables.Wave6x1, Rez.Drawables.Wave6x2, Rez.Drawables.Wave6x3, Rez.Drawables.Wave6x4,
                        Rez.Drawables.Wave7x0, Rez.Drawables.Wave7x1, Rez.Drawables.Wave7x2, Rez.Drawables.Wave7x3, Rez.Drawables.Wave7x4] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.Wave8x0, Rez.Drawables.Wave8x1, Rez.Drawables.Wave8x2, Rez.Drawables.Wave8x3, Rez.Drawables.Wave8x4,
                        Rez.Drawables.Wave9x0, Rez.Drawables.Wave9x1, Rez.Drawables.Wave9x2, Rez.Drawables.Wave9x3, Rez.Drawables.Wave9x4] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.Wave10x0, Rez.Drawables.Wave10x1, Rez.Drawables.Wave10x2, Rez.Drawables.Wave10x3, Rez.Drawables.Wave10x4,
                        Rez.Drawables.Wave11x0, Rez.Drawables.Wave11x1, Rez.Drawables.Wave11x2, Rez.Drawables.Wave11x3, Rez.Drawables.Wave11x4] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.Wave12x0, Rez.Drawables.Wave12x1, Rez.Drawables.Wave12x2, Rez.Drawables.Wave12x3, Rez.Drawables.Wave12x4,
                        Rez.Drawables.Wave13x0, Rez.Drawables.Wave13x1, Rez.Drawables.Wave13x2, Rez.Drawables.Wave13x3, Rez.Drawables.Wave13x4] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.Wave14x0, Rez.Drawables.Wave14x1, Rez.Drawables.Wave14x2, Rez.Drawables.Wave14x3, Rez.Drawables.Wave14x4,
                        Rez.Drawables.Wave15x0, Rez.Drawables.Wave15x1, Rez.Drawables.Wave15x2, Rez.Drawables.Wave15x3, Rez.Drawables.Wave15x4] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.Wave16x0, Rez.Drawables.Wave16x1, Rez.Drawables.Wave16x2, Rez.Drawables.Wave16x3, Rez.Drawables.Wave16x4,
                        Rez.Drawables.Wave17x0, Rez.Drawables.Wave17x1, Rez.Drawables.Wave17x2, Rez.Drawables.Wave17x3, Rez.Drawables.Wave17x4] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.Wave18x0, Rez.Drawables.Wave18x1, Rez.Drawables.Wave18x2, Rez.Drawables.Wave18x3, Rez.Drawables.Wave18x4,
                        Rez.Drawables.Wave19x0, Rez.Drawables.Wave19x1, Rez.Drawables.Wave19x2, Rez.Drawables.Wave19x3, Rez.Drawables.Wave19x4] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.Wave20x0, Rez.Drawables.Wave20x1, Rez.Drawables.Wave20x2, Rez.Drawables.Wave20x3, Rez.Drawables.Wave20x4,
                        Rez.Drawables.Wave21x0, Rez.Drawables.Wave21x1, Rez.Drawables.Wave21x2, Rez.Drawables.Wave21x3, Rez.Drawables.Wave21x4] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.Wave22x0, Rez.Drawables.Wave22x1, Rez.Drawables.Wave22x2, Rez.Drawables.Wave22x3, Rez.Drawables.Wave22x4,
                        Rez.Drawables.Wave23x0, Rez.Drawables.Wave23x1, Rez.Drawables.Wave23x2, Rez.Drawables.Wave23x3, Rez.Drawables.Wave23x4] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.Wave24x0, Rez.Drawables.Wave24x1, Rez.Drawables.Wave24x2, Rez.Drawables.Wave24x3, Rez.Drawables.Wave24x4,
                        Rez.Drawables.Wave25x0, Rez.Drawables.Wave25x1, Rez.Drawables.Wave25x2, Rez.Drawables.Wave25x3, Rez.Drawables.Wave25x4] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.Wave26x0, Rez.Drawables.Wave26x1, Rez.Drawables.Wave26x2, Rez.Drawables.Wave26x3, Rez.Drawables.Wave26x4,
                        Rez.Drawables.Wave27x0, Rez.Drawables.Wave27x1, Rez.Drawables.Wave27x2, Rez.Drawables.Wave27x3, Rez.Drawables.Wave27x4] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.Wave28x0, Rez.Drawables.Wave28x1, Rez.Drawables.Wave28x2, Rez.Drawables.Wave28x3, Rez.Drawables.Wave28x4,
                        Rez.Drawables.Wave29x0, Rez.Drawables.Wave29x1, Rez.Drawables.Wave29x2, Rez.Drawables.Wave29x3, Rez.Drawables.Wave29x4] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.Wave30x0, Rez.Drawables.Wave30x1, Rez.Drawables.Wave30x2, Rez.Drawables.Wave30x3, Rez.Drawables.Wave30x4,
                        Rez.Drawables.Wave31x0, Rez.Drawables.Wave31x1, Rez.Drawables.Wave31x2, Rez.Drawables.Wave31x3, Rez.Drawables.Wave31x4] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.Wave32x0, Rez.Drawables.Wave32x1, Rez.Drawables.Wave32x2, Rez.Drawables.Wave32x3, Rez.Drawables.Wave32x4,
                        Rez.Drawables.Wave33x0, Rez.Drawables.Wave33x1, Rez.Drawables.Wave33x2, Rez.Drawables.Wave33x3, Rez.Drawables.Wave33x4] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.Wave34x0, Rez.Drawables.Wave34x1, Rez.Drawables.Wave34x2, Rez.Drawables.Wave34x3, Rez.Drawables.Wave34x4,
                        Rez.Drawables.Wave35x0, Rez.Drawables.Wave35x1, Rez.Drawables.Wave35x2, Rez.Drawables.Wave35x3, Rez.Drawables.Wave35x4] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.Wave36x0, Rez.Drawables.Wave36x1, Rez.Drawables.Wave36x2, Rez.Drawables.Wave36x3, Rez.Drawables.Wave36x4,
                        Rez.Drawables.Wave37x0, Rez.Drawables.Wave37x1, Rez.Drawables.Wave37x2, Rez.Drawables.Wave37x3, Rez.Drawables.Wave37x4] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.Wave38x0, Rez.Drawables.Wave38x1, Rez.Drawables.Wave38x2, Rez.Drawables.Wave38x3, Rez.Drawables.Wave38x4,
                        Rez.Drawables.Wave39x0, Rez.Drawables.Wave39x1, Rez.Drawables.Wave39x2, Rez.Drawables.Wave39x3, Rez.Drawables.Wave39x4] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.Wave40x0, Rez.Drawables.Wave40x1, Rez.Drawables.Wave40x2, Rez.Drawables.Wave40x3, Rez.Drawables.Wave40x4,
                        Rez.Drawables.Wave41x0, Rez.Drawables.Wave41x1, Rez.Drawables.Wave41x2, Rez.Drawables.Wave41x3, Rez.Drawables.Wave41x4] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.Wave42x0, Rez.Drawables.Wave42x1, Rez.Drawables.Wave42x2, Rez.Drawables.Wave42x3, Rez.Drawables.Wave42x4,
                        Rez.Drawables.Wave43x0, Rez.Drawables.Wave43x1, Rez.Drawables.Wave43x2, Rez.Drawables.Wave43x3, Rez.Drawables.Wave43x4] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.Wave44x0, Rez.Drawables.Wave44x1, Rez.Drawables.Wave44x2, Rez.Drawables.Wave44x3, Rez.Drawables.Wave44x4,
                        Rez.Drawables.Wave45x0, Rez.Drawables.Wave45x1, Rez.Drawables.Wave45x2, Rez.Drawables.Wave45x3, Rez.Drawables.Wave45x4] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.Wave46x0, Rez.Drawables.Wave46x1, Rez.Drawables.Wave46x2, Rez.Drawables.Wave46x3, Rez.Drawables.Wave46x4,
                        Rez.Drawables.Wave47x0, Rez.Drawables.Wave47x1, Rez.Drawables.Wave47x2, Rez.Drawables.Wave47x3, Rez.Drawables.Wave47x4] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.Wave48x0, Rez.Drawables.Wave48x1, Rez.Drawables.Wave48x2, Rez.Drawables.Wave48x3, Rez.Drawables.Wave48x4,
                        Rez.Drawables.Wave49x0, Rez.Drawables.Wave49x1, Rez.Drawables.Wave49x2, Rez.Drawables.Wave49x3, Rez.Drawables.Wave49x4] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.Wave50x0, Rez.Drawables.Wave50x1, Rez.Drawables.Wave50x2, Rez.Drawables.Wave50x3, Rez.Drawables.Wave50x4,
                        Rez.Drawables.Wave51x0, Rez.Drawables.Wave51x1, Rez.Drawables.Wave51x2, Rez.Drawables.Wave51x3, Rez.Drawables.Wave51x4] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.Wave52x0, Rez.Drawables.Wave52x1, Rez.Drawables.Wave52x2, Rez.Drawables.Wave52x3, Rez.Drawables.Wave52x4,
                        Rez.Drawables.Wave53x0, Rez.Drawables.Wave53x1, Rez.Drawables.Wave53x2, Rez.Drawables.Wave53x3, Rez.Drawables.Wave53x4] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.Wave54x0, Rez.Drawables.Wave54x1, Rez.Drawables.Wave54x2, Rez.Drawables.Wave54x3, Rez.Drawables.Wave54x4,
                        Rez.Drawables.Wave55x0, Rez.Drawables.Wave55x1, Rez.Drawables.Wave55x2, Rez.Drawables.Wave55x3, Rez.Drawables.Wave55x4] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.Wave56x0, Rez.Drawables.Wave56x1, Rez.Drawables.Wave56x2, Rez.Drawables.Wave56x3, Rez.Drawables.Wave56x4,
                        Rez.Drawables.Wave57x0, Rez.Drawables.Wave57x1, Rez.Drawables.Wave57x2, Rez.Drawables.Wave57x3, Rez.Drawables.Wave57x4] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.Wave58x0, Rez.Drawables.Wave58x1, Rez.Drawables.Wave58x2, Rez.Drawables.Wave58x3, Rez.Drawables.Wave58x4,
                        Rez.Drawables.Wave59x0, Rez.Drawables.Wave59x1, Rez.Drawables.Wave59x2, Rez.Drawables.Wave59x3, Rez.Drawables.Wave59x4] as Array<ResourceId>)[i % 10];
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
        [0xF2F2F2, 0xF7FD7C, 0xCDD45A, 0x858A8F, 0xFFFFFF],
        [0xF2F2F2, 0xF4F6F8, 0xC2DBE5, 0x7FB0C6, 0xFFFFFF],
        [0xF2F2F2, 0xECF1BB, 0x80C8A4, 0x2F9292, 0xFFFFFF],
        [0xF2F2F2, 0xF8C454, 0xEC9257, 0xDC6A60, 0xFFFFFF],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;
}
