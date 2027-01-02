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
    const PLATES = 2;

    // 1つの画像に並ぶ、常時表示の輪郭の数
    const LINES = 5;

    // ((((形 * 傾きの数 + 傾き) * 3 + 大きさ) * 3 + 太さ) * 7 + 板なら 数字 / 2、輪郭なら 5 + 数字 / 5。ナガレは傾き0だけ
    function digit(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.PlateStandardSlantedLightSmall0, all.PlateStandardSlantedLightSmall2, all.PlateStandardSlantedLightSmall4, all.PlateStandardSlantedLightSmall6, all.PlateStandardSlantedLightSmall8,
                        all.LineStandardSlantedLightSmall0, all.LineStandardSlantedLightSmall5, all.PlateStandardSlantedRegularSmall0, all.PlateStandardSlantedRegularSmall2, all.PlateStandardSlantedRegularSmall4] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.PlateStandardSlantedRegularSmall6, all.PlateStandardSlantedRegularSmall8, all.LineStandardSlantedRegularSmall0, all.LineStandardSlantedRegularSmall5, all.PlateStandardSlantedBoldSmall0,
                        all.PlateStandardSlantedBoldSmall2, all.PlateStandardSlantedBoldSmall4, all.PlateStandardSlantedBoldSmall6, all.PlateStandardSlantedBoldSmall8, all.LineStandardSlantedBoldSmall0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.LineStandardSlantedBoldSmall5, all.PlateStandardSlantedLightMedium0, all.PlateStandardSlantedLightMedium2, all.PlateStandardSlantedLightMedium4, all.PlateStandardSlantedLightMedium6,
                        all.PlateStandardSlantedLightMedium8, all.LineStandardSlantedLightMedium0, all.LineStandardSlantedLightMedium5, all.PlateStandardSlantedRegularMedium0, all.PlateStandardSlantedRegularMedium2] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.PlateStandardSlantedRegularMedium4, all.PlateStandardSlantedRegularMedium6, all.PlateStandardSlantedRegularMedium8, all.LineStandardSlantedRegularMedium0, all.LineStandardSlantedRegularMedium5,
                        all.PlateStandardSlantedBoldMedium0, all.PlateStandardSlantedBoldMedium2, all.PlateStandardSlantedBoldMedium4, all.PlateStandardSlantedBoldMedium6, all.PlateStandardSlantedBoldMedium8] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.LineStandardSlantedBoldMedium0, all.LineStandardSlantedBoldMedium5, all.PlateStandardSlantedLightLarge0, all.PlateStandardSlantedLightLarge2, all.PlateStandardSlantedLightLarge4,
                        all.PlateStandardSlantedLightLarge6, all.PlateStandardSlantedLightLarge8, all.LineStandardSlantedLightLarge0, all.LineStandardSlantedLightLarge5, all.PlateStandardSlantedRegularLarge0] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.PlateStandardSlantedRegularLarge2, all.PlateStandardSlantedRegularLarge4, all.PlateStandardSlantedRegularLarge6, all.PlateStandardSlantedRegularLarge8, all.LineStandardSlantedRegularLarge0,
                        all.LineStandardSlantedRegularLarge5, all.PlateStandardSlantedBoldLarge0, all.PlateStandardSlantedBoldLarge2, all.PlateStandardSlantedBoldLarge4, all.PlateStandardSlantedBoldLarge6] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.PlateStandardSlantedBoldLarge8, all.LineStandardSlantedBoldLarge0, all.LineStandardSlantedBoldLarge5, all.PlateStandardUprightLightSmall0, all.PlateStandardUprightLightSmall2,
                        all.PlateStandardUprightLightSmall4, all.PlateStandardUprightLightSmall6, all.PlateStandardUprightLightSmall8, all.LineStandardUprightLightSmall0, all.LineStandardUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.PlateStandardUprightRegularSmall0, all.PlateStandardUprightRegularSmall2, all.PlateStandardUprightRegularSmall4, all.PlateStandardUprightRegularSmall6, all.PlateStandardUprightRegularSmall8,
                        all.LineStandardUprightRegularSmall0, all.LineStandardUprightRegularSmall5, all.PlateStandardUprightBoldSmall0, all.PlateStandardUprightBoldSmall2, all.PlateStandardUprightBoldSmall4] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.PlateStandardUprightBoldSmall6, all.PlateStandardUprightBoldSmall8, all.LineStandardUprightBoldSmall0, all.LineStandardUprightBoldSmall5, all.PlateStandardUprightLightMedium0,
                        all.PlateStandardUprightLightMedium2, all.PlateStandardUprightLightMedium4, all.PlateStandardUprightLightMedium6, all.PlateStandardUprightLightMedium8, all.LineStandardUprightLightMedium0] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.LineStandardUprightLightMedium5, all.PlateStandardUprightRegularMedium0, all.PlateStandardUprightRegularMedium2, all.PlateStandardUprightRegularMedium4, all.PlateStandardUprightRegularMedium6,
                        all.PlateStandardUprightRegularMedium8, all.LineStandardUprightRegularMedium0, all.LineStandardUprightRegularMedium5, all.PlateStandardUprightBoldMedium0, all.PlateStandardUprightBoldMedium2] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.PlateStandardUprightBoldMedium4, all.PlateStandardUprightBoldMedium6, all.PlateStandardUprightBoldMedium8, all.LineStandardUprightBoldMedium0, all.LineStandardUprightBoldMedium5,
                        all.PlateStandardUprightLightLarge0, all.PlateStandardUprightLightLarge2, all.PlateStandardUprightLightLarge4, all.PlateStandardUprightLightLarge6, all.PlateStandardUprightLightLarge8] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.LineStandardUprightLightLarge0, all.LineStandardUprightLightLarge5, all.PlateStandardUprightRegularLarge0, all.PlateStandardUprightRegularLarge2, all.PlateStandardUprightRegularLarge4,
                        all.PlateStandardUprightRegularLarge6, all.PlateStandardUprightRegularLarge8, all.LineStandardUprightRegularLarge0, all.LineStandardUprightRegularLarge5, all.PlateStandardUprightBoldLarge0] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.PlateStandardUprightBoldLarge2, all.PlateStandardUprightBoldLarge4, all.PlateStandardUprightBoldLarge6, all.PlateStandardUprightBoldLarge8, all.LineStandardUprightBoldLarge0,
                        all.LineStandardUprightBoldLarge5, all.PlateChamferSlantedLightSmall0, all.PlateChamferSlantedLightSmall2, all.PlateChamferSlantedLightSmall4, all.PlateChamferSlantedLightSmall6] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.PlateChamferSlantedLightSmall8, all.LineChamferSlantedLightSmall0, all.LineChamferSlantedLightSmall5, all.PlateChamferSlantedRegularSmall0, all.PlateChamferSlantedRegularSmall2,
                        all.PlateChamferSlantedRegularSmall4, all.PlateChamferSlantedRegularSmall6, all.PlateChamferSlantedRegularSmall8, all.LineChamferSlantedRegularSmall0, all.LineChamferSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.PlateChamferSlantedBoldSmall0, all.PlateChamferSlantedBoldSmall2, all.PlateChamferSlantedBoldSmall4, all.PlateChamferSlantedBoldSmall6, all.PlateChamferSlantedBoldSmall8,
                        all.LineChamferSlantedBoldSmall0, all.LineChamferSlantedBoldSmall5, all.PlateChamferSlantedLightMedium0, all.PlateChamferSlantedLightMedium2, all.PlateChamferSlantedLightMedium4] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.PlateChamferSlantedLightMedium6, all.PlateChamferSlantedLightMedium8, all.LineChamferSlantedLightMedium0, all.LineChamferSlantedLightMedium5, all.PlateChamferSlantedRegularMedium0,
                        all.PlateChamferSlantedRegularMedium2, all.PlateChamferSlantedRegularMedium4, all.PlateChamferSlantedRegularMedium6, all.PlateChamferSlantedRegularMedium8, all.LineChamferSlantedRegularMedium0] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.LineChamferSlantedRegularMedium5, all.PlateChamferSlantedBoldMedium0, all.PlateChamferSlantedBoldMedium2, all.PlateChamferSlantedBoldMedium4, all.PlateChamferSlantedBoldMedium6,
                        all.PlateChamferSlantedBoldMedium8, all.LineChamferSlantedBoldMedium0, all.LineChamferSlantedBoldMedium5, all.PlateChamferSlantedLightLarge0, all.PlateChamferSlantedLightLarge2] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.PlateChamferSlantedLightLarge4, all.PlateChamferSlantedLightLarge6, all.PlateChamferSlantedLightLarge8, all.LineChamferSlantedLightLarge0, all.LineChamferSlantedLightLarge5,
                        all.PlateChamferSlantedRegularLarge0, all.PlateChamferSlantedRegularLarge2, all.PlateChamferSlantedRegularLarge4, all.PlateChamferSlantedRegularLarge6, all.PlateChamferSlantedRegularLarge8] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.LineChamferSlantedRegularLarge0, all.LineChamferSlantedRegularLarge5, all.PlateChamferSlantedBoldLarge0, all.PlateChamferSlantedBoldLarge2, all.PlateChamferSlantedBoldLarge4,
                        all.PlateChamferSlantedBoldLarge6, all.PlateChamferSlantedBoldLarge8, all.LineChamferSlantedBoldLarge0, all.LineChamferSlantedBoldLarge5, all.PlateChamferUprightLightSmall0] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.PlateChamferUprightLightSmall2, all.PlateChamferUprightLightSmall4, all.PlateChamferUprightLightSmall6, all.PlateChamferUprightLightSmall8, all.LineChamferUprightLightSmall0,
                        all.LineChamferUprightLightSmall5, all.PlateChamferUprightRegularSmall0, all.PlateChamferUprightRegularSmall2, all.PlateChamferUprightRegularSmall4, all.PlateChamferUprightRegularSmall6] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.PlateChamferUprightRegularSmall8, all.LineChamferUprightRegularSmall0, all.LineChamferUprightRegularSmall5, all.PlateChamferUprightBoldSmall0, all.PlateChamferUprightBoldSmall2,
                        all.PlateChamferUprightBoldSmall4, all.PlateChamferUprightBoldSmall6, all.PlateChamferUprightBoldSmall8, all.LineChamferUprightBoldSmall0, all.LineChamferUprightBoldSmall5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.PlateChamferUprightLightMedium0, all.PlateChamferUprightLightMedium2, all.PlateChamferUprightLightMedium4, all.PlateChamferUprightLightMedium6, all.PlateChamferUprightLightMedium8,
                        all.LineChamferUprightLightMedium0, all.LineChamferUprightLightMedium5, all.PlateChamferUprightRegularMedium0, all.PlateChamferUprightRegularMedium2, all.PlateChamferUprightRegularMedium4] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.PlateChamferUprightRegularMedium6, all.PlateChamferUprightRegularMedium8, all.LineChamferUprightRegularMedium0, all.LineChamferUprightRegularMedium5, all.PlateChamferUprightBoldMedium0,
                        all.PlateChamferUprightBoldMedium2, all.PlateChamferUprightBoldMedium4, all.PlateChamferUprightBoldMedium6, all.PlateChamferUprightBoldMedium8, all.LineChamferUprightBoldMedium0] as Array<ResourceId>)[i % 10];
            case 23:
                return ([all.LineChamferUprightBoldMedium5, all.PlateChamferUprightLightLarge0, all.PlateChamferUprightLightLarge2, all.PlateChamferUprightLightLarge4, all.PlateChamferUprightLightLarge6,
                        all.PlateChamferUprightLightLarge8, all.LineChamferUprightLightLarge0, all.LineChamferUprightLightLarge5, all.PlateChamferUprightRegularLarge0, all.PlateChamferUprightRegularLarge2] as Array<ResourceId>)[i % 10];
            case 24:
                return ([all.PlateChamferUprightRegularLarge4, all.PlateChamferUprightRegularLarge6, all.PlateChamferUprightRegularLarge8, all.LineChamferUprightRegularLarge0, all.LineChamferUprightRegularLarge5,
                        all.PlateChamferUprightBoldLarge0, all.PlateChamferUprightBoldLarge2, all.PlateChamferUprightBoldLarge4, all.PlateChamferUprightBoldLarge6, all.PlateChamferUprightBoldLarge8] as Array<ResourceId>)[i % 10];
            case 25:
                return ([all.LineChamferUprightBoldLarge0, all.LineChamferUprightBoldLarge5, all.PlatePixelSlantedLightSmall0, all.PlatePixelSlantedLightSmall2, all.PlatePixelSlantedLightSmall4,
                        all.PlatePixelSlantedLightSmall6, all.PlatePixelSlantedLightSmall8, all.LinePixelSlantedLightSmall0, all.LinePixelSlantedLightSmall5, all.PlatePixelSlantedRegularSmall0] as Array<ResourceId>)[i % 10];
            case 26:
                return ([all.PlatePixelSlantedRegularSmall2, all.PlatePixelSlantedRegularSmall4, all.PlatePixelSlantedRegularSmall6, all.PlatePixelSlantedRegularSmall8, all.LinePixelSlantedRegularSmall0,
                        all.LinePixelSlantedRegularSmall5, all.PlatePixelSlantedBoldSmall0, all.PlatePixelSlantedBoldSmall2, all.PlatePixelSlantedBoldSmall4, all.PlatePixelSlantedBoldSmall6] as Array<ResourceId>)[i % 10];
            case 27:
                return ([all.PlatePixelSlantedBoldSmall8, all.LinePixelSlantedBoldSmall0, all.LinePixelSlantedBoldSmall5, all.PlatePixelSlantedLightMedium0, all.PlatePixelSlantedLightMedium2,
                        all.PlatePixelSlantedLightMedium4, all.PlatePixelSlantedLightMedium6, all.PlatePixelSlantedLightMedium8, all.LinePixelSlantedLightMedium0, all.LinePixelSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([all.PlatePixelSlantedRegularMedium0, all.PlatePixelSlantedRegularMedium2, all.PlatePixelSlantedRegularMedium4, all.PlatePixelSlantedRegularMedium6, all.PlatePixelSlantedRegularMedium8,
                        all.LinePixelSlantedRegularMedium0, all.LinePixelSlantedRegularMedium5, all.PlatePixelSlantedBoldMedium0, all.PlatePixelSlantedBoldMedium2, all.PlatePixelSlantedBoldMedium4] as Array<ResourceId>)[i % 10];
            case 29:
                return ([all.PlatePixelSlantedBoldMedium6, all.PlatePixelSlantedBoldMedium8, all.LinePixelSlantedBoldMedium0, all.LinePixelSlantedBoldMedium5, all.PlatePixelSlantedLightLarge0,
                        all.PlatePixelSlantedLightLarge2, all.PlatePixelSlantedLightLarge4, all.PlatePixelSlantedLightLarge6, all.PlatePixelSlantedLightLarge8, all.LinePixelSlantedLightLarge0] as Array<ResourceId>)[i % 10];
            case 30:
                return ([all.LinePixelSlantedLightLarge5, all.PlatePixelSlantedRegularLarge0, all.PlatePixelSlantedRegularLarge2, all.PlatePixelSlantedRegularLarge4, all.PlatePixelSlantedRegularLarge6,
                        all.PlatePixelSlantedRegularLarge8, all.LinePixelSlantedRegularLarge0, all.LinePixelSlantedRegularLarge5, all.PlatePixelSlantedBoldLarge0, all.PlatePixelSlantedBoldLarge2] as Array<ResourceId>)[i % 10];
            case 31:
                return ([all.PlatePixelSlantedBoldLarge4, all.PlatePixelSlantedBoldLarge6, all.PlatePixelSlantedBoldLarge8, all.LinePixelSlantedBoldLarge0, all.LinePixelSlantedBoldLarge5,
                        all.PlatePixelUprightLightSmall0, all.PlatePixelUprightLightSmall2, all.PlatePixelUprightLightSmall4, all.PlatePixelUprightLightSmall6, all.PlatePixelUprightLightSmall8] as Array<ResourceId>)[i % 10];
            case 32:
                return ([all.LinePixelUprightLightSmall0, all.LinePixelUprightLightSmall5, all.PlatePixelUprightRegularSmall0, all.PlatePixelUprightRegularSmall2, all.PlatePixelUprightRegularSmall4,
                        all.PlatePixelUprightRegularSmall6, all.PlatePixelUprightRegularSmall8, all.LinePixelUprightRegularSmall0, all.LinePixelUprightRegularSmall5, all.PlatePixelUprightBoldSmall0] as Array<ResourceId>)[i % 10];
            case 33:
                return ([all.PlatePixelUprightBoldSmall2, all.PlatePixelUprightBoldSmall4, all.PlatePixelUprightBoldSmall6, all.PlatePixelUprightBoldSmall8, all.LinePixelUprightBoldSmall0,
                        all.LinePixelUprightBoldSmall5, all.PlatePixelUprightLightMedium0, all.PlatePixelUprightLightMedium2, all.PlatePixelUprightLightMedium4, all.PlatePixelUprightLightMedium6] as Array<ResourceId>)[i % 10];
            case 34:
                return ([all.PlatePixelUprightLightMedium8, all.LinePixelUprightLightMedium0, all.LinePixelUprightLightMedium5, all.PlatePixelUprightRegularMedium0, all.PlatePixelUprightRegularMedium2,
                        all.PlatePixelUprightRegularMedium4, all.PlatePixelUprightRegularMedium6, all.PlatePixelUprightRegularMedium8, all.LinePixelUprightRegularMedium0, all.LinePixelUprightRegularMedium5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([all.PlatePixelUprightBoldMedium0, all.PlatePixelUprightBoldMedium2, all.PlatePixelUprightBoldMedium4, all.PlatePixelUprightBoldMedium6, all.PlatePixelUprightBoldMedium8,
                        all.LinePixelUprightBoldMedium0, all.LinePixelUprightBoldMedium5, all.PlatePixelUprightLightLarge0, all.PlatePixelUprightLightLarge2, all.PlatePixelUprightLightLarge4] as Array<ResourceId>)[i % 10];
            case 36:
                return ([all.PlatePixelUprightLightLarge6, all.PlatePixelUprightLightLarge8, all.LinePixelUprightLightLarge0, all.LinePixelUprightLightLarge5, all.PlatePixelUprightRegularLarge0,
                        all.PlatePixelUprightRegularLarge2, all.PlatePixelUprightRegularLarge4, all.PlatePixelUprightRegularLarge6, all.PlatePixelUprightRegularLarge8, all.LinePixelUprightRegularLarge0] as Array<ResourceId>)[i % 10];
            case 37:
                return ([all.LinePixelUprightRegularLarge5, all.PlatePixelUprightBoldLarge0, all.PlatePixelUprightBoldLarge2, all.PlatePixelUprightBoldLarge4, all.PlatePixelUprightBoldLarge6,
                        all.PlatePixelUprightBoldLarge8, all.LinePixelUprightBoldLarge0, all.LinePixelUprightBoldLarge5, all.PlateInlineSlantedLightSmall0, all.PlateInlineSlantedLightSmall2] as Array<ResourceId>)[i % 10];
            case 38:
                return ([all.PlateInlineSlantedLightSmall4, all.PlateInlineSlantedLightSmall6, all.PlateInlineSlantedLightSmall8, all.LineInlineSlantedLightSmall0, all.LineInlineSlantedLightSmall5,
                        all.PlateInlineSlantedRegularSmall0, all.PlateInlineSlantedRegularSmall2, all.PlateInlineSlantedRegularSmall4, all.PlateInlineSlantedRegularSmall6, all.PlateInlineSlantedRegularSmall8] as Array<ResourceId>)[i % 10];
            case 39:
                return ([all.LineInlineSlantedRegularSmall0, all.LineInlineSlantedRegularSmall5, all.PlateInlineSlantedBoldSmall0, all.PlateInlineSlantedBoldSmall2, all.PlateInlineSlantedBoldSmall4,
                        all.PlateInlineSlantedBoldSmall6, all.PlateInlineSlantedBoldSmall8, all.LineInlineSlantedBoldSmall0, all.LineInlineSlantedBoldSmall5, all.PlateInlineSlantedLightMedium0] as Array<ResourceId>)[i % 10];
            case 40:
                return ([all.PlateInlineSlantedLightMedium2, all.PlateInlineSlantedLightMedium4, all.PlateInlineSlantedLightMedium6, all.PlateInlineSlantedLightMedium8, all.LineInlineSlantedLightMedium0,
                        all.LineInlineSlantedLightMedium5, all.PlateInlineSlantedRegularMedium0, all.PlateInlineSlantedRegularMedium2, all.PlateInlineSlantedRegularMedium4, all.PlateInlineSlantedRegularMedium6] as Array<ResourceId>)[i % 10];
            case 41:
                return ([all.PlateInlineSlantedRegularMedium8, all.LineInlineSlantedRegularMedium0, all.LineInlineSlantedRegularMedium5, all.PlateInlineSlantedBoldMedium0, all.PlateInlineSlantedBoldMedium2,
                        all.PlateInlineSlantedBoldMedium4, all.PlateInlineSlantedBoldMedium6, all.PlateInlineSlantedBoldMedium8, all.LineInlineSlantedBoldMedium0, all.LineInlineSlantedBoldMedium5] as Array<ResourceId>)[i % 10];
            case 42:
                return ([all.PlateInlineSlantedLightLarge0, all.PlateInlineSlantedLightLarge2, all.PlateInlineSlantedLightLarge4, all.PlateInlineSlantedLightLarge6, all.PlateInlineSlantedLightLarge8,
                        all.LineInlineSlantedLightLarge0, all.LineInlineSlantedLightLarge5, all.PlateInlineSlantedRegularLarge0, all.PlateInlineSlantedRegularLarge2, all.PlateInlineSlantedRegularLarge4] as Array<ResourceId>)[i % 10];
            case 43:
                return ([all.PlateInlineSlantedRegularLarge6, all.PlateInlineSlantedRegularLarge8, all.LineInlineSlantedRegularLarge0, all.LineInlineSlantedRegularLarge5, all.PlateInlineSlantedBoldLarge0,
                        all.PlateInlineSlantedBoldLarge2, all.PlateInlineSlantedBoldLarge4, all.PlateInlineSlantedBoldLarge6, all.PlateInlineSlantedBoldLarge8, all.LineInlineSlantedBoldLarge0] as Array<ResourceId>)[i % 10];
            case 44:
                return ([all.LineInlineSlantedBoldLarge5, all.PlateInlineUprightLightSmall0, all.PlateInlineUprightLightSmall2, all.PlateInlineUprightLightSmall4, all.PlateInlineUprightLightSmall6,
                        all.PlateInlineUprightLightSmall8, all.LineInlineUprightLightSmall0, all.LineInlineUprightLightSmall5, all.PlateInlineUprightRegularSmall0, all.PlateInlineUprightRegularSmall2] as Array<ResourceId>)[i % 10];
            case 45:
                return ([all.PlateInlineUprightRegularSmall4, all.PlateInlineUprightRegularSmall6, all.PlateInlineUprightRegularSmall8, all.LineInlineUprightRegularSmall0, all.LineInlineUprightRegularSmall5,
                        all.PlateInlineUprightBoldSmall0, all.PlateInlineUprightBoldSmall2, all.PlateInlineUprightBoldSmall4, all.PlateInlineUprightBoldSmall6, all.PlateInlineUprightBoldSmall8] as Array<ResourceId>)[i % 10];
            case 46:
                return ([all.LineInlineUprightBoldSmall0, all.LineInlineUprightBoldSmall5, all.PlateInlineUprightLightMedium0, all.PlateInlineUprightLightMedium2, all.PlateInlineUprightLightMedium4,
                        all.PlateInlineUprightLightMedium6, all.PlateInlineUprightLightMedium8, all.LineInlineUprightLightMedium0, all.LineInlineUprightLightMedium5, all.PlateInlineUprightRegularMedium0] as Array<ResourceId>)[i % 10];
            case 47:
                return ([all.PlateInlineUprightRegularMedium2, all.PlateInlineUprightRegularMedium4, all.PlateInlineUprightRegularMedium6, all.PlateInlineUprightRegularMedium8, all.LineInlineUprightRegularMedium0,
                        all.LineInlineUprightRegularMedium5, all.PlateInlineUprightBoldMedium0, all.PlateInlineUprightBoldMedium2, all.PlateInlineUprightBoldMedium4, all.PlateInlineUprightBoldMedium6] as Array<ResourceId>)[i % 10];
            case 48:
                return ([all.PlateInlineUprightBoldMedium8, all.LineInlineUprightBoldMedium0, all.LineInlineUprightBoldMedium5, all.PlateInlineUprightLightLarge0, all.PlateInlineUprightLightLarge2,
                        all.PlateInlineUprightLightLarge4, all.PlateInlineUprightLightLarge6, all.PlateInlineUprightLightLarge8, all.LineInlineUprightLightLarge0, all.LineInlineUprightLightLarge5] as Array<ResourceId>)[i % 10];
            case 49:
                return ([all.PlateInlineUprightRegularLarge0, all.PlateInlineUprightRegularLarge2, all.PlateInlineUprightRegularLarge4, all.PlateInlineUprightRegularLarge6, all.PlateInlineUprightRegularLarge8,
                        all.LineInlineUprightRegularLarge0, all.LineInlineUprightRegularLarge5, all.PlateInlineUprightBoldLarge0, all.PlateInlineUprightBoldLarge2, all.PlateInlineUprightBoldLarge4] as Array<ResourceId>)[i % 10];
            case 50:
                return ([all.PlateInlineUprightBoldLarge6, all.PlateInlineUprightBoldLarge8, all.LineInlineUprightBoldLarge0, all.LineInlineUprightBoldLarge5, all.PlateShadowSlantedLightSmall0,
                        all.PlateShadowSlantedLightSmall2, all.PlateShadowSlantedLightSmall4, all.PlateShadowSlantedLightSmall6, all.PlateShadowSlantedLightSmall8, all.LineShadowSlantedLightSmall0] as Array<ResourceId>)[i % 10];
            case 51:
                return ([all.LineShadowSlantedLightSmall5, all.PlateShadowSlantedRegularSmall0, all.PlateShadowSlantedRegularSmall2, all.PlateShadowSlantedRegularSmall4, all.PlateShadowSlantedRegularSmall6,
                        all.PlateShadowSlantedRegularSmall8, all.LineShadowSlantedRegularSmall0, all.LineShadowSlantedRegularSmall5, all.PlateShadowSlantedBoldSmall0, all.PlateShadowSlantedBoldSmall2] as Array<ResourceId>)[i % 10];
            case 52:
                return ([all.PlateShadowSlantedBoldSmall4, all.PlateShadowSlantedBoldSmall6, all.PlateShadowSlantedBoldSmall8, all.LineShadowSlantedBoldSmall0, all.LineShadowSlantedBoldSmall5,
                        all.PlateShadowSlantedLightMedium0, all.PlateShadowSlantedLightMedium2, all.PlateShadowSlantedLightMedium4, all.PlateShadowSlantedLightMedium6, all.PlateShadowSlantedLightMedium8] as Array<ResourceId>)[i % 10];
            case 53:
                return ([all.LineShadowSlantedLightMedium0, all.LineShadowSlantedLightMedium5, all.PlateShadowSlantedRegularMedium0, all.PlateShadowSlantedRegularMedium2, all.PlateShadowSlantedRegularMedium4,
                        all.PlateShadowSlantedRegularMedium6, all.PlateShadowSlantedRegularMedium8, all.LineShadowSlantedRegularMedium0, all.LineShadowSlantedRegularMedium5, all.PlateShadowSlantedBoldMedium0] as Array<ResourceId>)[i % 10];
            case 54:
                return ([all.PlateShadowSlantedBoldMedium2, all.PlateShadowSlantedBoldMedium4, all.PlateShadowSlantedBoldMedium6, all.PlateShadowSlantedBoldMedium8, all.LineShadowSlantedBoldMedium0,
                        all.LineShadowSlantedBoldMedium5, all.PlateShadowSlantedLightLarge0, all.PlateShadowSlantedLightLarge2, all.PlateShadowSlantedLightLarge4, all.PlateShadowSlantedLightLarge6] as Array<ResourceId>)[i % 10];
            case 55:
                return ([all.PlateShadowSlantedLightLarge8, all.LineShadowSlantedLightLarge0, all.LineShadowSlantedLightLarge5, all.PlateShadowSlantedRegularLarge0, all.PlateShadowSlantedRegularLarge2,
                        all.PlateShadowSlantedRegularLarge4, all.PlateShadowSlantedRegularLarge6, all.PlateShadowSlantedRegularLarge8, all.LineShadowSlantedRegularLarge0, all.LineShadowSlantedRegularLarge5] as Array<ResourceId>)[i % 10];
            case 56:
                return ([all.PlateShadowSlantedBoldLarge0, all.PlateShadowSlantedBoldLarge2, all.PlateShadowSlantedBoldLarge4, all.PlateShadowSlantedBoldLarge6, all.PlateShadowSlantedBoldLarge8,
                        all.LineShadowSlantedBoldLarge0, all.LineShadowSlantedBoldLarge5, all.PlateShadowUprightLightSmall0, all.PlateShadowUprightLightSmall2, all.PlateShadowUprightLightSmall4] as Array<ResourceId>)[i % 10];
            case 57:
                return ([all.PlateShadowUprightLightSmall6, all.PlateShadowUprightLightSmall8, all.LineShadowUprightLightSmall0, all.LineShadowUprightLightSmall5, all.PlateShadowUprightRegularSmall0,
                        all.PlateShadowUprightRegularSmall2, all.PlateShadowUprightRegularSmall4, all.PlateShadowUprightRegularSmall6, all.PlateShadowUprightRegularSmall8, all.LineShadowUprightRegularSmall0] as Array<ResourceId>)[i % 10];
            case 58:
                return ([all.LineShadowUprightRegularSmall5, all.PlateShadowUprightBoldSmall0, all.PlateShadowUprightBoldSmall2, all.PlateShadowUprightBoldSmall4, all.PlateShadowUprightBoldSmall6,
                        all.PlateShadowUprightBoldSmall8, all.LineShadowUprightBoldSmall0, all.LineShadowUprightBoldSmall5, all.PlateShadowUprightLightMedium0, all.PlateShadowUprightLightMedium2] as Array<ResourceId>)[i % 10];
            case 59:
                return ([all.PlateShadowUprightLightMedium4, all.PlateShadowUprightLightMedium6, all.PlateShadowUprightLightMedium8, all.LineShadowUprightLightMedium0, all.LineShadowUprightLightMedium5,
                        all.PlateShadowUprightRegularMedium0, all.PlateShadowUprightRegularMedium2, all.PlateShadowUprightRegularMedium4, all.PlateShadowUprightRegularMedium6, all.PlateShadowUprightRegularMedium8] as Array<ResourceId>)[i % 10];
            case 60:
                return ([all.LineShadowUprightRegularMedium0, all.LineShadowUprightRegularMedium5, all.PlateShadowUprightBoldMedium0, all.PlateShadowUprightBoldMedium2, all.PlateShadowUprightBoldMedium4,
                        all.PlateShadowUprightBoldMedium6, all.PlateShadowUprightBoldMedium8, all.LineShadowUprightBoldMedium0, all.LineShadowUprightBoldMedium5, all.PlateShadowUprightLightLarge0] as Array<ResourceId>)[i % 10];
            case 61:
                return ([all.PlateShadowUprightLightLarge2, all.PlateShadowUprightLightLarge4, all.PlateShadowUprightLightLarge6, all.PlateShadowUprightLightLarge8, all.LineShadowUprightLightLarge0,
                        all.LineShadowUprightLightLarge5, all.PlateShadowUprightRegularLarge0, all.PlateShadowUprightRegularLarge2, all.PlateShadowUprightRegularLarge4, all.PlateShadowUprightRegularLarge6] as Array<ResourceId>)[i % 10];
            case 62:
                return ([all.PlateShadowUprightRegularLarge8, all.LineShadowUprightRegularLarge0, all.LineShadowUprightRegularLarge5, all.PlateShadowUprightBoldLarge0, all.PlateShadowUprightBoldLarge2,
                        all.PlateShadowUprightBoldLarge4, all.PlateShadowUprightBoldLarge6, all.PlateShadowUprightBoldLarge8, all.LineShadowUprightBoldLarge0, all.LineShadowUprightBoldLarge5] as Array<ResourceId>)[i % 10];
            case 63:
                return ([all.PlateHalftoneSlantedLightSmall0, all.PlateHalftoneSlantedLightSmall2, all.PlateHalftoneSlantedLightSmall4, all.PlateHalftoneSlantedLightSmall6, all.PlateHalftoneSlantedLightSmall8,
                        all.LineHalftoneSlantedLightSmall0, all.LineHalftoneSlantedLightSmall5, all.PlateHalftoneSlantedRegularSmall0, all.PlateHalftoneSlantedRegularSmall2, all.PlateHalftoneSlantedRegularSmall4] as Array<ResourceId>)[i % 10];
            case 64:
                return ([all.PlateHalftoneSlantedRegularSmall6, all.PlateHalftoneSlantedRegularSmall8, all.LineHalftoneSlantedRegularSmall0, all.LineHalftoneSlantedRegularSmall5, all.PlateHalftoneSlantedBoldSmall0,
                        all.PlateHalftoneSlantedBoldSmall2, all.PlateHalftoneSlantedBoldSmall4, all.PlateHalftoneSlantedBoldSmall6, all.PlateHalftoneSlantedBoldSmall8, all.LineHalftoneSlantedBoldSmall0] as Array<ResourceId>)[i % 10];
            case 65:
                return ([all.LineHalftoneSlantedBoldSmall5, all.PlateHalftoneSlantedLightMedium0, all.PlateHalftoneSlantedLightMedium2, all.PlateHalftoneSlantedLightMedium4, all.PlateHalftoneSlantedLightMedium6,
                        all.PlateHalftoneSlantedLightMedium8, all.LineHalftoneSlantedLightMedium0, all.LineHalftoneSlantedLightMedium5, all.PlateHalftoneSlantedRegularMedium0, all.PlateHalftoneSlantedRegularMedium2] as Array<ResourceId>)[i % 10];
            case 66:
                return ([all.PlateHalftoneSlantedRegularMedium4, all.PlateHalftoneSlantedRegularMedium6, all.PlateHalftoneSlantedRegularMedium8, all.LineHalftoneSlantedRegularMedium0, all.LineHalftoneSlantedRegularMedium5,
                        all.PlateHalftoneSlantedBoldMedium0, all.PlateHalftoneSlantedBoldMedium2, all.PlateHalftoneSlantedBoldMedium4, all.PlateHalftoneSlantedBoldMedium6, all.PlateHalftoneSlantedBoldMedium8] as Array<ResourceId>)[i % 10];
            case 67:
                return ([all.LineHalftoneSlantedBoldMedium0, all.LineHalftoneSlantedBoldMedium5, all.PlateHalftoneSlantedLightLarge0, all.PlateHalftoneSlantedLightLarge2, all.PlateHalftoneSlantedLightLarge4,
                        all.PlateHalftoneSlantedLightLarge6, all.PlateHalftoneSlantedLightLarge8, all.LineHalftoneSlantedLightLarge0, all.LineHalftoneSlantedLightLarge5, all.PlateHalftoneSlantedRegularLarge0] as Array<ResourceId>)[i % 10];
            case 68:
                return ([all.PlateHalftoneSlantedRegularLarge2, all.PlateHalftoneSlantedRegularLarge4, all.PlateHalftoneSlantedRegularLarge6, all.PlateHalftoneSlantedRegularLarge8, all.LineHalftoneSlantedRegularLarge0,
                        all.LineHalftoneSlantedRegularLarge5, all.PlateHalftoneSlantedBoldLarge0, all.PlateHalftoneSlantedBoldLarge2, all.PlateHalftoneSlantedBoldLarge4, all.PlateHalftoneSlantedBoldLarge6] as Array<ResourceId>)[i % 10];
            case 69:
                return ([all.PlateHalftoneSlantedBoldLarge8, all.LineHalftoneSlantedBoldLarge0, all.LineHalftoneSlantedBoldLarge5, all.PlateHalftoneUprightLightSmall0, all.PlateHalftoneUprightLightSmall2,
                        all.PlateHalftoneUprightLightSmall4, all.PlateHalftoneUprightLightSmall6, all.PlateHalftoneUprightLightSmall8, all.LineHalftoneUprightLightSmall0, all.LineHalftoneUprightLightSmall5] as Array<ResourceId>)[i % 10];
            case 70:
                return ([all.PlateHalftoneUprightRegularSmall0, all.PlateHalftoneUprightRegularSmall2, all.PlateHalftoneUprightRegularSmall4, all.PlateHalftoneUprightRegularSmall6, all.PlateHalftoneUprightRegularSmall8,
                        all.LineHalftoneUprightRegularSmall0, all.LineHalftoneUprightRegularSmall5, all.PlateHalftoneUprightBoldSmall0, all.PlateHalftoneUprightBoldSmall2, all.PlateHalftoneUprightBoldSmall4] as Array<ResourceId>)[i % 10];
            case 71:
                return ([all.PlateHalftoneUprightBoldSmall6, all.PlateHalftoneUprightBoldSmall8, all.LineHalftoneUprightBoldSmall0, all.LineHalftoneUprightBoldSmall5, all.PlateHalftoneUprightLightMedium0,
                        all.PlateHalftoneUprightLightMedium2, all.PlateHalftoneUprightLightMedium4, all.PlateHalftoneUprightLightMedium6, all.PlateHalftoneUprightLightMedium8, all.LineHalftoneUprightLightMedium0] as Array<ResourceId>)[i % 10];
            case 72:
                return ([all.LineHalftoneUprightLightMedium5, all.PlateHalftoneUprightRegularMedium0, all.PlateHalftoneUprightRegularMedium2, all.PlateHalftoneUprightRegularMedium4, all.PlateHalftoneUprightRegularMedium6,
                        all.PlateHalftoneUprightRegularMedium8, all.LineHalftoneUprightRegularMedium0, all.LineHalftoneUprightRegularMedium5, all.PlateHalftoneUprightBoldMedium0, all.PlateHalftoneUprightBoldMedium2] as Array<ResourceId>)[i % 10];
            case 73:
                return ([all.PlateHalftoneUprightBoldMedium4, all.PlateHalftoneUprightBoldMedium6, all.PlateHalftoneUprightBoldMedium8, all.LineHalftoneUprightBoldMedium0, all.LineHalftoneUprightBoldMedium5,
                        all.PlateHalftoneUprightLightLarge0, all.PlateHalftoneUprightLightLarge2, all.PlateHalftoneUprightLightLarge4, all.PlateHalftoneUprightLightLarge6, all.PlateHalftoneUprightLightLarge8] as Array<ResourceId>)[i % 10];
            case 74:
                return ([all.LineHalftoneUprightLightLarge0, all.LineHalftoneUprightLightLarge5, all.PlateHalftoneUprightRegularLarge0, all.PlateHalftoneUprightRegularLarge2, all.PlateHalftoneUprightRegularLarge4,
                        all.PlateHalftoneUprightRegularLarge6, all.PlateHalftoneUprightRegularLarge8, all.LineHalftoneUprightRegularLarge0, all.LineHalftoneUprightRegularLarge5, all.PlateHalftoneUprightBoldLarge0] as Array<ResourceId>)[i % 10];
            case 75:
                return ([all.PlateHalftoneUprightBoldLarge2, all.PlateHalftoneUprightBoldLarge4, all.PlateHalftoneUprightBoldLarge6, all.PlateHalftoneUprightBoldLarge8, all.LineHalftoneUprightBoldLarge0,
                        all.LineHalftoneUprightBoldLarge5, all.PlateNagareSlantedLightSmall0, all.PlateNagareSlantedLightSmall2, all.PlateNagareSlantedLightSmall4, all.PlateNagareSlantedLightSmall6] as Array<ResourceId>)[i % 10];
            case 76:
                return ([all.PlateNagareSlantedLightSmall8, all.LineNagareSlantedLightSmall0, all.LineNagareSlantedLightSmall5, all.PlateNagareSlantedRegularSmall0, all.PlateNagareSlantedRegularSmall2,
                        all.PlateNagareSlantedRegularSmall4, all.PlateNagareSlantedRegularSmall6, all.PlateNagareSlantedRegularSmall8, all.LineNagareSlantedRegularSmall0, all.LineNagareSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 77:
                return ([all.PlateNagareSlantedBoldSmall0, all.PlateNagareSlantedBoldSmall2, all.PlateNagareSlantedBoldSmall4, all.PlateNagareSlantedBoldSmall6, all.PlateNagareSlantedBoldSmall8,
                        all.LineNagareSlantedBoldSmall0, all.LineNagareSlantedBoldSmall5, all.PlateNagareSlantedLightMedium0, all.PlateNagareSlantedLightMedium2, all.PlateNagareSlantedLightMedium4] as Array<ResourceId>)[i % 10];
            case 78:
                return ([all.PlateNagareSlantedLightMedium6, all.PlateNagareSlantedLightMedium8, all.LineNagareSlantedLightMedium0, all.LineNagareSlantedLightMedium5, all.PlateNagareSlantedRegularMedium0,
                        all.PlateNagareSlantedRegularMedium2, all.PlateNagareSlantedRegularMedium4, all.PlateNagareSlantedRegularMedium6, all.PlateNagareSlantedRegularMedium8, all.LineNagareSlantedRegularMedium0] as Array<ResourceId>)[i % 10];
            case 79:
                return ([all.LineNagareSlantedRegularMedium5, all.PlateNagareSlantedBoldMedium0, all.PlateNagareSlantedBoldMedium2, all.PlateNagareSlantedBoldMedium4, all.PlateNagareSlantedBoldMedium6,
                        all.PlateNagareSlantedBoldMedium8, all.LineNagareSlantedBoldMedium0, all.LineNagareSlantedBoldMedium5, all.PlateNagareSlantedLightLarge0, all.PlateNagareSlantedLightLarge2] as Array<ResourceId>)[i % 10];
            case 80:
                return ([all.PlateNagareSlantedLightLarge4, all.PlateNagareSlantedLightLarge6, all.PlateNagareSlantedLightLarge8, all.LineNagareSlantedLightLarge0, all.LineNagareSlantedLightLarge5,
                        all.PlateNagareSlantedRegularLarge0, all.PlateNagareSlantedRegularLarge2, all.PlateNagareSlantedRegularLarge4, all.PlateNagareSlantedRegularLarge6, all.PlateNagareSlantedRegularLarge8] as Array<ResourceId>)[i % 10];
            default:
                return ([all.LineNagareSlantedRegularLarge0, all.LineNagareSlantedRegularLarge5, all.PlateNagareSlantedBoldLarge0, all.PlateNagareSlantedBoldLarge2, all.PlateNagareSlantedBoldLarge4,
                        all.PlateNagareSlantedBoldLarge6, all.PlateNagareSlantedBoldLarge8, all.LineNagareSlantedBoldLarge0, all.LineNagareSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
        }
    }

    // 1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function cells(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [78, 108, 120, 106, 192, 90, 120, 192, 192, 176] as Array<Number>;
            case 1: return [94, 129, 104, 88, 192, 69, 104, 192, 192, 173] as Array<Number>;
            case 2: return [104, 143, 94, 76, 192, 55, 94, 192, 192, 171] as Array<Number>;
            case 3: return [78, 92, 120, 106, 192, 106, 120, 192, 192, 192] as Array<Number>;
            case 4: return [94, 110, 104, 88, 192, 88, 104, 192, 192, 192] as Array<Number>;
            case 5: return [104, 122, 94, 76, 192, 76, 94, 192, 192, 192] as Array<Number>;
            case 6: return [112, 108, 120, 96, 170, 93, 108, 189, 157, 186] as Array<Number>;
            case 7: return [125, 124, 111, 81, 167, 76, 97, 189, 154, 184] as Array<Number>;
            default: return [142, 140, 100, 66, 164, 61, 84, 188, 148, 183] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [120, 90, 150, 210] as Array<Number>;
            case 1: return [104, 69, 182, 252] as Array<Number>;
            case 2: return [94, 55, 202, 280] as Array<Number>;
            case 3: return [120, 106, 150, 178] as Array<Number>;
            case 4: return [104, 88, 182, 214] as Array<Number>;
            case 5: return [94, 76, 202, 238] as Array<Number>;
            case 6: return [108, 93, 174, 204] as Array<Number>;
            case 7: return [97, 76, 195, 237] as Array<Number>;
            default: return [84, 61, 222, 267] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[125, 112, 70, 183], [195, 96, 70, 183]] as Array<Array<Number>>;
            case 1: return [[110, 95, 85, 220], [195, 76, 85, 220]] as Array<Array<Number>>;
            case 2: return [[100, 83, 95, 246], [195, 62, 95, 246]] as Array<Array<Number>>;
            case 3: return [[125, 111, 140, 168]] as Array<Array<Number>>;
            case 4: return [[110, 94, 170, 202]] as Array<Array<Number>>;
            case 5: return [[100, 82, 190, 226]] as Array<Array<Number>>;
            case 6: return [[171, 98, 101, 24], [155, 122, 107, 24], [143, 146, 104, 24], [133, 170, 114, 24], [134, 194, 125, 24], [142, 218, 105, 24], [129, 242, 105, 24], [121, 266, 99, 25]] as Array<Array<Number>>;
            case 7: return [[168, 82, 114, 28], [151, 110, 119, 28], [136, 138, 117, 28], [124, 166, 132, 28], [126, 194, 143, 28], [134, 222, 121, 28], [120, 250, 120, 28], [110, 278, 114, 29]] as Array<Array<Number>>;
            default: return [[164, 67, 130, 31], [145, 98, 136, 32], [127, 130, 135, 32], [114, 162, 161, 32], [116, 194, 162, 32], [125, 226, 137, 32], [109, 258, 136, 32], [98, 290, 127, 32]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-150, 153, 300, 57, 300, 330, -150, 330] as Array<Number>;
            case 1: return [-134, 174, 316, 78, 316, 351, -134, 351] as Array<Number>;
            case 2: return [-124, 188, 326, 92, 326, 365, -124, 365] as Array<Number>;
            case 3: return [-150, 89, 300, 89, 300, 314, -150, 314] as Array<Number>;
            case 4: return [-134, 107, 316, 107, 316, 332, -134, 332] as Array<Number>;
            case 5: return [-124, 119, 326, 119, 326, 344, -124, 344] as Array<Number>;
            case 6: return [-138, 121, 312, 82, 312, 327, -138, 327] as Array<Number>;
            case 7: return [-127, 138, 323, 99, 323, 344, -127, 344] as Array<Number>;
            default: return [-114, 153, 336, 114, 336, 359, -114, 359] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[-150, 67, 300, -28, 300, -150, -150, -150], [-150, 238, 300, 143, 300, 390, -150, 390]] as Array<Array<Number>>;
            case 1: return [[-134, 70, 316, -26, 316, -129, -134, -129], [-134, 278, 316, 182, 316, 411, -134, 411]] as Array<Array<Number>>;
            case 2: return [[-124, 72, 326, -24, 326, -115, -124, -115], [-124, 304, 326, 208, 326, 425, -124, 425]] as Array<Array<Number>>;
            case 3: return [] as Array<Array<Number>>;
            case 4: return [] as Array<Array<Number>>;
            case 5: return [] as Array<Array<Number>>;
            case 6: return [[-138, 30, 312, -9, 312, -153, -138, -153], [-138, 213, 312, 173, 312, 387, -138, 387], [73, 3, 15, 108, -138, 121, -138, 22], [175, -5, 117, 99, 312, 82, 312, -17], [57, 104, -1, 209, -138, 221, -138, 121], [158, 95, 100, 200, 312, 181, 312, 82]] as Array<Array<Number>>;
            case 7: return [[-127, 32, 323, -8, 323, -136, -127, -136], [-127, 245, 323, 205, 323, 404, -127, 404], [84, 5, 17, 126, -127, 138, -127, 24], [196, -4, 129, 116, 323, 99, 323, -16], [66, 121, -1, 242, -127, 253, -127, 138], [179, 112, 112, 232, 323, 213, 323, 99]] as Array<Array<Number>>;
            default: return [[-114, 33, 336, -7, 336, -121, -114, -121], [-114, 274, 336, 234, 336, 419, -114, 419], [94, 6, 19, 142, -114, 153, -114, 25], [223, -5, 148, 130, 336, 114, 336, -15], [73, 137, -2, 272, -114, 282, -114, 153], [202, 126, 127, 261, 336, 242, 336, 114]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [112, 129, 141, 103, 120, 132, 111, 124, 139] as Array<Number>;

    // 1つの大きさの、色の帯の数
    const COLORS = 12;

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
        [120, 90, 11],
        [104, 69, 12],
        [94, 55, 14],
    ] as Array<Array<Number>>;

    // 大きさ * COLORS + 種類
    function color(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.ColorSmall0, all.ColorOceanSmall0, all.ColorAuroraSmall0, all.ColorForestSmall0, all.ColorFlameSmall0,
                        all.ColorSakuraSmall0, all.ColorMonoSmall0, all.ColorBlackSmall0, all.ColorWhitestoneSmall0, all.ColorTealGreenSmall0] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.ColorRedPinkSmall0, all.ColorSunriseSmall0, all.ColorMedium0, all.ColorOceanMedium0, all.ColorAuroraMedium0,
                        all.ColorForestMedium0, all.ColorFlameMedium0, all.ColorSakuraMedium0, all.ColorMonoMedium0, all.ColorBlackMedium0] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.ColorWhitestoneMedium0, all.ColorTealGreenMedium0, all.ColorRedPinkMedium0, all.ColorSunriseMedium0, all.ColorLarge0,
                        all.ColorOceanLarge0, all.ColorAuroraLarge0, all.ColorForestLarge0, all.ColorFlameLarge0, all.ColorSakuraLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([all.ColorMonoLarge0, all.ColorBlackLarge0, all.ColorWhitestoneLarge0, all.ColorTealGreenLarge0, all.ColorRedPinkLarge0,
                        all.ColorSunriseLarge0] as Array<ResourceId>)[i % 10];
        }
    }

    // 外周の絵の左上
    const RING_AT = [
        [98, 0],
        [195, 0],
        [39, 37],
        [302, 37],
        [3, 88],
        [353, 88],
        [39, 302],
        [302, 302],
        [98, 353],
        [195, 353],
    ] as Array<Array<Number>>;

    // 外周の絵。RING_AT の順
    function ring(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            default:
                return ([all.RingLeft0, all.RingRight0, all.RingLeft37, all.RingRight37, all.RingLeft88,
                        all.RingRight88, all.RingLeft302, all.RingRight302, all.RingLeft353, all.RingRight353] as Array<ResourceId>)[i % 10];
        }
    }

    // 波の絵の左上。xとyを3桁ずつ並べる
    const WAVE_AT = "065001065001116001080001080001135001098001098001154001116001116001174001135001135001195001154001154001212002174001174001229005195001195001246010213002213002262017231005231005278026249010249010292038267017267017306050283026283026318065299038299038329080314050314050338097327065327065341116314080314080338135299097299097329154283116283116318174267135267135306195249154249154292212231174231174278229213195213195262246195213195213246262174231174231229278154249154249212292135267135267195306116283116283174318097299097299154329080314080314135338065327065327116341050314050314097338038299038299080329026283026283065318017267017267050306010249010249038292005231005231026278002213002213017262001195001195010246001174001174005229001154001154002212001135001135001195001116001116001174001097001097001154001080001080001135001065001065001116001050001050001097001038001038001080001026001026001065001017001017001050001010001010002038001005001005005026001002001002010017002001002001017010005001005001026005010001010001038002017001017001050001026001026001065001038001038001080001050001050001097001";

    // 波の絵。分 * 3 + 重ねる順
    function wave(i as Number) as ResourceId {
        var all = Rez.Drawables;
        switch (i / 10) {
            case 0:
                return ([all.Wave0x0, all.Wave0x1, all.Wave0x2, all.Wave1x0, all.Wave1x1,
                        all.Wave1x2, all.Wave2x0, all.Wave2x1, all.Wave2x2, all.Wave3x0] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.Wave3x1, all.Wave3x2, all.Wave4x0, all.Wave4x1, all.Wave4x2,
                        all.Wave5x0, all.Wave5x1, all.Wave5x2, all.Wave6x0, all.Wave6x1] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.Wave6x2, all.Wave7x0, all.Wave7x1, all.Wave7x2, all.Wave8x0,
                        all.Wave8x1, all.Wave8x2, all.Wave9x0, all.Wave9x1, all.Wave9x2] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.Wave10x0, all.Wave10x1, all.Wave10x2, all.Wave11x0, all.Wave11x1,
                        all.Wave11x2, all.Wave12x0, all.Wave12x1, all.Wave12x2, all.Wave13x0] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.Wave13x1, all.Wave13x2, all.Wave14x0, all.Wave14x1, all.Wave14x2,
                        all.Wave15x0, all.Wave15x1, all.Wave15x2, all.Wave16x0, all.Wave16x1] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.Wave16x2, all.Wave17x0, all.Wave17x1, all.Wave17x2, all.Wave18x0,
                        all.Wave18x1, all.Wave18x2, all.Wave19x0, all.Wave19x1, all.Wave19x2] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.Wave20x0, all.Wave20x1, all.Wave20x2, all.Wave21x0, all.Wave21x1,
                        all.Wave21x2, all.Wave22x0, all.Wave22x1, all.Wave22x2, all.Wave23x0] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.Wave23x1, all.Wave23x2, all.Wave24x0, all.Wave24x1, all.Wave24x2,
                        all.Wave25x0, all.Wave25x1, all.Wave25x2, all.Wave26x0, all.Wave26x1] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.Wave26x2, all.Wave27x0, all.Wave27x1, all.Wave27x2, all.Wave28x0,
                        all.Wave28x1, all.Wave28x2, all.Wave29x0, all.Wave29x1, all.Wave29x2] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.Wave30x0, all.Wave30x1, all.Wave30x2, all.Wave31x0, all.Wave31x1,
                        all.Wave31x2, all.Wave32x0, all.Wave32x1, all.Wave32x2, all.Wave33x0] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.Wave33x1, all.Wave33x2, all.Wave34x0, all.Wave34x1, all.Wave34x2,
                        all.Wave35x0, all.Wave35x1, all.Wave35x2, all.Wave36x0, all.Wave36x1] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.Wave36x2, all.Wave37x0, all.Wave37x1, all.Wave37x2, all.Wave38x0,
                        all.Wave38x1, all.Wave38x2, all.Wave39x0, all.Wave39x1, all.Wave39x2] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.Wave40x0, all.Wave40x1, all.Wave40x2, all.Wave41x0, all.Wave41x1,
                        all.Wave41x2, all.Wave42x0, all.Wave42x1, all.Wave42x2, all.Wave43x0] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.Wave43x1, all.Wave43x2, all.Wave44x0, all.Wave44x1, all.Wave44x2,
                        all.Wave45x0, all.Wave45x1, all.Wave45x2, all.Wave46x0, all.Wave46x1] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.Wave46x2, all.Wave47x0, all.Wave47x1, all.Wave47x2, all.Wave48x0,
                        all.Wave48x1, all.Wave48x2, all.Wave49x0, all.Wave49x1, all.Wave49x2] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.Wave50x0, all.Wave50x1, all.Wave50x2, all.Wave51x0, all.Wave51x1,
                        all.Wave51x2, all.Wave52x0, all.Wave52x1, all.Wave52x2, all.Wave53x0] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.Wave53x1, all.Wave53x2, all.Wave54x0, all.Wave54x1, all.Wave54x2,
                        all.Wave55x0, all.Wave55x1, all.Wave55x2, all.Wave56x0, all.Wave56x1] as Array<ResourceId>)[i % 10];
            default:
                return ([all.Wave56x2, all.Wave57x0, all.Wave57x1, all.Wave57x2, all.Wave58x0,
                        all.Wave58x1, all.Wave58x2, all.Wave59x0, all.Wave59x1, all.Wave59x2] as Array<ResourceId>)[i % 10];
        }
    }

    // 波の色。重ねる順。元の色、続けて配色の順
    const WAVE_COLORS = [
        [0xFFE3B8, 0xFF8A4C, 0xFF4B3A],
        [0xA8F5E6, 0x18B6E8, 0x2F5BEA],
        [0x8DFF9A, 0x22B8C8, 0x7A4BE8],
        [0xF0F27A, 0x5FD35A, 0x0F9D6B],
        [0xFFE04A, 0xFF7A1F, 0xE02F2F],
        [0xFFE0E6, 0xFF7FB2, 0xC04BD8],
        [0xFFFFFF, 0xC3C9D2, 0x7D8694],
        [0xFBFF45, 0xD6F000, 0x8AC400],
        [0xFFFFFF, 0x7FD4FF, 0x1E9BFF],
        [0xEAFF4D, 0x2FE6A6, 0x00B8C4],
        [0xFFC21F, 0xFF6A4A, 0xFF2F6E],
        [0xFFC65C, 0xFF6F7D, 0x5B4BE0],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;
}
