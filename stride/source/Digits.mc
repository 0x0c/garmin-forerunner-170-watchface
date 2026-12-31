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
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.StreakBatterySmall, Rez.Drawables.StreakStressSmall, Rez.Drawables.StreakHeartSmall, Rez.Drawables.StreakFloorsSmall, Rez.Drawables.StreakActiveSmall,
                        Rez.Drawables.StreakStepsSmall, Rez.Drawables.StreakBodySmall, Rez.Drawables.StreakBatteryMedium, Rez.Drawables.StreakStressMedium, Rez.Drawables.StreakHeartMedium] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.StreakFloorsMedium, Rez.Drawables.StreakActiveMedium, Rez.Drawables.StreakStepsMedium, Rez.Drawables.StreakBodyMedium, Rez.Drawables.StreakBatteryLarge,
                        Rez.Drawables.StreakStressLarge, Rez.Drawables.StreakHeartLarge, Rez.Drawables.StreakFloorsLarge, Rez.Drawables.StreakActiveLarge, Rez.Drawables.StreakStepsLarge] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.StreakBodyLarge] as Array<ResourceId>)[i % 10];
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
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;
}
