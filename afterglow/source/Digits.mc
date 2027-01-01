// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 選べる最後の数字の形。DigitSettings.Shape の番号
    const LAST_SHAPE = 6;

    // 数字の傾きを選べるか
    const HAS_SLANTS = true;

    // 選ぶ前の傾き
    const SLANT = DigitSettings.SLANTED;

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
            case 2: return [108, 148, 90, 72, 192, 50, 90, 192, 192, 170] as Array<Number>;
            case 3: return [80, 93, 118, 105, 192, 105, 118, 192, 192, 192] as Array<Number>;
            case 4: return [98, 114, 100, 84, 192, 84, 100, 192, 192, 192] as Array<Number>;
            case 5: return [108, 126, 90, 72, 192, 72, 90, 192, 192, 192] as Array<Number>;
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
            case 2: return [90, 50, 210, 290] as Array<Number>;
            case 3: return [118, 105, 154, 180] as Array<Number>;
            case 4: return [100, 84, 190, 222] as Array<Number>;
            case 5: return [90, 72, 210, 246] as Array<Number>;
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
            case 2: return [[96, 79, 99, 254], [195, 57, 99, 254]] as Array<Array<Number>>;
            case 3: return [[123, 110, 144, 170]] as Array<Array<Number>>;
            case 4: return [[106, 90, 178, 210]] as Array<Array<Number>>;
            case 5: return [[96, 78, 198, 234]] as Array<Array<Number>>;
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
            case 2: return [-120, 193, 330, 97, 330, 370, -120, 370] as Array<Number>;
            case 3: return [-148, 90, 302, 90, 302, 315, -148, 315] as Array<Number>;
            case 4: return [-130, 111, 320, 111, 320, 336, -130, 336] as Array<Number>;
            case 5: return [-120, 123, 330, 123, 330, 348, -120, 348] as Array<Number>;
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
            case 2: return [[-120, 73, 330, -23, 330, -110, -120, -110], [-120, 313, 330, 217, 330, 430, -120, 430]] as Array<Array<Number>>;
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

    // 1つの大きさの、色の帯の数
    const COLORS = 11;

    // そのうち、元の色の数。残りは選べる配色で、1つにつき PALETTE_VARIANTS 枚
    const OWN_COLORS = 1;

    // 選べる配色1つの、色の帯の数
    const PALETTE_VARIANTS = 1;

    // 色の帯の幅
    const STRIP = 16;

    // 右へ1つ進むごとに、帯を上にずらす量
    const STRIP_LEAN = 0;

    // 色の帯を並べ始める左上と、並べる数。大きさの順
    const COLOR_AT = [
        [98, 79, 13],
        [85, 61, 14],
        [69, 44, 16],
    ] as Array<Array<Number>>;

    // 大きさ * COLORS + 種類
    function color(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.ColorSmall0, Rez.Drawables.ColorOceanSmall0, Rez.Drawables.ColorAuroraSmall0, Rez.Drawables.ColorForestSmall0, Rez.Drawables.ColorFlameSmall0,
                        Rez.Drawables.ColorSakuraSmall0, Rez.Drawables.ColorMonoSmall0, Rez.Drawables.ColorBlackSmall0, Rez.Drawables.ColorWhitestoneSmall0, Rez.Drawables.ColorTealGreenSmall0] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.ColorRedPinkSmall0, Rez.Drawables.ColorMedium0, Rez.Drawables.ColorOceanMedium0, Rez.Drawables.ColorAuroraMedium0, Rez.Drawables.ColorForestMedium0,
                        Rez.Drawables.ColorFlameMedium0, Rez.Drawables.ColorSakuraMedium0, Rez.Drawables.ColorMonoMedium0, Rez.Drawables.ColorBlackMedium0, Rez.Drawables.ColorWhitestoneMedium0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.ColorTealGreenMedium0, Rez.Drawables.ColorRedPinkMedium0, Rez.Drawables.ColorLarge0, Rez.Drawables.ColorOceanLarge0, Rez.Drawables.ColorAuroraLarge0,
                        Rez.Drawables.ColorForestLarge0, Rez.Drawables.ColorFlameLarge0, Rez.Drawables.ColorSakuraLarge0, Rez.Drawables.ColorMonoLarge0, Rez.Drawables.ColorBlackLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.ColorWhitestoneLarge0, Rez.Drawables.ColorTealGreenLarge0, Rez.Drawables.ColorRedPinkLarge0] as Array<ResourceId>)[i % 10];
        }
    }

    // 色の帯に重ねる絵の左上。大きさの順
    const CUTS_AT = [
        [98, 79],
        [85, 61],
        [69, 44],
    ] as Array<Array<Number>>;

    // 色の帯に重ねる絵。大きさごと
    function cuts(i as Number) as ResourceId {
        switch (i / 10) {
            default:
                return ([Rez.Drawables.CutsSmall0, Rez.Drawables.CutsMedium0, Rez.Drawables.CutsLarge0] as Array<ResourceId>)[i % 10];
        }
    }

    // 外周を12に分けた絵の左上
    const SECTOR_AT = [
        [191, 2],
        [284, 26],
        [353, 95],
        [353, 191],
        [284, 284],
        [191, 353],
        [95, 353],
        [26, 284],
        [2, 191],
        [2, 95],
        [26, 26],
        [95, 2],
    ] as Array<Array<Number>>;

    // 塗った外周の絵。配色 * 12 + 何番目か
    function sector(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Sector0, Rez.Drawables.Sector1, Rez.Drawables.Sector2, Rez.Drawables.Sector3, Rez.Drawables.Sector4,
                        Rez.Drawables.Sector5, Rez.Drawables.Sector6, Rez.Drawables.Sector7, Rez.Drawables.Sector8, Rez.Drawables.Sector9] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Sector10, Rez.Drawables.Sector11, Rez.Drawables.SectorOcean0, Rez.Drawables.SectorOcean1, Rez.Drawables.SectorOcean2,
                        Rez.Drawables.SectorOcean3, Rez.Drawables.SectorOcean4, Rez.Drawables.SectorOcean5, Rez.Drawables.SectorOcean6, Rez.Drawables.SectorOcean7] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.SectorOcean8, Rez.Drawables.SectorOcean9, Rez.Drawables.SectorOcean10, Rez.Drawables.SectorOcean11, Rez.Drawables.SectorAurora0,
                        Rez.Drawables.SectorAurora1, Rez.Drawables.SectorAurora2, Rez.Drawables.SectorAurora3, Rez.Drawables.SectorAurora4, Rez.Drawables.SectorAurora5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.SectorAurora6, Rez.Drawables.SectorAurora7, Rez.Drawables.SectorAurora8, Rez.Drawables.SectorAurora9, Rez.Drawables.SectorAurora10,
                        Rez.Drawables.SectorAurora11, Rez.Drawables.SectorForest0, Rez.Drawables.SectorForest1, Rez.Drawables.SectorForest2, Rez.Drawables.SectorForest3] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.SectorForest4, Rez.Drawables.SectorForest5, Rez.Drawables.SectorForest6, Rez.Drawables.SectorForest7, Rez.Drawables.SectorForest8,
                        Rez.Drawables.SectorForest9, Rez.Drawables.SectorForest10, Rez.Drawables.SectorForest11, Rez.Drawables.SectorFlame0, Rez.Drawables.SectorFlame1] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.SectorFlame2, Rez.Drawables.SectorFlame3, Rez.Drawables.SectorFlame4, Rez.Drawables.SectorFlame5, Rez.Drawables.SectorFlame6,
                        Rez.Drawables.SectorFlame7, Rez.Drawables.SectorFlame8, Rez.Drawables.SectorFlame9, Rez.Drawables.SectorFlame10, Rez.Drawables.SectorFlame11] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.SectorSakura0, Rez.Drawables.SectorSakura1, Rez.Drawables.SectorSakura2, Rez.Drawables.SectorSakura3, Rez.Drawables.SectorSakura4,
                        Rez.Drawables.SectorSakura5, Rez.Drawables.SectorSakura6, Rez.Drawables.SectorSakura7, Rez.Drawables.SectorSakura8, Rez.Drawables.SectorSakura9] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.SectorSakura10, Rez.Drawables.SectorSakura11, Rez.Drawables.SectorMono0, Rez.Drawables.SectorMono1, Rez.Drawables.SectorMono2,
                        Rez.Drawables.SectorMono3, Rez.Drawables.SectorMono4, Rez.Drawables.SectorMono5, Rez.Drawables.SectorMono6, Rez.Drawables.SectorMono7] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.SectorMono8, Rez.Drawables.SectorMono9, Rez.Drawables.SectorMono10, Rez.Drawables.SectorMono11, Rez.Drawables.SectorBlack0,
                        Rez.Drawables.SectorBlack1, Rez.Drawables.SectorBlack2, Rez.Drawables.SectorBlack3, Rez.Drawables.SectorBlack4, Rez.Drawables.SectorBlack5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.SectorBlack6, Rez.Drawables.SectorBlack7, Rez.Drawables.SectorBlack8, Rez.Drawables.SectorBlack9, Rez.Drawables.SectorBlack10,
                        Rez.Drawables.SectorBlack11, Rez.Drawables.SectorWhitestone0, Rez.Drawables.SectorWhitestone1, Rez.Drawables.SectorWhitestone2, Rez.Drawables.SectorWhitestone3] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.SectorWhitestone4, Rez.Drawables.SectorWhitestone5, Rez.Drawables.SectorWhitestone6, Rez.Drawables.SectorWhitestone7, Rez.Drawables.SectorWhitestone8,
                        Rez.Drawables.SectorWhitestone9, Rez.Drawables.SectorWhitestone10, Rez.Drawables.SectorWhitestone11, Rez.Drawables.SectorTealGreen0, Rez.Drawables.SectorTealGreen1] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.SectorTealGreen2, Rez.Drawables.SectorTealGreen3, Rez.Drawables.SectorTealGreen4, Rez.Drawables.SectorTealGreen5, Rez.Drawables.SectorTealGreen6,
                        Rez.Drawables.SectorTealGreen7, Rez.Drawables.SectorTealGreen8, Rez.Drawables.SectorTealGreen9, Rez.Drawables.SectorTealGreen10, Rez.Drawables.SectorTealGreen11] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.SectorRedPink0, Rez.Drawables.SectorRedPink1, Rez.Drawables.SectorRedPink2, Rez.Drawables.SectorRedPink3, Rez.Drawables.SectorRedPink4,
                        Rez.Drawables.SectorRedPink5, Rez.Drawables.SectorRedPink6, Rez.Drawables.SectorRedPink7, Rez.Drawables.SectorRedPink8, Rez.Drawables.SectorRedPink9] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.SectorRedPink10, Rez.Drawables.SectorRedPink11] as Array<ResourceId>)[i % 10];
        }
    }

    // まだ塗っていない外周の絵。塗った絵に重ねる。何番目か * 5 + 塗った分の数
    function track(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Track0x0, Rez.Drawables.Track0x1, Rez.Drawables.Track0x2, Rez.Drawables.Track0x3, Rez.Drawables.Track0x4,
                        Rez.Drawables.Track1x0, Rez.Drawables.Track1x1, Rez.Drawables.Track1x2, Rez.Drawables.Track1x3, Rez.Drawables.Track1x4] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Track2x0, Rez.Drawables.Track2x1, Rez.Drawables.Track2x2, Rez.Drawables.Track2x3, Rez.Drawables.Track2x4,
                        Rez.Drawables.Track3x0, Rez.Drawables.Track3x1, Rez.Drawables.Track3x2, Rez.Drawables.Track3x3, Rez.Drawables.Track3x4] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.Track4x0, Rez.Drawables.Track4x1, Rez.Drawables.Track4x2, Rez.Drawables.Track4x3, Rez.Drawables.Track4x4,
                        Rez.Drawables.Track5x0, Rez.Drawables.Track5x1, Rez.Drawables.Track5x2, Rez.Drawables.Track5x3, Rez.Drawables.Track5x4] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.Track6x0, Rez.Drawables.Track6x1, Rez.Drawables.Track6x2, Rez.Drawables.Track6x3, Rez.Drawables.Track6x4,
                        Rez.Drawables.Track7x0, Rez.Drawables.Track7x1, Rez.Drawables.Track7x2, Rez.Drawables.Track7x3, Rez.Drawables.Track7x4] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.Track8x0, Rez.Drawables.Track8x1, Rez.Drawables.Track8x2, Rez.Drawables.Track8x3, Rez.Drawables.Track8x4,
                        Rez.Drawables.Track9x0, Rez.Drawables.Track9x1, Rez.Drawables.Track9x2, Rez.Drawables.Track9x3, Rez.Drawables.Track9x4] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.Track10x0, Rez.Drawables.Track10x1, Rez.Drawables.Track10x2, Rez.Drawables.Track10x3, Rez.Drawables.Track10x4,
                        Rez.Drawables.Track11x0, Rez.Drawables.Track11x1, Rez.Drawables.Track11x2, Rez.Drawables.Track11x3, Rez.Drawables.Track11x4] as Array<ResourceId>)[i % 10];
        }
    }

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72] as Array<Number>;
}
