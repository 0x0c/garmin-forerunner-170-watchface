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
    const PLATES = 2;

    // 1つの画像に並ぶ、常時表示の輪郭の数
    const LINES = 5;

    // ((((形 * 傾きの数 + 傾き) * 3 + 大きさ) * 3 + 太さ) * 7 + 板なら 数字 / 2、輪郭なら 5 + 数字 / 5。ナガレは傾き0だけ
    function digit(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.PlateStandardSlantedLightSmall0, Rez.Drawables.PlateStandardSlantedLightSmall2, Rez.Drawables.PlateStandardSlantedLightSmall4, Rez.Drawables.PlateStandardSlantedLightSmall6, Rez.Drawables.PlateStandardSlantedLightSmall8,
                        Rez.Drawables.LineStandardSlantedLightSmall0, Rez.Drawables.LineStandardSlantedLightSmall5, Rez.Drawables.PlateStandardSlantedRegularSmall0, Rez.Drawables.PlateStandardSlantedRegularSmall2, Rez.Drawables.PlateStandardSlantedRegularSmall4] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.PlateStandardSlantedRegularSmall6, Rez.Drawables.PlateStandardSlantedRegularSmall8, Rez.Drawables.LineStandardSlantedRegularSmall0, Rez.Drawables.LineStandardSlantedRegularSmall5, Rez.Drawables.PlateStandardSlantedBoldSmall0,
                        Rez.Drawables.PlateStandardSlantedBoldSmall2, Rez.Drawables.PlateStandardSlantedBoldSmall4, Rez.Drawables.PlateStandardSlantedBoldSmall6, Rez.Drawables.PlateStandardSlantedBoldSmall8, Rez.Drawables.LineStandardSlantedBoldSmall0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.LineStandardSlantedBoldSmall5, Rez.Drawables.PlateStandardSlantedLightMedium0, Rez.Drawables.PlateStandardSlantedLightMedium2, Rez.Drawables.PlateStandardSlantedLightMedium4, Rez.Drawables.PlateStandardSlantedLightMedium6,
                        Rez.Drawables.PlateStandardSlantedLightMedium8, Rez.Drawables.LineStandardSlantedLightMedium0, Rez.Drawables.LineStandardSlantedLightMedium5, Rez.Drawables.PlateStandardSlantedRegularMedium0, Rez.Drawables.PlateStandardSlantedRegularMedium2] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.PlateStandardSlantedRegularMedium4, Rez.Drawables.PlateStandardSlantedRegularMedium6, Rez.Drawables.PlateStandardSlantedRegularMedium8, Rez.Drawables.LineStandardSlantedRegularMedium0, Rez.Drawables.LineStandardSlantedRegularMedium5,
                        Rez.Drawables.PlateStandardSlantedBoldMedium0, Rez.Drawables.PlateStandardSlantedBoldMedium2, Rez.Drawables.PlateStandardSlantedBoldMedium4, Rez.Drawables.PlateStandardSlantedBoldMedium6, Rez.Drawables.PlateStandardSlantedBoldMedium8] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.LineStandardSlantedBoldMedium0, Rez.Drawables.LineStandardSlantedBoldMedium5, Rez.Drawables.PlateStandardSlantedLightLarge0, Rez.Drawables.PlateStandardSlantedLightLarge2, Rez.Drawables.PlateStandardSlantedLightLarge4,
                        Rez.Drawables.PlateStandardSlantedLightLarge6, Rez.Drawables.PlateStandardSlantedLightLarge8, Rez.Drawables.LineStandardSlantedLightLarge0, Rez.Drawables.LineStandardSlantedLightLarge5, Rez.Drawables.PlateStandardSlantedRegularLarge0] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.PlateStandardSlantedRegularLarge2, Rez.Drawables.PlateStandardSlantedRegularLarge4, Rez.Drawables.PlateStandardSlantedRegularLarge6, Rez.Drawables.PlateStandardSlantedRegularLarge8, Rez.Drawables.LineStandardSlantedRegularLarge0,
                        Rez.Drawables.LineStandardSlantedRegularLarge5, Rez.Drawables.PlateStandardSlantedBoldLarge0, Rez.Drawables.PlateStandardSlantedBoldLarge2, Rez.Drawables.PlateStandardSlantedBoldLarge4, Rez.Drawables.PlateStandardSlantedBoldLarge6] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.PlateStandardSlantedBoldLarge8, Rez.Drawables.LineStandardSlantedBoldLarge0, Rez.Drawables.LineStandardSlantedBoldLarge5, Rez.Drawables.PlateStandardUprightLightSmall0, Rez.Drawables.PlateStandardUprightLightSmall2,
                        Rez.Drawables.PlateStandardUprightLightSmall4, Rez.Drawables.PlateStandardUprightLightSmall6, Rez.Drawables.PlateStandardUprightLightSmall8, Rez.Drawables.LineStandardUprightLightSmall0, Rez.Drawables.LineStandardUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.PlateStandardUprightRegularSmall0, Rez.Drawables.PlateStandardUprightRegularSmall2, Rez.Drawables.PlateStandardUprightRegularSmall4, Rez.Drawables.PlateStandardUprightRegularSmall6, Rez.Drawables.PlateStandardUprightRegularSmall8,
                        Rez.Drawables.LineStandardUprightRegularSmall0, Rez.Drawables.LineStandardUprightRegularSmall5, Rez.Drawables.PlateStandardUprightBoldSmall0, Rez.Drawables.PlateStandardUprightBoldSmall2, Rez.Drawables.PlateStandardUprightBoldSmall4] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.PlateStandardUprightBoldSmall6, Rez.Drawables.PlateStandardUprightBoldSmall8, Rez.Drawables.LineStandardUprightBoldSmall0, Rez.Drawables.LineStandardUprightBoldSmall5, Rez.Drawables.PlateStandardUprightLightMedium0,
                        Rez.Drawables.PlateStandardUprightLightMedium2, Rez.Drawables.PlateStandardUprightLightMedium4, Rez.Drawables.PlateStandardUprightLightMedium6, Rez.Drawables.PlateStandardUprightLightMedium8, Rez.Drawables.LineStandardUprightLightMedium0] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.LineStandardUprightLightMedium5, Rez.Drawables.PlateStandardUprightRegularMedium0, Rez.Drawables.PlateStandardUprightRegularMedium2, Rez.Drawables.PlateStandardUprightRegularMedium4, Rez.Drawables.PlateStandardUprightRegularMedium6,
                        Rez.Drawables.PlateStandardUprightRegularMedium8, Rez.Drawables.LineStandardUprightRegularMedium0, Rez.Drawables.LineStandardUprightRegularMedium5, Rez.Drawables.PlateStandardUprightBoldMedium0, Rez.Drawables.PlateStandardUprightBoldMedium2] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.PlateStandardUprightBoldMedium4, Rez.Drawables.PlateStandardUprightBoldMedium6, Rez.Drawables.PlateStandardUprightBoldMedium8, Rez.Drawables.LineStandardUprightBoldMedium0, Rez.Drawables.LineStandardUprightBoldMedium5,
                        Rez.Drawables.PlateStandardUprightLightLarge0, Rez.Drawables.PlateStandardUprightLightLarge2, Rez.Drawables.PlateStandardUprightLightLarge4, Rez.Drawables.PlateStandardUprightLightLarge6, Rez.Drawables.PlateStandardUprightLightLarge8] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.LineStandardUprightLightLarge0, Rez.Drawables.LineStandardUprightLightLarge5, Rez.Drawables.PlateStandardUprightRegularLarge0, Rez.Drawables.PlateStandardUprightRegularLarge2, Rez.Drawables.PlateStandardUprightRegularLarge4,
                        Rez.Drawables.PlateStandardUprightRegularLarge6, Rez.Drawables.PlateStandardUprightRegularLarge8, Rez.Drawables.LineStandardUprightRegularLarge0, Rez.Drawables.LineStandardUprightRegularLarge5, Rez.Drawables.PlateStandardUprightBoldLarge0] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.PlateStandardUprightBoldLarge2, Rez.Drawables.PlateStandardUprightBoldLarge4, Rez.Drawables.PlateStandardUprightBoldLarge6, Rez.Drawables.PlateStandardUprightBoldLarge8, Rez.Drawables.LineStandardUprightBoldLarge0,
                        Rez.Drawables.LineStandardUprightBoldLarge5, Rez.Drawables.PlateChamferSlantedLightSmall0, Rez.Drawables.PlateChamferSlantedLightSmall2, Rez.Drawables.PlateChamferSlantedLightSmall4, Rez.Drawables.PlateChamferSlantedLightSmall6] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.PlateChamferSlantedLightSmall8, Rez.Drawables.LineChamferSlantedLightSmall0, Rez.Drawables.LineChamferSlantedLightSmall5, Rez.Drawables.PlateChamferSlantedRegularSmall0, Rez.Drawables.PlateChamferSlantedRegularSmall2,
                        Rez.Drawables.PlateChamferSlantedRegularSmall4, Rez.Drawables.PlateChamferSlantedRegularSmall6, Rez.Drawables.PlateChamferSlantedRegularSmall8, Rez.Drawables.LineChamferSlantedRegularSmall0, Rez.Drawables.LineChamferSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.PlateChamferSlantedBoldSmall0, Rez.Drawables.PlateChamferSlantedBoldSmall2, Rez.Drawables.PlateChamferSlantedBoldSmall4, Rez.Drawables.PlateChamferSlantedBoldSmall6, Rez.Drawables.PlateChamferSlantedBoldSmall8,
                        Rez.Drawables.LineChamferSlantedBoldSmall0, Rez.Drawables.LineChamferSlantedBoldSmall5, Rez.Drawables.PlateChamferSlantedLightMedium0, Rez.Drawables.PlateChamferSlantedLightMedium2, Rez.Drawables.PlateChamferSlantedLightMedium4] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.PlateChamferSlantedLightMedium6, Rez.Drawables.PlateChamferSlantedLightMedium8, Rez.Drawables.LineChamferSlantedLightMedium0, Rez.Drawables.LineChamferSlantedLightMedium5, Rez.Drawables.PlateChamferSlantedRegularMedium0,
                        Rez.Drawables.PlateChamferSlantedRegularMedium2, Rez.Drawables.PlateChamferSlantedRegularMedium4, Rez.Drawables.PlateChamferSlantedRegularMedium6, Rez.Drawables.PlateChamferSlantedRegularMedium8, Rez.Drawables.LineChamferSlantedRegularMedium0] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.LineChamferSlantedRegularMedium5, Rez.Drawables.PlateChamferSlantedBoldMedium0, Rez.Drawables.PlateChamferSlantedBoldMedium2, Rez.Drawables.PlateChamferSlantedBoldMedium4, Rez.Drawables.PlateChamferSlantedBoldMedium6,
                        Rez.Drawables.PlateChamferSlantedBoldMedium8, Rez.Drawables.LineChamferSlantedBoldMedium0, Rez.Drawables.LineChamferSlantedBoldMedium5, Rez.Drawables.PlateChamferSlantedLightLarge0, Rez.Drawables.PlateChamferSlantedLightLarge2] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.PlateChamferSlantedLightLarge4, Rez.Drawables.PlateChamferSlantedLightLarge6, Rez.Drawables.PlateChamferSlantedLightLarge8, Rez.Drawables.LineChamferSlantedLightLarge0, Rez.Drawables.LineChamferSlantedLightLarge5,
                        Rez.Drawables.PlateChamferSlantedRegularLarge0, Rez.Drawables.PlateChamferSlantedRegularLarge2, Rez.Drawables.PlateChamferSlantedRegularLarge4, Rez.Drawables.PlateChamferSlantedRegularLarge6, Rez.Drawables.PlateChamferSlantedRegularLarge8] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.LineChamferSlantedRegularLarge0, Rez.Drawables.LineChamferSlantedRegularLarge5, Rez.Drawables.PlateChamferSlantedBoldLarge0, Rez.Drawables.PlateChamferSlantedBoldLarge2, Rez.Drawables.PlateChamferSlantedBoldLarge4,
                        Rez.Drawables.PlateChamferSlantedBoldLarge6, Rez.Drawables.PlateChamferSlantedBoldLarge8, Rez.Drawables.LineChamferSlantedBoldLarge0, Rez.Drawables.LineChamferSlantedBoldLarge5, Rez.Drawables.PlateChamferUprightLightSmall0] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.PlateChamferUprightLightSmall2, Rez.Drawables.PlateChamferUprightLightSmall4, Rez.Drawables.PlateChamferUprightLightSmall6, Rez.Drawables.PlateChamferUprightLightSmall8, Rez.Drawables.LineChamferUprightLightSmall0,
                        Rez.Drawables.LineChamferUprightLightSmall5, Rez.Drawables.PlateChamferUprightRegularSmall0, Rez.Drawables.PlateChamferUprightRegularSmall2, Rez.Drawables.PlateChamferUprightRegularSmall4, Rez.Drawables.PlateChamferUprightRegularSmall6] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.PlateChamferUprightRegularSmall8, Rez.Drawables.LineChamferUprightRegularSmall0, Rez.Drawables.LineChamferUprightRegularSmall5, Rez.Drawables.PlateChamferUprightBoldSmall0, Rez.Drawables.PlateChamferUprightBoldSmall2,
                        Rez.Drawables.PlateChamferUprightBoldSmall4, Rez.Drawables.PlateChamferUprightBoldSmall6, Rez.Drawables.PlateChamferUprightBoldSmall8, Rez.Drawables.LineChamferUprightBoldSmall0, Rez.Drawables.LineChamferUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.PlateChamferUprightLightMedium0, Rez.Drawables.PlateChamferUprightLightMedium2, Rez.Drawables.PlateChamferUprightLightMedium4, Rez.Drawables.PlateChamferUprightLightMedium6, Rez.Drawables.PlateChamferUprightLightMedium8,
                        Rez.Drawables.LineChamferUprightLightMedium0, Rez.Drawables.LineChamferUprightLightMedium5, Rez.Drawables.PlateChamferUprightRegularMedium0, Rez.Drawables.PlateChamferUprightRegularMedium2, Rez.Drawables.PlateChamferUprightRegularMedium4] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.PlateChamferUprightRegularMedium6, Rez.Drawables.PlateChamferUprightRegularMedium8, Rez.Drawables.LineChamferUprightRegularMedium0, Rez.Drawables.LineChamferUprightRegularMedium5, Rez.Drawables.PlateChamferUprightBoldMedium0,
                        Rez.Drawables.PlateChamferUprightBoldMedium2, Rez.Drawables.PlateChamferUprightBoldMedium4, Rez.Drawables.PlateChamferUprightBoldMedium6, Rez.Drawables.PlateChamferUprightBoldMedium8, Rez.Drawables.LineChamferUprightBoldMedium0] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.LineChamferUprightBoldMedium5, Rez.Drawables.PlateChamferUprightLightLarge0, Rez.Drawables.PlateChamferUprightLightLarge2, Rez.Drawables.PlateChamferUprightLightLarge4, Rez.Drawables.PlateChamferUprightLightLarge6,
                        Rez.Drawables.PlateChamferUprightLightLarge8, Rez.Drawables.LineChamferUprightLightLarge0, Rez.Drawables.LineChamferUprightLightLarge5, Rez.Drawables.PlateChamferUprightRegularLarge0, Rez.Drawables.PlateChamferUprightRegularLarge2] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.PlateChamferUprightRegularLarge4, Rez.Drawables.PlateChamferUprightRegularLarge6, Rez.Drawables.PlateChamferUprightRegularLarge8, Rez.Drawables.LineChamferUprightRegularLarge0, Rez.Drawables.LineChamferUprightRegularLarge5,
                        Rez.Drawables.PlateChamferUprightBoldLarge0, Rez.Drawables.PlateChamferUprightBoldLarge2, Rez.Drawables.PlateChamferUprightBoldLarge4, Rez.Drawables.PlateChamferUprightBoldLarge6, Rez.Drawables.PlateChamferUprightBoldLarge8] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.LineChamferUprightBoldLarge0, Rez.Drawables.LineChamferUprightBoldLarge5, Rez.Drawables.PlatePixelSlantedLightSmall0, Rez.Drawables.PlatePixelSlantedLightSmall2, Rez.Drawables.PlatePixelSlantedLightSmall4,
                        Rez.Drawables.PlatePixelSlantedLightSmall6, Rez.Drawables.PlatePixelSlantedLightSmall8, Rez.Drawables.LinePixelSlantedLightSmall0, Rez.Drawables.LinePixelSlantedLightSmall5, Rez.Drawables.PlatePixelSlantedRegularSmall0] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.PlatePixelSlantedRegularSmall2, Rez.Drawables.PlatePixelSlantedRegularSmall4, Rez.Drawables.PlatePixelSlantedRegularSmall6, Rez.Drawables.PlatePixelSlantedRegularSmall8, Rez.Drawables.LinePixelSlantedRegularSmall0,
                        Rez.Drawables.LinePixelSlantedRegularSmall5, Rez.Drawables.PlatePixelSlantedBoldSmall0, Rez.Drawables.PlatePixelSlantedBoldSmall2, Rez.Drawables.PlatePixelSlantedBoldSmall4, Rez.Drawables.PlatePixelSlantedBoldSmall6] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.PlatePixelSlantedBoldSmall8, Rez.Drawables.LinePixelSlantedBoldSmall0, Rez.Drawables.LinePixelSlantedBoldSmall5, Rez.Drawables.PlatePixelSlantedLightMedium0, Rez.Drawables.PlatePixelSlantedLightMedium2,
                        Rez.Drawables.PlatePixelSlantedLightMedium4, Rez.Drawables.PlatePixelSlantedLightMedium6, Rez.Drawables.PlatePixelSlantedLightMedium8, Rez.Drawables.LinePixelSlantedLightMedium0, Rez.Drawables.LinePixelSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.PlatePixelSlantedRegularMedium0, Rez.Drawables.PlatePixelSlantedRegularMedium2, Rez.Drawables.PlatePixelSlantedRegularMedium4, Rez.Drawables.PlatePixelSlantedRegularMedium6, Rez.Drawables.PlatePixelSlantedRegularMedium8,
                        Rez.Drawables.LinePixelSlantedRegularMedium0, Rez.Drawables.LinePixelSlantedRegularMedium5, Rez.Drawables.PlatePixelSlantedBoldMedium0, Rez.Drawables.PlatePixelSlantedBoldMedium2, Rez.Drawables.PlatePixelSlantedBoldMedium4] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.PlatePixelSlantedBoldMedium6, Rez.Drawables.PlatePixelSlantedBoldMedium8, Rez.Drawables.LinePixelSlantedBoldMedium0, Rez.Drawables.LinePixelSlantedBoldMedium5, Rez.Drawables.PlatePixelSlantedLightLarge0,
                        Rez.Drawables.PlatePixelSlantedLightLarge2, Rez.Drawables.PlatePixelSlantedLightLarge4, Rez.Drawables.PlatePixelSlantedLightLarge6, Rez.Drawables.PlatePixelSlantedLightLarge8, Rez.Drawables.LinePixelSlantedLightLarge0] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.LinePixelSlantedLightLarge5, Rez.Drawables.PlatePixelSlantedRegularLarge0, Rez.Drawables.PlatePixelSlantedRegularLarge2, Rez.Drawables.PlatePixelSlantedRegularLarge4, Rez.Drawables.PlatePixelSlantedRegularLarge6,
                        Rez.Drawables.PlatePixelSlantedRegularLarge8, Rez.Drawables.LinePixelSlantedRegularLarge0, Rez.Drawables.LinePixelSlantedRegularLarge5, Rez.Drawables.PlatePixelSlantedBoldLarge0, Rez.Drawables.PlatePixelSlantedBoldLarge2] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.PlatePixelSlantedBoldLarge4, Rez.Drawables.PlatePixelSlantedBoldLarge6, Rez.Drawables.PlatePixelSlantedBoldLarge8, Rez.Drawables.LinePixelSlantedBoldLarge0, Rez.Drawables.LinePixelSlantedBoldLarge5,
                        Rez.Drawables.PlatePixelUprightLightSmall0, Rez.Drawables.PlatePixelUprightLightSmall2, Rez.Drawables.PlatePixelUprightLightSmall4, Rez.Drawables.PlatePixelUprightLightSmall6, Rez.Drawables.PlatePixelUprightLightSmall8] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.LinePixelUprightLightSmall0, Rez.Drawables.LinePixelUprightLightSmall5, Rez.Drawables.PlatePixelUprightRegularSmall0, Rez.Drawables.PlatePixelUprightRegularSmall2, Rez.Drawables.PlatePixelUprightRegularSmall4,
                        Rez.Drawables.PlatePixelUprightRegularSmall6, Rez.Drawables.PlatePixelUprightRegularSmall8, Rez.Drawables.LinePixelUprightRegularSmall0, Rez.Drawables.LinePixelUprightRegularSmall5, Rez.Drawables.PlatePixelUprightBoldSmall0] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.PlatePixelUprightBoldSmall2, Rez.Drawables.PlatePixelUprightBoldSmall4, Rez.Drawables.PlatePixelUprightBoldSmall6, Rez.Drawables.PlatePixelUprightBoldSmall8, Rez.Drawables.LinePixelUprightBoldSmall0,
                        Rez.Drawables.LinePixelUprightBoldSmall5, Rez.Drawables.PlatePixelUprightLightMedium0, Rez.Drawables.PlatePixelUprightLightMedium2, Rez.Drawables.PlatePixelUprightLightMedium4, Rez.Drawables.PlatePixelUprightLightMedium6] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.PlatePixelUprightLightMedium8, Rez.Drawables.LinePixelUprightLightMedium0, Rez.Drawables.LinePixelUprightLightMedium5, Rez.Drawables.PlatePixelUprightRegularMedium0, Rez.Drawables.PlatePixelUprightRegularMedium2,
                        Rez.Drawables.PlatePixelUprightRegularMedium4, Rez.Drawables.PlatePixelUprightRegularMedium6, Rez.Drawables.PlatePixelUprightRegularMedium8, Rez.Drawables.LinePixelUprightRegularMedium0, Rez.Drawables.LinePixelUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.PlatePixelUprightBoldMedium0, Rez.Drawables.PlatePixelUprightBoldMedium2, Rez.Drawables.PlatePixelUprightBoldMedium4, Rez.Drawables.PlatePixelUprightBoldMedium6, Rez.Drawables.PlatePixelUprightBoldMedium8,
                        Rez.Drawables.LinePixelUprightBoldMedium0, Rez.Drawables.LinePixelUprightBoldMedium5, Rez.Drawables.PlatePixelUprightLightLarge0, Rez.Drawables.PlatePixelUprightLightLarge2, Rez.Drawables.PlatePixelUprightLightLarge4] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.PlatePixelUprightLightLarge6, Rez.Drawables.PlatePixelUprightLightLarge8, Rez.Drawables.LinePixelUprightLightLarge0, Rez.Drawables.LinePixelUprightLightLarge5, Rez.Drawables.PlatePixelUprightRegularLarge0,
                        Rez.Drawables.PlatePixelUprightRegularLarge2, Rez.Drawables.PlatePixelUprightRegularLarge4, Rez.Drawables.PlatePixelUprightRegularLarge6, Rez.Drawables.PlatePixelUprightRegularLarge8, Rez.Drawables.LinePixelUprightRegularLarge0] as Array<ResourceId>)[i % 10];
            case 37:
                return ([Rez.Drawables.LinePixelUprightRegularLarge5, Rez.Drawables.PlatePixelUprightBoldLarge0, Rez.Drawables.PlatePixelUprightBoldLarge2, Rez.Drawables.PlatePixelUprightBoldLarge4, Rez.Drawables.PlatePixelUprightBoldLarge6,
                        Rez.Drawables.PlatePixelUprightBoldLarge8, Rez.Drawables.LinePixelUprightBoldLarge0, Rez.Drawables.LinePixelUprightBoldLarge5, Rez.Drawables.PlateInlineSlantedLightSmall0, Rez.Drawables.PlateInlineSlantedLightSmall2] as Array<ResourceId>)[i % 10];
            case 38:
                return ([Rez.Drawables.PlateInlineSlantedLightSmall4, Rez.Drawables.PlateInlineSlantedLightSmall6, Rez.Drawables.PlateInlineSlantedLightSmall8, Rez.Drawables.LineInlineSlantedLightSmall0, Rez.Drawables.LineInlineSlantedLightSmall5,
                        Rez.Drawables.PlateInlineSlantedRegularSmall0, Rez.Drawables.PlateInlineSlantedRegularSmall2, Rez.Drawables.PlateInlineSlantedRegularSmall4, Rez.Drawables.PlateInlineSlantedRegularSmall6, Rez.Drawables.PlateInlineSlantedRegularSmall8] as Array<ResourceId>)[i % 10];
            case 39:
                return ([Rez.Drawables.LineInlineSlantedRegularSmall0, Rez.Drawables.LineInlineSlantedRegularSmall5, Rez.Drawables.PlateInlineSlantedBoldSmall0, Rez.Drawables.PlateInlineSlantedBoldSmall2, Rez.Drawables.PlateInlineSlantedBoldSmall4,
                        Rez.Drawables.PlateInlineSlantedBoldSmall6, Rez.Drawables.PlateInlineSlantedBoldSmall8, Rez.Drawables.LineInlineSlantedBoldSmall0, Rez.Drawables.LineInlineSlantedBoldSmall5, Rez.Drawables.PlateInlineSlantedLightMedium0] as Array<ResourceId>)[i % 10];
            case 40:
                return ([Rez.Drawables.PlateInlineSlantedLightMedium2, Rez.Drawables.PlateInlineSlantedLightMedium4, Rez.Drawables.PlateInlineSlantedLightMedium6, Rez.Drawables.PlateInlineSlantedLightMedium8, Rez.Drawables.LineInlineSlantedLightMedium0,
                        Rez.Drawables.LineInlineSlantedLightMedium5, Rez.Drawables.PlateInlineSlantedRegularMedium0, Rez.Drawables.PlateInlineSlantedRegularMedium2, Rez.Drawables.PlateInlineSlantedRegularMedium4, Rez.Drawables.PlateInlineSlantedRegularMedium6] as Array<ResourceId>)[i % 10];
            case 41:
                return ([Rez.Drawables.PlateInlineSlantedRegularMedium8, Rez.Drawables.LineInlineSlantedRegularMedium0, Rez.Drawables.LineInlineSlantedRegularMedium5, Rez.Drawables.PlateInlineSlantedBoldMedium0, Rez.Drawables.PlateInlineSlantedBoldMedium2,
                        Rez.Drawables.PlateInlineSlantedBoldMedium4, Rez.Drawables.PlateInlineSlantedBoldMedium6, Rez.Drawables.PlateInlineSlantedBoldMedium8, Rez.Drawables.LineInlineSlantedBoldMedium0, Rez.Drawables.LineInlineSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([Rez.Drawables.PlateInlineSlantedLightLarge0, Rez.Drawables.PlateInlineSlantedLightLarge2, Rez.Drawables.PlateInlineSlantedLightLarge4, Rez.Drawables.PlateInlineSlantedLightLarge6, Rez.Drawables.PlateInlineSlantedLightLarge8,
                        Rez.Drawables.LineInlineSlantedLightLarge0, Rez.Drawables.LineInlineSlantedLightLarge5, Rez.Drawables.PlateInlineSlantedRegularLarge0, Rez.Drawables.PlateInlineSlantedRegularLarge2, Rez.Drawables.PlateInlineSlantedRegularLarge4] as Array<ResourceId>)[i % 10];
            case 43:
                return ([Rez.Drawables.PlateInlineSlantedRegularLarge6, Rez.Drawables.PlateInlineSlantedRegularLarge8, Rez.Drawables.LineInlineSlantedRegularLarge0, Rez.Drawables.LineInlineSlantedRegularLarge5, Rez.Drawables.PlateInlineSlantedBoldLarge0,
                        Rez.Drawables.PlateInlineSlantedBoldLarge2, Rez.Drawables.PlateInlineSlantedBoldLarge4, Rez.Drawables.PlateInlineSlantedBoldLarge6, Rez.Drawables.PlateInlineSlantedBoldLarge8, Rez.Drawables.LineInlineSlantedBoldLarge0] as Array<ResourceId>)[i % 10];
            case 44:
                return ([Rez.Drawables.LineInlineSlantedBoldLarge5, Rez.Drawables.PlateInlineUprightLightSmall0, Rez.Drawables.PlateInlineUprightLightSmall2, Rez.Drawables.PlateInlineUprightLightSmall4, Rez.Drawables.PlateInlineUprightLightSmall6,
                        Rez.Drawables.PlateInlineUprightLightSmall8, Rez.Drawables.LineInlineUprightLightSmall0, Rez.Drawables.LineInlineUprightLightSmall5, Rez.Drawables.PlateInlineUprightRegularSmall0, Rez.Drawables.PlateInlineUprightRegularSmall2] as Array<ResourceId>)[i % 10];
            case 45:
                return ([Rez.Drawables.PlateInlineUprightRegularSmall4, Rez.Drawables.PlateInlineUprightRegularSmall6, Rez.Drawables.PlateInlineUprightRegularSmall8, Rez.Drawables.LineInlineUprightRegularSmall0, Rez.Drawables.LineInlineUprightRegularSmall5,
                        Rez.Drawables.PlateInlineUprightBoldSmall0, Rez.Drawables.PlateInlineUprightBoldSmall2, Rez.Drawables.PlateInlineUprightBoldSmall4, Rez.Drawables.PlateInlineUprightBoldSmall6, Rez.Drawables.PlateInlineUprightBoldSmall8] as Array<ResourceId>)[i % 10];
            case 46:
                return ([Rez.Drawables.LineInlineUprightBoldSmall0, Rez.Drawables.LineInlineUprightBoldSmall5, Rez.Drawables.PlateInlineUprightLightMedium0, Rez.Drawables.PlateInlineUprightLightMedium2, Rez.Drawables.PlateInlineUprightLightMedium4,
                        Rez.Drawables.PlateInlineUprightLightMedium6, Rez.Drawables.PlateInlineUprightLightMedium8, Rez.Drawables.LineInlineUprightLightMedium0, Rez.Drawables.LineInlineUprightLightMedium5, Rez.Drawables.PlateInlineUprightRegularMedium0] as Array<ResourceId>)[i % 10];
            case 47:
                return ([Rez.Drawables.PlateInlineUprightRegularMedium2, Rez.Drawables.PlateInlineUprightRegularMedium4, Rez.Drawables.PlateInlineUprightRegularMedium6, Rez.Drawables.PlateInlineUprightRegularMedium8, Rez.Drawables.LineInlineUprightRegularMedium0,
                        Rez.Drawables.LineInlineUprightRegularMedium5, Rez.Drawables.PlateInlineUprightBoldMedium0, Rez.Drawables.PlateInlineUprightBoldMedium2, Rez.Drawables.PlateInlineUprightBoldMedium4, Rez.Drawables.PlateInlineUprightBoldMedium6] as Array<ResourceId>)[i % 10];
            case 48:
                return ([Rez.Drawables.PlateInlineUprightBoldMedium8, Rez.Drawables.LineInlineUprightBoldMedium0, Rez.Drawables.LineInlineUprightBoldMedium5, Rez.Drawables.PlateInlineUprightLightLarge0, Rez.Drawables.PlateInlineUprightLightLarge2,
                        Rez.Drawables.PlateInlineUprightLightLarge4, Rez.Drawables.PlateInlineUprightLightLarge6, Rez.Drawables.PlateInlineUprightLightLarge8, Rez.Drawables.LineInlineUprightLightLarge0, Rez.Drawables.LineInlineUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 49:
                return ([Rez.Drawables.PlateInlineUprightRegularLarge0, Rez.Drawables.PlateInlineUprightRegularLarge2, Rez.Drawables.PlateInlineUprightRegularLarge4, Rez.Drawables.PlateInlineUprightRegularLarge6, Rez.Drawables.PlateInlineUprightRegularLarge8,
                        Rez.Drawables.LineInlineUprightRegularLarge0, Rez.Drawables.LineInlineUprightRegularLarge5, Rez.Drawables.PlateInlineUprightBoldLarge0, Rez.Drawables.PlateInlineUprightBoldLarge2, Rez.Drawables.PlateInlineUprightBoldLarge4] as Array<ResourceId>)[i % 10];
            case 50:
                return ([Rez.Drawables.PlateInlineUprightBoldLarge6, Rez.Drawables.PlateInlineUprightBoldLarge8, Rez.Drawables.LineInlineUprightBoldLarge0, Rez.Drawables.LineInlineUprightBoldLarge5, Rez.Drawables.PlateShadowSlantedLightSmall0,
                        Rez.Drawables.PlateShadowSlantedLightSmall2, Rez.Drawables.PlateShadowSlantedLightSmall4, Rez.Drawables.PlateShadowSlantedLightSmall6, Rez.Drawables.PlateShadowSlantedLightSmall8, Rez.Drawables.LineShadowSlantedLightSmall0] as Array<ResourceId>)[i % 10];
            case 51:
                return ([Rez.Drawables.LineShadowSlantedLightSmall5, Rez.Drawables.PlateShadowSlantedRegularSmall0, Rez.Drawables.PlateShadowSlantedRegularSmall2, Rez.Drawables.PlateShadowSlantedRegularSmall4, Rez.Drawables.PlateShadowSlantedRegularSmall6,
                        Rez.Drawables.PlateShadowSlantedRegularSmall8, Rez.Drawables.LineShadowSlantedRegularSmall0, Rez.Drawables.LineShadowSlantedRegularSmall5, Rez.Drawables.PlateShadowSlantedBoldSmall0, Rez.Drawables.PlateShadowSlantedBoldSmall2] as Array<ResourceId>)[i % 10];
            case 52:
                return ([Rez.Drawables.PlateShadowSlantedBoldSmall4, Rez.Drawables.PlateShadowSlantedBoldSmall6, Rez.Drawables.PlateShadowSlantedBoldSmall8, Rez.Drawables.LineShadowSlantedBoldSmall0, Rez.Drawables.LineShadowSlantedBoldSmall5,
                        Rez.Drawables.PlateShadowSlantedLightMedium0, Rez.Drawables.PlateShadowSlantedLightMedium2, Rez.Drawables.PlateShadowSlantedLightMedium4, Rez.Drawables.PlateShadowSlantedLightMedium6, Rez.Drawables.PlateShadowSlantedLightMedium8] as Array<ResourceId>)[i % 10];
            case 53:
                return ([Rez.Drawables.LineShadowSlantedLightMedium0, Rez.Drawables.LineShadowSlantedLightMedium5, Rez.Drawables.PlateShadowSlantedRegularMedium0, Rez.Drawables.PlateShadowSlantedRegularMedium2, Rez.Drawables.PlateShadowSlantedRegularMedium4,
                        Rez.Drawables.PlateShadowSlantedRegularMedium6, Rez.Drawables.PlateShadowSlantedRegularMedium8, Rez.Drawables.LineShadowSlantedRegularMedium0, Rez.Drawables.LineShadowSlantedRegularMedium5, Rez.Drawables.PlateShadowSlantedBoldMedium0] as Array<ResourceId>)[i % 10];
            case 54:
                return ([Rez.Drawables.PlateShadowSlantedBoldMedium2, Rez.Drawables.PlateShadowSlantedBoldMedium4, Rez.Drawables.PlateShadowSlantedBoldMedium6, Rez.Drawables.PlateShadowSlantedBoldMedium8, Rez.Drawables.LineShadowSlantedBoldMedium0,
                        Rez.Drawables.LineShadowSlantedBoldMedium5, Rez.Drawables.PlateShadowSlantedLightLarge0, Rez.Drawables.PlateShadowSlantedLightLarge2, Rez.Drawables.PlateShadowSlantedLightLarge4, Rez.Drawables.PlateShadowSlantedLightLarge6] as Array<ResourceId>)[i % 10];
            case 55:
                return ([Rez.Drawables.PlateShadowSlantedLightLarge8, Rez.Drawables.LineShadowSlantedLightLarge0, Rez.Drawables.LineShadowSlantedLightLarge5, Rez.Drawables.PlateShadowSlantedRegularLarge0, Rez.Drawables.PlateShadowSlantedRegularLarge2,
                        Rez.Drawables.PlateShadowSlantedRegularLarge4, Rez.Drawables.PlateShadowSlantedRegularLarge6, Rez.Drawables.PlateShadowSlantedRegularLarge8, Rez.Drawables.LineShadowSlantedRegularLarge0, Rez.Drawables.LineShadowSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 56:
                return ([Rez.Drawables.PlateShadowSlantedBoldLarge0, Rez.Drawables.PlateShadowSlantedBoldLarge2, Rez.Drawables.PlateShadowSlantedBoldLarge4, Rez.Drawables.PlateShadowSlantedBoldLarge6, Rez.Drawables.PlateShadowSlantedBoldLarge8,
                        Rez.Drawables.LineShadowSlantedBoldLarge0, Rez.Drawables.LineShadowSlantedBoldLarge5, Rez.Drawables.PlateShadowUprightLightSmall0, Rez.Drawables.PlateShadowUprightLightSmall2, Rez.Drawables.PlateShadowUprightLightSmall4] as Array<ResourceId>)[i % 10];
            case 57:
                return ([Rez.Drawables.PlateShadowUprightLightSmall6, Rez.Drawables.PlateShadowUprightLightSmall8, Rez.Drawables.LineShadowUprightLightSmall0, Rez.Drawables.LineShadowUprightLightSmall5, Rez.Drawables.PlateShadowUprightRegularSmall0,
                        Rez.Drawables.PlateShadowUprightRegularSmall2, Rez.Drawables.PlateShadowUprightRegularSmall4, Rez.Drawables.PlateShadowUprightRegularSmall6, Rez.Drawables.PlateShadowUprightRegularSmall8, Rez.Drawables.LineShadowUprightRegularSmall0] as Array<ResourceId>)[i % 10];
            case 58:
                return ([Rez.Drawables.LineShadowUprightRegularSmall5, Rez.Drawables.PlateShadowUprightBoldSmall0, Rez.Drawables.PlateShadowUprightBoldSmall2, Rez.Drawables.PlateShadowUprightBoldSmall4, Rez.Drawables.PlateShadowUprightBoldSmall6,
                        Rez.Drawables.PlateShadowUprightBoldSmall8, Rez.Drawables.LineShadowUprightBoldSmall0, Rez.Drawables.LineShadowUprightBoldSmall5, Rez.Drawables.PlateShadowUprightLightMedium0, Rez.Drawables.PlateShadowUprightLightMedium2] as Array<ResourceId>)[i % 10];
            case 59:
                return ([Rez.Drawables.PlateShadowUprightLightMedium4, Rez.Drawables.PlateShadowUprightLightMedium6, Rez.Drawables.PlateShadowUprightLightMedium8, Rez.Drawables.LineShadowUprightLightMedium0, Rez.Drawables.LineShadowUprightLightMedium5,
                        Rez.Drawables.PlateShadowUprightRegularMedium0, Rez.Drawables.PlateShadowUprightRegularMedium2, Rez.Drawables.PlateShadowUprightRegularMedium4, Rez.Drawables.PlateShadowUprightRegularMedium6, Rez.Drawables.PlateShadowUprightRegularMedium8] as Array<ResourceId>)[i % 10];
            case 60:
                return ([Rez.Drawables.LineShadowUprightRegularMedium0, Rez.Drawables.LineShadowUprightRegularMedium5, Rez.Drawables.PlateShadowUprightBoldMedium0, Rez.Drawables.PlateShadowUprightBoldMedium2, Rez.Drawables.PlateShadowUprightBoldMedium4,
                        Rez.Drawables.PlateShadowUprightBoldMedium6, Rez.Drawables.PlateShadowUprightBoldMedium8, Rez.Drawables.LineShadowUprightBoldMedium0, Rez.Drawables.LineShadowUprightBoldMedium5, Rez.Drawables.PlateShadowUprightLightLarge0] as Array<ResourceId>)[i % 10];
            case 61:
                return ([Rez.Drawables.PlateShadowUprightLightLarge2, Rez.Drawables.PlateShadowUprightLightLarge4, Rez.Drawables.PlateShadowUprightLightLarge6, Rez.Drawables.PlateShadowUprightLightLarge8, Rez.Drawables.LineShadowUprightLightLarge0,
                        Rez.Drawables.LineShadowUprightLightLarge5, Rez.Drawables.PlateShadowUprightRegularLarge0, Rez.Drawables.PlateShadowUprightRegularLarge2, Rez.Drawables.PlateShadowUprightRegularLarge4, Rez.Drawables.PlateShadowUprightRegularLarge6] as Array<ResourceId>)[i % 10];
            case 62:
                return ([Rez.Drawables.PlateShadowUprightRegularLarge8, Rez.Drawables.LineShadowUprightRegularLarge0, Rez.Drawables.LineShadowUprightRegularLarge5, Rez.Drawables.PlateShadowUprightBoldLarge0, Rez.Drawables.PlateShadowUprightBoldLarge2,
                        Rez.Drawables.PlateShadowUprightBoldLarge4, Rez.Drawables.PlateShadowUprightBoldLarge6, Rez.Drawables.PlateShadowUprightBoldLarge8, Rez.Drawables.LineShadowUprightBoldLarge0, Rez.Drawables.LineShadowUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 63:
                return ([Rez.Drawables.PlateHalftoneSlantedLightSmall0, Rez.Drawables.PlateHalftoneSlantedLightSmall2, Rez.Drawables.PlateHalftoneSlantedLightSmall4, Rez.Drawables.PlateHalftoneSlantedLightSmall6, Rez.Drawables.PlateHalftoneSlantedLightSmall8,
                        Rez.Drawables.LineHalftoneSlantedLightSmall0, Rez.Drawables.LineHalftoneSlantedLightSmall5, Rez.Drawables.PlateHalftoneSlantedRegularSmall0, Rez.Drawables.PlateHalftoneSlantedRegularSmall2, Rez.Drawables.PlateHalftoneSlantedRegularSmall4] as Array<ResourceId>)[i % 10];
            case 64:
                return ([Rez.Drawables.PlateHalftoneSlantedRegularSmall6, Rez.Drawables.PlateHalftoneSlantedRegularSmall8, Rez.Drawables.LineHalftoneSlantedRegularSmall0, Rez.Drawables.LineHalftoneSlantedRegularSmall5, Rez.Drawables.PlateHalftoneSlantedBoldSmall0,
                        Rez.Drawables.PlateHalftoneSlantedBoldSmall2, Rez.Drawables.PlateHalftoneSlantedBoldSmall4, Rez.Drawables.PlateHalftoneSlantedBoldSmall6, Rez.Drawables.PlateHalftoneSlantedBoldSmall8, Rez.Drawables.LineHalftoneSlantedBoldSmall0] as Array<ResourceId>)[i % 10];
            case 65:
                return ([Rez.Drawables.LineHalftoneSlantedBoldSmall5, Rez.Drawables.PlateHalftoneSlantedLightMedium0, Rez.Drawables.PlateHalftoneSlantedLightMedium2, Rez.Drawables.PlateHalftoneSlantedLightMedium4, Rez.Drawables.PlateHalftoneSlantedLightMedium6,
                        Rez.Drawables.PlateHalftoneSlantedLightMedium8, Rez.Drawables.LineHalftoneSlantedLightMedium0, Rez.Drawables.LineHalftoneSlantedLightMedium5, Rez.Drawables.PlateHalftoneSlantedRegularMedium0, Rez.Drawables.PlateHalftoneSlantedRegularMedium2] as Array<ResourceId>)[i % 10];
            case 66:
                return ([Rez.Drawables.PlateHalftoneSlantedRegularMedium4, Rez.Drawables.PlateHalftoneSlantedRegularMedium6, Rez.Drawables.PlateHalftoneSlantedRegularMedium8, Rez.Drawables.LineHalftoneSlantedRegularMedium0, Rez.Drawables.LineHalftoneSlantedRegularMedium5,
                        Rez.Drawables.PlateHalftoneSlantedBoldMedium0, Rez.Drawables.PlateHalftoneSlantedBoldMedium2, Rez.Drawables.PlateHalftoneSlantedBoldMedium4, Rez.Drawables.PlateHalftoneSlantedBoldMedium6, Rez.Drawables.PlateHalftoneSlantedBoldMedium8] as Array<ResourceId>)[i % 10];
            case 67:
                return ([Rez.Drawables.LineHalftoneSlantedBoldMedium0, Rez.Drawables.LineHalftoneSlantedBoldMedium5, Rez.Drawables.PlateHalftoneSlantedLightLarge0, Rez.Drawables.PlateHalftoneSlantedLightLarge2, Rez.Drawables.PlateHalftoneSlantedLightLarge4,
                        Rez.Drawables.PlateHalftoneSlantedLightLarge6, Rez.Drawables.PlateHalftoneSlantedLightLarge8, Rez.Drawables.LineHalftoneSlantedLightLarge0, Rez.Drawables.LineHalftoneSlantedLightLarge5, Rez.Drawables.PlateHalftoneSlantedRegularLarge0] as Array<ResourceId>)[i % 10];
            case 68:
                return ([Rez.Drawables.PlateHalftoneSlantedRegularLarge2, Rez.Drawables.PlateHalftoneSlantedRegularLarge4, Rez.Drawables.PlateHalftoneSlantedRegularLarge6, Rez.Drawables.PlateHalftoneSlantedRegularLarge8, Rez.Drawables.LineHalftoneSlantedRegularLarge0,
                        Rez.Drawables.LineHalftoneSlantedRegularLarge5, Rez.Drawables.PlateHalftoneSlantedBoldLarge0, Rez.Drawables.PlateHalftoneSlantedBoldLarge2, Rez.Drawables.PlateHalftoneSlantedBoldLarge4, Rez.Drawables.PlateHalftoneSlantedBoldLarge6] as Array<ResourceId>)[i % 10];
            case 69:
                return ([Rez.Drawables.PlateHalftoneSlantedBoldLarge8, Rez.Drawables.LineHalftoneSlantedBoldLarge0, Rez.Drawables.LineHalftoneSlantedBoldLarge5, Rez.Drawables.PlateHalftoneUprightLightSmall0, Rez.Drawables.PlateHalftoneUprightLightSmall2,
                        Rez.Drawables.PlateHalftoneUprightLightSmall4, Rez.Drawables.PlateHalftoneUprightLightSmall6, Rez.Drawables.PlateHalftoneUprightLightSmall8, Rez.Drawables.LineHalftoneUprightLightSmall0, Rez.Drawables.LineHalftoneUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 70:
                return ([Rez.Drawables.PlateHalftoneUprightRegularSmall0, Rez.Drawables.PlateHalftoneUprightRegularSmall2, Rez.Drawables.PlateHalftoneUprightRegularSmall4, Rez.Drawables.PlateHalftoneUprightRegularSmall6, Rez.Drawables.PlateHalftoneUprightRegularSmall8,
                        Rez.Drawables.LineHalftoneUprightRegularSmall0, Rez.Drawables.LineHalftoneUprightRegularSmall5, Rez.Drawables.PlateHalftoneUprightBoldSmall0, Rez.Drawables.PlateHalftoneUprightBoldSmall2, Rez.Drawables.PlateHalftoneUprightBoldSmall4] as Array<ResourceId>)[i % 10];
            case 71:
                return ([Rez.Drawables.PlateHalftoneUprightBoldSmall6, Rez.Drawables.PlateHalftoneUprightBoldSmall8, Rez.Drawables.LineHalftoneUprightBoldSmall0, Rez.Drawables.LineHalftoneUprightBoldSmall5, Rez.Drawables.PlateHalftoneUprightLightMedium0,
                        Rez.Drawables.PlateHalftoneUprightLightMedium2, Rez.Drawables.PlateHalftoneUprightLightMedium4, Rez.Drawables.PlateHalftoneUprightLightMedium6, Rez.Drawables.PlateHalftoneUprightLightMedium8, Rez.Drawables.LineHalftoneUprightLightMedium0] as Array<ResourceId>)[i % 10];
            case 72:
                return ([Rez.Drawables.LineHalftoneUprightLightMedium5, Rez.Drawables.PlateHalftoneUprightRegularMedium0, Rez.Drawables.PlateHalftoneUprightRegularMedium2, Rez.Drawables.PlateHalftoneUprightRegularMedium4, Rez.Drawables.PlateHalftoneUprightRegularMedium6,
                        Rez.Drawables.PlateHalftoneUprightRegularMedium8, Rez.Drawables.LineHalftoneUprightRegularMedium0, Rez.Drawables.LineHalftoneUprightRegularMedium5, Rez.Drawables.PlateHalftoneUprightBoldMedium0, Rez.Drawables.PlateHalftoneUprightBoldMedium2] as Array<ResourceId>)[i % 10];
            case 73:
                return ([Rez.Drawables.PlateHalftoneUprightBoldMedium4, Rez.Drawables.PlateHalftoneUprightBoldMedium6, Rez.Drawables.PlateHalftoneUprightBoldMedium8, Rez.Drawables.LineHalftoneUprightBoldMedium0, Rez.Drawables.LineHalftoneUprightBoldMedium5,
                        Rez.Drawables.PlateHalftoneUprightLightLarge0, Rez.Drawables.PlateHalftoneUprightLightLarge2, Rez.Drawables.PlateHalftoneUprightLightLarge4, Rez.Drawables.PlateHalftoneUprightLightLarge6, Rez.Drawables.PlateHalftoneUprightLightLarge8] as Array<ResourceId>)[i % 10];
            case 74:
                return ([Rez.Drawables.LineHalftoneUprightLightLarge0, Rez.Drawables.LineHalftoneUprightLightLarge5, Rez.Drawables.PlateHalftoneUprightRegularLarge0, Rez.Drawables.PlateHalftoneUprightRegularLarge2, Rez.Drawables.PlateHalftoneUprightRegularLarge4,
                        Rez.Drawables.PlateHalftoneUprightRegularLarge6, Rez.Drawables.PlateHalftoneUprightRegularLarge8, Rez.Drawables.LineHalftoneUprightRegularLarge0, Rez.Drawables.LineHalftoneUprightRegularLarge5, Rez.Drawables.PlateHalftoneUprightBoldLarge0] as Array<ResourceId>)[i % 10];
            case 75:
                return ([Rez.Drawables.PlateHalftoneUprightBoldLarge2, Rez.Drawables.PlateHalftoneUprightBoldLarge4, Rez.Drawables.PlateHalftoneUprightBoldLarge6, Rez.Drawables.PlateHalftoneUprightBoldLarge8, Rez.Drawables.LineHalftoneUprightBoldLarge0,
                        Rez.Drawables.LineHalftoneUprightBoldLarge5, Rez.Drawables.PlateNagareSlantedLightSmall0, Rez.Drawables.PlateNagareSlantedLightSmall2, Rez.Drawables.PlateNagareSlantedLightSmall4, Rez.Drawables.PlateNagareSlantedLightSmall6] as Array<ResourceId>)[i % 10];
            case 76:
                return ([Rez.Drawables.PlateNagareSlantedLightSmall8, Rez.Drawables.LineNagareSlantedLightSmall0, Rez.Drawables.LineNagareSlantedLightSmall5, Rez.Drawables.PlateNagareSlantedRegularSmall0, Rez.Drawables.PlateNagareSlantedRegularSmall2,
                        Rez.Drawables.PlateNagareSlantedRegularSmall4, Rez.Drawables.PlateNagareSlantedRegularSmall6, Rez.Drawables.PlateNagareSlantedRegularSmall8, Rez.Drawables.LineNagareSlantedRegularSmall0, Rez.Drawables.LineNagareSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 77:
                return ([Rez.Drawables.PlateNagareSlantedBoldSmall0, Rez.Drawables.PlateNagareSlantedBoldSmall2, Rez.Drawables.PlateNagareSlantedBoldSmall4, Rez.Drawables.PlateNagareSlantedBoldSmall6, Rez.Drawables.PlateNagareSlantedBoldSmall8,
                        Rez.Drawables.LineNagareSlantedBoldSmall0, Rez.Drawables.LineNagareSlantedBoldSmall5, Rez.Drawables.PlateNagareSlantedLightMedium0, Rez.Drawables.PlateNagareSlantedLightMedium2, Rez.Drawables.PlateNagareSlantedLightMedium4] as Array<ResourceId>)[i % 10];
            case 78:
                return ([Rez.Drawables.PlateNagareSlantedLightMedium6, Rez.Drawables.PlateNagareSlantedLightMedium8, Rez.Drawables.LineNagareSlantedLightMedium0, Rez.Drawables.LineNagareSlantedLightMedium5, Rez.Drawables.PlateNagareSlantedRegularMedium0,
                        Rez.Drawables.PlateNagareSlantedRegularMedium2, Rez.Drawables.PlateNagareSlantedRegularMedium4, Rez.Drawables.PlateNagareSlantedRegularMedium6, Rez.Drawables.PlateNagareSlantedRegularMedium8, Rez.Drawables.LineNagareSlantedRegularMedium0] as Array<ResourceId>)[i % 10];
            case 79:
                return ([Rez.Drawables.LineNagareSlantedRegularMedium5, Rez.Drawables.PlateNagareSlantedBoldMedium0, Rez.Drawables.PlateNagareSlantedBoldMedium2, Rez.Drawables.PlateNagareSlantedBoldMedium4, Rez.Drawables.PlateNagareSlantedBoldMedium6,
                        Rez.Drawables.PlateNagareSlantedBoldMedium8, Rez.Drawables.LineNagareSlantedBoldMedium0, Rez.Drawables.LineNagareSlantedBoldMedium5, Rez.Drawables.PlateNagareSlantedLightLarge0, Rez.Drawables.PlateNagareSlantedLightLarge2] as Array<ResourceId>)[i % 10];
            case 80:
                return ([Rez.Drawables.PlateNagareSlantedLightLarge4, Rez.Drawables.PlateNagareSlantedLightLarge6, Rez.Drawables.PlateNagareSlantedLightLarge8, Rez.Drawables.LineNagareSlantedLightLarge0, Rez.Drawables.LineNagareSlantedLightLarge5,
                        Rez.Drawables.PlateNagareSlantedRegularLarge0, Rez.Drawables.PlateNagareSlantedRegularLarge2, Rez.Drawables.PlateNagareSlantedRegularLarge4, Rez.Drawables.PlateNagareSlantedRegularLarge6, Rez.Drawables.PlateNagareSlantedRegularLarge8] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.LineNagareSlantedRegularLarge0, Rez.Drawables.LineNagareSlantedRegularLarge5, Rez.Drawables.PlateNagareSlantedBoldLarge0, Rez.Drawables.PlateNagareSlantedBoldLarge2, Rez.Drawables.PlateNagareSlantedBoldLarge4,
                        Rez.Drawables.PlateNagareSlantedBoldLarge6, Rez.Drawables.PlateNagareSlantedBoldLarge8, Rez.Drawables.LineNagareSlantedBoldLarge0, Rez.Drawables.LineNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
        }
    }

    // 1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function cells(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [80, 110, 118, 105, 192, 89, 118, 192, 192, 176] as Array<Number>;
            case 1: return [98, 134, 100, 84, 192, 64, 100, 192, 192, 172] as Array<Number>;
            case 2: return [110, 149, 88, 72, 192, 50, 88, 192, 192, 170] as Array<Number>;
            case 3: return [80, 93, 118, 105, 192, 105, 118, 192, 192, 192] as Array<Number>;
            case 4: return [98, 114, 100, 84, 192, 84, 100, 192, 192, 192] as Array<Number>;
            case 5: return [110, 126, 88, 72, 192, 72, 88, 192, 192, 192] as Array<Number>;
            case 6: return [124, 122, 112, 83, 168, 79, 98, 188, 154, 184] as Array<Number>;
            case 7: return [141, 139, 100, 67, 164, 61, 85, 189, 149, 183] as Array<Number>;
            default: return [160, 157, 87, 50, 160, 44, 69, 188, 142, 182] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [118, 89, 154, 213] as Array<Number>;
            case 1: return [100, 64, 190, 262] as Array<Number>;
            case 2: return [88, 50, 214, 291] as Array<Number>;
            case 3: return [118, 105, 154, 180] as Array<Number>;
            case 4: return [100, 84, 190, 222] as Array<Number>;
            case 5: return [88, 72, 214, 246] as Array<Number>;
            case 6: return [98, 79, 194, 231] as Array<Number>;
            case 7: return [85, 61, 220, 267] as Array<Number>;
            default: return [69, 44, 251, 301] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[123, 111, 72, 185], [195, 95, 72, 185]] as Array<Array<Number>>;
            case 1: return [[106, 91, 89, 228], [195, 71, 89, 228]] as Array<Array<Number>>;
            case 2: return [[94, 79, 101, 255], [195, 57, 101, 255]] as Array<Array<Number>>;
            case 3: return [[123, 110, 144, 170]] as Array<Array<Number>>;
            case 4: return [[106, 90, 178, 210]] as Array<Array<Number>>;
            case 5: return [[94, 78, 202, 234]] as Array<Array<Number>>;
            case 6: return [[168, 85, 114, 27], [151, 112, 119, 27], [136, 139, 118, 28], [125, 167, 130, 27], [126, 194, 142, 27], [134, 221, 120, 28], [120, 249, 119, 27], [111, 276, 113, 28]] as Array<Array<Number>>;
            case 7: return [[164, 67, 130, 31], [145, 98, 136, 32], [128, 130, 133, 32], [114, 162, 161, 32], [116, 194, 163, 32], [126, 226, 136, 32], [110, 258, 136, 32], [99, 290, 125, 32]] as Array<Array<Number>>;
            default: return [[160, 50, 148, 36], [138, 86, 155, 36], [118, 122, 153, 36], [103, 158, 183, 36], [105, 194, 185, 36], [116, 230, 156, 36], [98, 266, 155, 36], [85, 302, 146, 37]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-148, 154, 302, 58, 302, 331, -148, 331] as Array<Number>;
            case 1: return [-130, 179, 320, 83, 320, 356, -130, 356] as Array<Number>;
            case 2: return [-118, 193, 332, 97, 332, 370, -118, 370] as Array<Number>;
            case 3: return [-148, 90, 302, 90, 302, 315, -148, 315] as Array<Number>;
            case 4: return [-130, 111, 320, 111, 320, 336, -130, 336] as Array<Number>;
            case 5: return [-118, 123, 332, 123, 332, 348, -118, 348] as Array<Number>;
            case 6: return [-128, 135, 322, 96, 322, 341, -128, 341] as Array<Number>;
            case 7: return [-115, 153, 335, 114, 335, 359, -115, 359] as Array<Number>;
            default: return [-99, 170, 351, 131, 351, 376, -99, 376] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[-148, 67, 302, -28, 302, -149, -148, -149], [-148, 241, 302, 145, 302, 391, -148, 391]] as Array<Array<Number>>;
            case 1: return [[-130, 71, 320, -25, 320, -124, -130, -124], [-130, 287, 320, 191, 320, 416, -130, 416]] as Array<Array<Number>>;
            case 2: return [[-118, 73, 332, -23, 332, -110, -118, -110], [-118, 313, 332, 217, 332, 430, -118, 430]] as Array<Array<Number>>;
            case 3: return [] as Array<Array<Number>>;
            case 4: return [] as Array<Array<Number>>;
            case 5: return [] as Array<Array<Number>>;
            case 6: return [[-128, 32, 322, -8, 322, -139, -128, -139], [-128, 239, 322, 200, 322, 401, -128, 401], [82, 5, 17, 123, -128, 135, -128, 24], [195, -5, 130, 113, 322, 96, 322, -16], [64, 119, -2, 236, -128, 247, -128, 135], [177, 109, 112, 226, 322, 208, 322, 96]] as Array<Array<Number>>;
            case 7: return [[-115, 33, 335, -6, 335, -121, -115, -121], [-115, 274, 335, 234, 335, 419, -115, 419], [93, 7, 18, 142, -115, 153, -115, 25], [221, -4, 146, 130, 335, 114, 335, -14], [74, 137, -1, 272, -115, 282, -115, 153], [201, 126, 127, 260, 335, 242, 335, 114]] as Array<Array<Number>>;
            default: return [[-99, 34, 351, -6, 351, -104, -99, -104], [-99, 307, 351, 267, 351, 436, -99, 436], [106, 8, 22, 160, -99, 170, -99, 26], [253, -5, 168, 147, 351, 131, 351, -14], [83, 154, -1, 306, -99, 315, -99, 170], [230, 141, 145, 293, 351, 275, 351, 131]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [113, 133, 145, 104, 124, 136, 122, 138, 155] as Array<Number>;

    // 光の絵の中での、光の中心
    const GLOW_CENTER = [303, 328] as Array<Number>;

    // 分けた1枚の大きさ
    const GLOW_TILE = [152, 160] as Array<Number>;

    // 横に並ぶ数
    const GLOW_COLUMNS = 4;

    // 縦に並ぶ数
    const GLOW_ROWS = 5;

    // 光の絵。配色ごとに、左上から横に並ぶ
    function glow(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Glow0x0, Rez.Drawables.Glow0x1, Rez.Drawables.Glow0x2, Rez.Drawables.Glow0x3, Rez.Drawables.Glow1x0,
                        Rez.Drawables.Glow1x1, Rez.Drawables.Glow1x2, Rez.Drawables.Glow1x3, Rez.Drawables.Glow2x0, Rez.Drawables.Glow2x1] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Glow2x2, Rez.Drawables.Glow2x3, Rez.Drawables.Glow3x0, Rez.Drawables.Glow3x1, Rez.Drawables.Glow3x2,
                        Rez.Drawables.Glow3x3, Rez.Drawables.Glow4x0, Rez.Drawables.Glow4x1, Rez.Drawables.Glow4x2, Rez.Drawables.Glow4x3] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.GlowOcean0x0, Rez.Drawables.GlowOcean0x1, Rez.Drawables.GlowOcean0x2, Rez.Drawables.GlowOcean0x3, Rez.Drawables.GlowOcean1x0,
                        Rez.Drawables.GlowOcean1x1, Rez.Drawables.GlowOcean1x2, Rez.Drawables.GlowOcean1x3, Rez.Drawables.GlowOcean2x0, Rez.Drawables.GlowOcean2x1] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.GlowOcean2x2, Rez.Drawables.GlowOcean2x3, Rez.Drawables.GlowOcean3x0, Rez.Drawables.GlowOcean3x1, Rez.Drawables.GlowOcean3x2,
                        Rez.Drawables.GlowOcean3x3, Rez.Drawables.GlowOcean4x0, Rez.Drawables.GlowOcean4x1, Rez.Drawables.GlowOcean4x2, Rez.Drawables.GlowOcean4x3] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.GlowAurora0x0, Rez.Drawables.GlowAurora0x1, Rez.Drawables.GlowAurora0x2, Rez.Drawables.GlowAurora0x3, Rez.Drawables.GlowAurora1x0,
                        Rez.Drawables.GlowAurora1x1, Rez.Drawables.GlowAurora1x2, Rez.Drawables.GlowAurora1x3, Rez.Drawables.GlowAurora2x0, Rez.Drawables.GlowAurora2x1] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.GlowAurora2x2, Rez.Drawables.GlowAurora2x3, Rez.Drawables.GlowAurora3x0, Rez.Drawables.GlowAurora3x1, Rez.Drawables.GlowAurora3x2,
                        Rez.Drawables.GlowAurora3x3, Rez.Drawables.GlowAurora4x0, Rez.Drawables.GlowAurora4x1, Rez.Drawables.GlowAurora4x2, Rez.Drawables.GlowAurora4x3] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.GlowForest0x0, Rez.Drawables.GlowForest0x1, Rez.Drawables.GlowForest0x2, Rez.Drawables.GlowForest0x3, Rez.Drawables.GlowForest1x0,
                        Rez.Drawables.GlowForest1x1, Rez.Drawables.GlowForest1x2, Rez.Drawables.GlowForest1x3, Rez.Drawables.GlowForest2x0, Rez.Drawables.GlowForest2x1] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.GlowForest2x2, Rez.Drawables.GlowForest2x3, Rez.Drawables.GlowForest3x0, Rez.Drawables.GlowForest3x1, Rez.Drawables.GlowForest3x2,
                        Rez.Drawables.GlowForest3x3, Rez.Drawables.GlowForest4x0, Rez.Drawables.GlowForest4x1, Rez.Drawables.GlowForest4x2, Rez.Drawables.GlowForest4x3] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.GlowFlame0x0, Rez.Drawables.GlowFlame0x1, Rez.Drawables.GlowFlame0x2, Rez.Drawables.GlowFlame0x3, Rez.Drawables.GlowFlame1x0,
                        Rez.Drawables.GlowFlame1x1, Rez.Drawables.GlowFlame1x2, Rez.Drawables.GlowFlame1x3, Rez.Drawables.GlowFlame2x0, Rez.Drawables.GlowFlame2x1] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.GlowFlame2x2, Rez.Drawables.GlowFlame2x3, Rez.Drawables.GlowFlame3x0, Rez.Drawables.GlowFlame3x1, Rez.Drawables.GlowFlame3x2,
                        Rez.Drawables.GlowFlame3x3, Rez.Drawables.GlowFlame4x0, Rez.Drawables.GlowFlame4x1, Rez.Drawables.GlowFlame4x2, Rez.Drawables.GlowFlame4x3] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.GlowSakura0x0, Rez.Drawables.GlowSakura0x1, Rez.Drawables.GlowSakura0x2, Rez.Drawables.GlowSakura0x3, Rez.Drawables.GlowSakura1x0,
                        Rez.Drawables.GlowSakura1x1, Rez.Drawables.GlowSakura1x2, Rez.Drawables.GlowSakura1x3, Rez.Drawables.GlowSakura2x0, Rez.Drawables.GlowSakura2x1] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.GlowSakura2x2, Rez.Drawables.GlowSakura2x3, Rez.Drawables.GlowSakura3x0, Rez.Drawables.GlowSakura3x1, Rez.Drawables.GlowSakura3x2,
                        Rez.Drawables.GlowSakura3x3, Rez.Drawables.GlowSakura4x0, Rez.Drawables.GlowSakura4x1, Rez.Drawables.GlowSakura4x2, Rez.Drawables.GlowSakura4x3] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.GlowMono0x0, Rez.Drawables.GlowMono0x1, Rez.Drawables.GlowMono0x2, Rez.Drawables.GlowMono0x3, Rez.Drawables.GlowMono1x0,
                        Rez.Drawables.GlowMono1x1, Rez.Drawables.GlowMono1x2, Rez.Drawables.GlowMono1x3, Rez.Drawables.GlowMono2x0, Rez.Drawables.GlowMono2x1] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.GlowMono2x2, Rez.Drawables.GlowMono2x3, Rez.Drawables.GlowMono3x0, Rez.Drawables.GlowMono3x1, Rez.Drawables.GlowMono3x2,
                        Rez.Drawables.GlowMono3x3, Rez.Drawables.GlowMono4x0, Rez.Drawables.GlowMono4x1, Rez.Drawables.GlowMono4x2, Rez.Drawables.GlowMono4x3] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.GlowBlack0x0, Rez.Drawables.GlowBlack0x1, Rez.Drawables.GlowBlack0x2, Rez.Drawables.GlowBlack0x3, Rez.Drawables.GlowBlack1x0,
                        Rez.Drawables.GlowBlack1x1, Rez.Drawables.GlowBlack1x2, Rez.Drawables.GlowBlack1x3, Rez.Drawables.GlowBlack2x0, Rez.Drawables.GlowBlack2x1] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.GlowBlack2x2, Rez.Drawables.GlowBlack2x3, Rez.Drawables.GlowBlack3x0, Rez.Drawables.GlowBlack3x1, Rez.Drawables.GlowBlack3x2,
                        Rez.Drawables.GlowBlack3x3, Rez.Drawables.GlowBlack4x0, Rez.Drawables.GlowBlack4x1, Rez.Drawables.GlowBlack4x2, Rez.Drawables.GlowBlack4x3] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.GlowWhitestone0x0, Rez.Drawables.GlowWhitestone0x1, Rez.Drawables.GlowWhitestone0x2, Rez.Drawables.GlowWhitestone0x3, Rez.Drawables.GlowWhitestone1x0,
                        Rez.Drawables.GlowWhitestone1x1, Rez.Drawables.GlowWhitestone1x2, Rez.Drawables.GlowWhitestone1x3, Rez.Drawables.GlowWhitestone2x0, Rez.Drawables.GlowWhitestone2x1] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.GlowWhitestone2x2, Rez.Drawables.GlowWhitestone2x3, Rez.Drawables.GlowWhitestone3x0, Rez.Drawables.GlowWhitestone3x1, Rez.Drawables.GlowWhitestone3x2,
                        Rez.Drawables.GlowWhitestone3x3, Rez.Drawables.GlowWhitestone4x0, Rez.Drawables.GlowWhitestone4x1, Rez.Drawables.GlowWhitestone4x2, Rez.Drawables.GlowWhitestone4x3] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.GlowTealGreen0x0, Rez.Drawables.GlowTealGreen0x1, Rez.Drawables.GlowTealGreen0x2, Rez.Drawables.GlowTealGreen0x3, Rez.Drawables.GlowTealGreen1x0,
                        Rez.Drawables.GlowTealGreen1x1, Rez.Drawables.GlowTealGreen1x2, Rez.Drawables.GlowTealGreen1x3, Rez.Drawables.GlowTealGreen2x0, Rez.Drawables.GlowTealGreen2x1] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.GlowTealGreen2x2, Rez.Drawables.GlowTealGreen2x3, Rez.Drawables.GlowTealGreen3x0, Rez.Drawables.GlowTealGreen3x1, Rez.Drawables.GlowTealGreen3x2,
                        Rez.Drawables.GlowTealGreen3x3, Rez.Drawables.GlowTealGreen4x0, Rez.Drawables.GlowTealGreen4x1, Rez.Drawables.GlowTealGreen4x2, Rez.Drawables.GlowTealGreen4x3] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.GlowRedPink0x0, Rez.Drawables.GlowRedPink0x1, Rez.Drawables.GlowRedPink0x2, Rez.Drawables.GlowRedPink0x3, Rez.Drawables.GlowRedPink1x0,
                        Rez.Drawables.GlowRedPink1x1, Rez.Drawables.GlowRedPink1x2, Rez.Drawables.GlowRedPink1x3, Rez.Drawables.GlowRedPink2x0, Rez.Drawables.GlowRedPink2x1] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.GlowRedPink2x2, Rez.Drawables.GlowRedPink2x3, Rez.Drawables.GlowRedPink3x0, Rez.Drawables.GlowRedPink3x1, Rez.Drawables.GlowRedPink3x2,
                        Rez.Drawables.GlowRedPink3x3, Rez.Drawables.GlowRedPink4x0, Rez.Drawables.GlowRedPink4x1, Rez.Drawables.GlowRedPink4x2, Rez.Drawables.GlowRedPink4x3] as Array<ResourceId>)[i % 10];
        }
    }

    // 外周の絵の左上
    const RING_AT = [
        [95, 0],
        [195, 0],
        [35, 32],
        [291, 32],
        [4, 91],
        [353, 91],
        [35, 299],
        [291, 299],
        [95, 358],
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

    // 選べる配色ごとの、分を示す弧の色
    const PALETTE_LIGHTS = [0xA8F5E6, 0x8DFF9A, 0xF0F27A, 0xFFE04A, 0xFFE0E6, 0xFFFFFF, 0xF7FD7C, 0xF4F6F8, 0xECF1BB, 0xF8C454] as Array<Number>;

    // 分を示す弧の左上。分の順
    const BEAM_AT = [
        [158, 2],
        [178, 2],
        [198, 2],
        [217, 3],
        [236, 6],
        [254, 12],
        [272, 20],
        [289, 29],
        [305, 40],
        [319, 53],
        [333, 68],
        [344, 84],
        [355, 101],
        [363, 119],
        [370, 138],
        [374, 158],
        [370, 178],
        [363, 198],
        [355, 217],
        [344, 236],
        [333, 254],
        [319, 272],
        [305, 289],
        [289, 305],
        [272, 319],
        [254, 333],
        [236, 344],
        [217, 355],
        [198, 363],
        [178, 370],
        [158, 374],
        [138, 370],
        [119, 363],
        [101, 355],
        [84, 344],
        [68, 333],
        [53, 319],
        [40, 305],
        [29, 289],
        [20, 272],
        [12, 254],
        [6, 236],
        [3, 217],
        [2, 198],
        [2, 178],
        [2, 158],
        [2, 138],
        [2, 119],
        [3, 101],
        [6, 84],
        [12, 68],
        [20, 53],
        [29, 40],
        [40, 29],
        [53, 20],
        [68, 12],
        [84, 6],
        [101, 3],
        [119, 2],
        [138, 2],
    ] as Array<Array<Number>>;

    // 分を示す弧
    function beam(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Beam0, Rez.Drawables.Beam1, Rez.Drawables.Beam2, Rez.Drawables.Beam3, Rez.Drawables.Beam4,
                        Rez.Drawables.Beam5, Rez.Drawables.Beam6, Rez.Drawables.Beam7, Rez.Drawables.Beam8, Rez.Drawables.Beam9] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Beam10, Rez.Drawables.Beam11, Rez.Drawables.Beam12, Rez.Drawables.Beam13, Rez.Drawables.Beam14,
                        Rez.Drawables.Beam15, Rez.Drawables.Beam16, Rez.Drawables.Beam17, Rez.Drawables.Beam18, Rez.Drawables.Beam19] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.Beam20, Rez.Drawables.Beam21, Rez.Drawables.Beam22, Rez.Drawables.Beam23, Rez.Drawables.Beam24,
                        Rez.Drawables.Beam25, Rez.Drawables.Beam26, Rez.Drawables.Beam27, Rez.Drawables.Beam28, Rez.Drawables.Beam29] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.Beam30, Rez.Drawables.Beam31, Rez.Drawables.Beam32, Rez.Drawables.Beam33, Rez.Drawables.Beam34,
                        Rez.Drawables.Beam35, Rez.Drawables.Beam36, Rez.Drawables.Beam37, Rez.Drawables.Beam38, Rez.Drawables.Beam39] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.Beam40, Rez.Drawables.Beam41, Rez.Drawables.Beam42, Rez.Drawables.Beam43, Rez.Drawables.Beam44,
                        Rez.Drawables.Beam45, Rez.Drawables.Beam46, Rez.Drawables.Beam47, Rez.Drawables.Beam48, Rez.Drawables.Beam49] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.Beam50, Rez.Drawables.Beam51, Rez.Drawables.Beam52, Rez.Drawables.Beam53, Rez.Drawables.Beam54,
                        Rez.Drawables.Beam55, Rez.Drawables.Beam56, Rez.Drawables.Beam57, Rez.Drawables.Beam58, Rez.Drawables.Beam59] as Array<ResourceId>)[i % 10];
        }
    }

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;
}
