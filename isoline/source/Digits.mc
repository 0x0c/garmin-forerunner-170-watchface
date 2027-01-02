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
            case 0: return [92, 126, 106, 91, 192, 73, 106, 191, 192, 173] as Array<Number>;
            case 1: return [102, 144, 96, 75, 192, 55, 96, 191, 192, 171] as Array<Number>;
            case 2: return [118, 165, 80, 57, 192, 33, 80, 191, 192, 167] as Array<Number>;
            case 3: return [92, 106, 106, 92, 192, 92, 106, 192, 192, 192] as Array<Number>;
            case 4: return [102, 122, 96, 76, 192, 76, 96, 192, 192, 192] as Array<Number>;
            case 5: return [118, 140, 80, 58, 192, 58, 80, 192, 192, 192] as Array<Number>;
            case 6: return [124, 122, 112, 83, 168, 79, 98, 188, 154, 184] as Array<Number>;
            case 7: return [141, 139, 100, 67, 164, 61, 85, 189, 149, 183] as Array<Number>;
            default: return [160, 157, 87, 50, 160, 44, 69, 188, 142, 182] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [106, 73, 178, 244] as Array<Number>;
            case 1: return [96, 55, 198, 280] as Array<Number>;
            case 2: return [80, 33, 230, 323] as Array<Number>;
            case 3: return [106, 92, 178, 206] as Array<Number>;
            case 4: return [96, 76, 198, 238] as Array<Number>;
            case 5: return [80, 58, 230, 274] as Array<Number>;
            case 6: return [98, 79, 194, 231] as Array<Number>;
            case 7: return [85, 61, 220, 267] as Array<Number>;
            default: return [69, 44, 251, 301] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[113, 101, 82, 207], [195, 83, 82, 207]] as Array<Array<Number>>;
            case 1: return [[103, 86, 92, 239], [195, 66, 92, 239]] as Array<Array<Number>>;
            case 2: return [[88, 69, 107, 276], [195, 45, 107, 276]] as Array<Array<Number>>;
            case 3: return [[113, 100, 164, 190]] as Array<Array<Number>>;
            case 4: return [[103, 85, 184, 220]] as Array<Array<Number>>;
            case 5: return [[88, 68, 214, 254]] as Array<Array<Number>>;
            case 6: return [[168, 85, 114, 27], [151, 112, 119, 27], [136, 139, 118, 28], [125, 167, 130, 27], [126, 194, 142, 27], [134, 221, 120, 28], [120, 249, 119, 27], [111, 276, 113, 28]] as Array<Array<Number>>;
            case 7: return [[164, 67, 130, 31], [145, 98, 136, 32], [128, 130, 133, 32], [114, 162, 161, 32], [116, 194, 163, 32], [126, 226, 136, 32], [110, 258, 136, 32], [99, 290, 125, 32]] as Array<Array<Number>>;
            default: return [[160, 50, 148, 36], [138, 86, 155, 36], [118, 122, 153, 36], [103, 158, 183, 36], [105, 194, 185, 36], [116, 230, 156, 36], [98, 266, 155, 36], [85, 302, 146, 37]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-136, 170, 314, 74, 314, 347, -136, 347] as Array<Number>;
            case 1: return [-126, 188, 324, 92, 324, 365, -126, 365] as Array<Number>;
            case 2: return [-110, 209, 340, 114, 340, 387, -110, 387] as Array<Number>;
            case 3: return [-136, 103, 314, 103, 314, 328, -136, 328] as Array<Number>;
            case 4: return [-126, 119, 324, 119, 324, 344, -126, 344] as Array<Number>;
            case 5: return [-110, 137, 340, 137, 340, 362, -110, 362] as Array<Number>;
            case 6: return [-128, 135, 322, 96, 322, 341, -128, 341] as Array<Number>;
            case 7: return [-115, 153, 335, 114, 335, 359, -115, 359] as Array<Number>;
            default: return [-99, 170, 351, 131, 351, 376, -99, 376] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[-136, 70, 314, -26, 314, -133, -136, -133], [-136, 270, 314, 174, 314, 407, -136, 407]] as Array<Array<Number>>;
            case 1: return [[-126, 72, 324, -23, 324, -115, -126, -115], [-126, 304, 324, 208, 324, 425, -126, 425]] as Array<Array<Number>>;
            case 2: return [[-110, 76, 340, -20, 340, -93, -110, -93], [-110, 343, 340, 248, 340, 447, -110, 447]] as Array<Array<Number>>;
            case 3: return [] as Array<Array<Number>>;
            case 4: return [] as Array<Array<Number>>;
            case 5: return [] as Array<Array<Number>>;
            case 6: return [[-128, 32, 322, -8, 322, -139, -128, -139], [-128, 239, 322, 200, 322, 401, -128, 401], [82, 5, 17, 123, -128, 135, -128, 24], [195, -5, 130, 113, 322, 96, 322, -16], [64, 119, -2, 236, -128, 247, -128, 135], [177, 109, 112, 226, 322, 208, 322, 96]] as Array<Array<Number>>;
            case 7: return [[-115, 33, 335, -6, 335, -121, -115, -121], [-115, 274, 335, 234, 335, 419, -115, 419], [93, 7, 18, 142, -115, 153, -115, 25], [221, -4, 146, 130, 335, 114, 335, -14], [74, 137, -1, 272, -115, 282, -115, 153], [201, 126, 127, 260, 335, 242, 335, 114]] as Array<Array<Number>>;
            default: return [[-99, 34, 351, -6, 351, -104, -99, -104], [-99, 307, 351, 267, 351, 436, -99, 436], [106, 8, 22, 160, -99, 170, -99, 26], [253, -5, 168, 147, 351, 131, 351, -14], [83, 154, -1, 306, -99, 315, -99, 170], [230, 141, 145, 293, 351, 275, 351, 131]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [123, 138, 155, 114, 129, 146, 122, 138, 155] as Array<Number>;

    // 等高線の多角形。数字5つずつ。(((形 * 2 + 傾き) * 3 + 大きさ) * 3 + 太さ) * 2 + 数字 / 5。ナガレは傾き0だけ
    function isolines(i as Number) as ResourceId {
        var all = Rez.Strings;
        switch (i / 10) {
            case 0:
                return ([all.LinesStandardSlantedSmallLight0, all.LinesStandardSlantedSmallLight5, all.LinesStandardSlantedSmallRegular0, all.LinesStandardSlantedSmallRegular5, all.LinesStandardSlantedSmallBold0,
                        all.LinesStandardSlantedSmallBold5, all.LinesStandardSlantedMediumLight0, all.LinesStandardSlantedMediumLight5, all.LinesStandardSlantedMediumRegular0, all.LinesStandardSlantedMediumRegular5] as Array<ResourceId>)[i % 10];
            case 1:
                return ([all.LinesStandardSlantedMediumBold0, all.LinesStandardSlantedMediumBold5, all.LinesStandardSlantedLargeLight0, all.LinesStandardSlantedLargeLight5, all.LinesStandardSlantedLargeRegular0,
                        all.LinesStandardSlantedLargeRegular5, all.LinesStandardSlantedLargeBold0, all.LinesStandardSlantedLargeBold5, all.LinesStandardUprightSmallLight0, all.LinesStandardUprightSmallLight5] as Array<ResourceId>)[i % 10];
            case 2:
                return ([all.LinesStandardUprightSmallRegular0, all.LinesStandardUprightSmallRegular5, all.LinesStandardUprightSmallBold0, all.LinesStandardUprightSmallBold5, all.LinesStandardUprightMediumLight0,
                        all.LinesStandardUprightMediumLight5, all.LinesStandardUprightMediumRegular0, all.LinesStandardUprightMediumRegular5, all.LinesStandardUprightMediumBold0, all.LinesStandardUprightMediumBold5] as Array<ResourceId>)[i % 10];
            case 3:
                return ([all.LinesStandardUprightLargeLight0, all.LinesStandardUprightLargeLight5, all.LinesStandardUprightLargeRegular0, all.LinesStandardUprightLargeRegular5, all.LinesStandardUprightLargeBold0,
                        all.LinesStandardUprightLargeBold5, all.LinesChamferSlantedSmallLight0, all.LinesChamferSlantedSmallLight5, all.LinesChamferSlantedSmallRegular0, all.LinesChamferSlantedSmallRegular5] as Array<ResourceId>)[i % 10];
            case 4:
                return ([all.LinesChamferSlantedSmallBold0, all.LinesChamferSlantedSmallBold5, all.LinesChamferSlantedMediumLight0, all.LinesChamferSlantedMediumLight5, all.LinesChamferSlantedMediumRegular0,
                        all.LinesChamferSlantedMediumRegular5, all.LinesChamferSlantedMediumBold0, all.LinesChamferSlantedMediumBold5, all.LinesChamferSlantedLargeLight0, all.LinesChamferSlantedLargeLight5] as Array<ResourceId>)[i % 10];
            case 5:
                return ([all.LinesChamferSlantedLargeRegular0, all.LinesChamferSlantedLargeRegular5, all.LinesChamferSlantedLargeBold0, all.LinesChamferSlantedLargeBold5, all.LinesChamferUprightSmallLight0,
                        all.LinesChamferUprightSmallLight5, all.LinesChamferUprightSmallRegular0, all.LinesChamferUprightSmallRegular5, all.LinesChamferUprightSmallBold0, all.LinesChamferUprightSmallBold5] as Array<ResourceId>)[i % 10];
            case 6:
                return ([all.LinesChamferUprightMediumLight0, all.LinesChamferUprightMediumLight5, all.LinesChamferUprightMediumRegular0, all.LinesChamferUprightMediumRegular5, all.LinesChamferUprightMediumBold0,
                        all.LinesChamferUprightMediumBold5, all.LinesChamferUprightLargeLight0, all.LinesChamferUprightLargeLight5, all.LinesChamferUprightLargeRegular0, all.LinesChamferUprightLargeRegular5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([all.LinesChamferUprightLargeBold0, all.LinesChamferUprightLargeBold5, all.LinesPixelSlantedSmallLight0, all.LinesPixelSlantedSmallLight5, all.LinesPixelSlantedSmallRegular0,
                        all.LinesPixelSlantedSmallRegular5, all.LinesPixelSlantedSmallBold0, all.LinesPixelSlantedSmallBold5, all.LinesPixelSlantedMediumLight0, all.LinesPixelSlantedMediumLight5] as Array<ResourceId>)[i % 10];
            case 8:
                return ([all.LinesPixelSlantedMediumRegular0, all.LinesPixelSlantedMediumRegular5, all.LinesPixelSlantedMediumBold0, all.LinesPixelSlantedMediumBold5, all.LinesPixelSlantedLargeLight0,
                        all.LinesPixelSlantedLargeLight5, all.LinesPixelSlantedLargeRegular0, all.LinesPixelSlantedLargeRegular5, all.LinesPixelSlantedLargeBold0, all.LinesPixelSlantedLargeBold5] as Array<ResourceId>)[i % 10];
            case 9:
                return ([all.LinesPixelUprightSmallLight0, all.LinesPixelUprightSmallLight5, all.LinesPixelUprightSmallRegular0, all.LinesPixelUprightSmallRegular5, all.LinesPixelUprightSmallBold0,
                        all.LinesPixelUprightSmallBold5, all.LinesPixelUprightMediumLight0, all.LinesPixelUprightMediumLight5, all.LinesPixelUprightMediumRegular0, all.LinesPixelUprightMediumRegular5] as Array<ResourceId>)[i % 10];
            case 10:
                return ([all.LinesPixelUprightMediumBold0, all.LinesPixelUprightMediumBold5, all.LinesPixelUprightLargeLight0, all.LinesPixelUprightLargeLight5, all.LinesPixelUprightLargeRegular0,
                        all.LinesPixelUprightLargeRegular5, all.LinesPixelUprightLargeBold0, all.LinesPixelUprightLargeBold5, all.LinesInlineSlantedSmallLight0, all.LinesInlineSlantedSmallLight5] as Array<ResourceId>)[i % 10];
            case 11:
                return ([all.LinesInlineSlantedSmallRegular0, all.LinesInlineSlantedSmallRegular5, all.LinesInlineSlantedSmallBold0, all.LinesInlineSlantedSmallBold5, all.LinesInlineSlantedMediumLight0,
                        all.LinesInlineSlantedMediumLight5, all.LinesInlineSlantedMediumRegular0, all.LinesInlineSlantedMediumRegular5, all.LinesInlineSlantedMediumBold0, all.LinesInlineSlantedMediumBold5] as Array<ResourceId>)[i % 10];
            case 12:
                return ([all.LinesInlineSlantedLargeLight0, all.LinesInlineSlantedLargeLight5, all.LinesInlineSlantedLargeRegular0, all.LinesInlineSlantedLargeRegular5, all.LinesInlineSlantedLargeBold0,
                        all.LinesInlineSlantedLargeBold5, all.LinesInlineUprightSmallLight0, all.LinesInlineUprightSmallLight5, all.LinesInlineUprightSmallRegular0, all.LinesInlineUprightSmallRegular5] as Array<ResourceId>)[i % 10];
            case 13:
                return ([all.LinesInlineUprightSmallBold0, all.LinesInlineUprightSmallBold5, all.LinesInlineUprightMediumLight0, all.LinesInlineUprightMediumLight5, all.LinesInlineUprightMediumRegular0,
                        all.LinesInlineUprightMediumRegular5, all.LinesInlineUprightMediumBold0, all.LinesInlineUprightMediumBold5, all.LinesInlineUprightLargeLight0, all.LinesInlineUprightLargeLight5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([all.LinesInlineUprightLargeRegular0, all.LinesInlineUprightLargeRegular5, all.LinesInlineUprightLargeBold0, all.LinesInlineUprightLargeBold5, all.LinesShadowSlantedSmallLight0,
                        all.LinesShadowSlantedSmallLight5, all.LinesShadowSlantedSmallRegular0, all.LinesShadowSlantedSmallRegular5, all.LinesShadowSlantedSmallBold0, all.LinesShadowSlantedSmallBold5] as Array<ResourceId>)[i % 10];
            case 15:
                return ([all.LinesShadowSlantedMediumLight0, all.LinesShadowSlantedMediumLight5, all.LinesShadowSlantedMediumRegular0, all.LinesShadowSlantedMediumRegular5, all.LinesShadowSlantedMediumBold0,
                        all.LinesShadowSlantedMediumBold5, all.LinesShadowSlantedLargeLight0, all.LinesShadowSlantedLargeLight5, all.LinesShadowSlantedLargeRegular0, all.LinesShadowSlantedLargeRegular5] as Array<ResourceId>)[i % 10];
            case 16:
                return ([all.LinesShadowSlantedLargeBold0, all.LinesShadowSlantedLargeBold5, all.LinesShadowUprightSmallLight0, all.LinesShadowUprightSmallLight5, all.LinesShadowUprightSmallRegular0,
                        all.LinesShadowUprightSmallRegular5, all.LinesShadowUprightSmallBold0, all.LinesShadowUprightSmallBold5, all.LinesShadowUprightMediumLight0, all.LinesShadowUprightMediumLight5] as Array<ResourceId>)[i % 10];
            case 17:
                return ([all.LinesShadowUprightMediumRegular0, all.LinesShadowUprightMediumRegular5, all.LinesShadowUprightMediumBold0, all.LinesShadowUprightMediumBold5, all.LinesShadowUprightLargeLight0,
                        all.LinesShadowUprightLargeLight5, all.LinesShadowUprightLargeRegular0, all.LinesShadowUprightLargeRegular5, all.LinesShadowUprightLargeBold0, all.LinesShadowUprightLargeBold5] as Array<ResourceId>)[i % 10];
            case 18:
                return ([all.LinesHalftoneSlantedSmallLight0, all.LinesHalftoneSlantedSmallLight5, all.LinesHalftoneSlantedSmallRegular0, all.LinesHalftoneSlantedSmallRegular5, all.LinesHalftoneSlantedSmallBold0,
                        all.LinesHalftoneSlantedSmallBold5, all.LinesHalftoneSlantedMediumLight0, all.LinesHalftoneSlantedMediumLight5, all.LinesHalftoneSlantedMediumRegular0, all.LinesHalftoneSlantedMediumRegular5] as Array<ResourceId>)[i % 10];
            case 19:
                return ([all.LinesHalftoneSlantedMediumBold0, all.LinesHalftoneSlantedMediumBold5, all.LinesHalftoneSlantedLargeLight0, all.LinesHalftoneSlantedLargeLight5, all.LinesHalftoneSlantedLargeRegular0,
                        all.LinesHalftoneSlantedLargeRegular5, all.LinesHalftoneSlantedLargeBold0, all.LinesHalftoneSlantedLargeBold5, all.LinesHalftoneUprightSmallLight0, all.LinesHalftoneUprightSmallLight5] as Array<ResourceId>)[i % 10];
            case 20:
                return ([all.LinesHalftoneUprightSmallRegular0, all.LinesHalftoneUprightSmallRegular5, all.LinesHalftoneUprightSmallBold0, all.LinesHalftoneUprightSmallBold5, all.LinesHalftoneUprightMediumLight0,
                        all.LinesHalftoneUprightMediumLight5, all.LinesHalftoneUprightMediumRegular0, all.LinesHalftoneUprightMediumRegular5, all.LinesHalftoneUprightMediumBold0, all.LinesHalftoneUprightMediumBold5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([all.LinesHalftoneUprightLargeLight0, all.LinesHalftoneUprightLargeLight5, all.LinesHalftoneUprightLargeRegular0, all.LinesHalftoneUprightLargeRegular5, all.LinesHalftoneUprightLargeBold0,
                        all.LinesHalftoneUprightLargeBold5, all.LinesNagareSlantedSmallLight0, all.LinesNagareSlantedSmallLight5, all.LinesNagareSlantedSmallRegular0, all.LinesNagareSlantedSmallRegular5] as Array<ResourceId>)[i % 10];
            case 22:
                return ([all.LinesNagareSlantedSmallBold0, all.LinesNagareSlantedSmallBold5, all.LinesNagareSlantedMediumLight0, all.LinesNagareSlantedMediumLight5, all.LinesNagareSlantedMediumRegular0,
                        all.LinesNagareSlantedMediumRegular5, all.LinesNagareSlantedMediumBold0, all.LinesNagareSlantedMediumBold5, all.LinesNagareSlantedLargeLight0, all.LinesNagareSlantedLargeLight5] as Array<ResourceId>)[i % 10];
            default:
                return ([all.LinesNagareSlantedLargeRegular0, all.LinesNagareSlantedLargeRegular5, all.LinesNagareSlantedLargeBold0, all.LinesNagareSlantedLargeBold5] as Array<ResourceId>)[i % 10];
        }
    }

    // 等高線の数
    const ISOLINES = 11;

    // 線の色。元の色と、選べる配色ごと。内側から
    const LINE_COLORS = [
        [0xFF8A1F, 0xFF8A1F, 0xFF8A1F, 0xFF8A1F, 0xFF8A1F, 0xFF8A1F, 0xFF8A1F, 0xFF8A1F, 0xFF8A1F, 0xFF8A1F, 0xFF8A1F],
        [0xA8F5E6, 0x8BE8E6, 0x6EDCE7, 0x52CFE7, 0x35C3E8, 0x18B6E8, 0x1DA4E8, 0x2192E9, 0x267FE9, 0x2A6DEA, 0x2F5BEA],
        [0x8DFF9A, 0x78F1A3, 0x62E3AC, 0x4DD4B6, 0x37C6BF, 0x22B8C8, 0x34A2CE, 0x458CD5, 0x5777DB, 0x6861E2, 0x7A4BE8],
        [0xF0F27A, 0xD3EC74, 0xB6E66D, 0x99DF67, 0x7CD960, 0x5FD35A, 0x4FC85D, 0x3FBD61, 0x2FB364, 0x1FA868, 0x0F9D6B],
        [0xFFE04A, 0xFFCC41, 0xFFB739, 0xFFA330, 0xFF8E28, 0xFF7A1F, 0xF96B22, 0xF35C25, 0xEC4D29, 0xE63E2C, 0xE02F2F],
        [0xFFE0E6, 0xFFCDDC, 0xFFB9D1, 0xFFA6C7, 0xFF92BC, 0xFF7FB2, 0xF275BA, 0xE66AC1, 0xD960C9, 0xCD55D0, 0xC04BD8],
        [0xFFFFFF, 0xF3F4F6, 0xE7E9ED, 0xDBDFE4, 0xCFD4DB, 0xC3C9D2, 0xB5BCC6, 0xA7AEB9, 0x99A1AD, 0x8B93A0, 0x7D8694],
        [0xFBFF45, 0xF4FC37, 0xECF929, 0xE5F61C, 0xDDF30E, 0xD6F000, 0xC7E700, 0xB8DE00, 0xA8D600, 0x99CD00, 0x8AC400],
        [0xFFFFFF, 0xE5F6FF, 0xCCEEFF, 0xB2E5FF, 0x99DDFF, 0x7FD4FF, 0x6CC9FF, 0x58BDFF, 0x45B2FF, 0x31A6FF, 0x1E9BFF],
        [0xEAFF4D, 0xC5FA5F, 0x9FF571, 0x7AF082, 0x54EB94, 0x2FE6A6, 0x26DDAC, 0x1CD4B2, 0x13CAB8, 0x09C1BE, 0x00B8C4],
        [0xFFC21F, 0xFFB028, 0xFF9F30, 0xFF8D39, 0xFF7C41, 0xFF6A4A, 0xFF5E51, 0xFF5258, 0xFF4760, 0xFF3B67, 0xFF2F6E],
        [0xFFC65C, 0xFFB563, 0xFFA369, 0xFF9270, 0xFF8076, 0xFF6F7D, 0xDE6891, 0xBD61A5, 0x9D59B8, 0x7C52CC, 0x5B4BE0],
    ] as Array<Array<Number>>;

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;
}
