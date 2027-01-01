// tools/make_faces.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 選べる最後の数字の形。DigitSettings.Shape の番号
    const LAST_SHAPE = 5;

    // 数字の傾きを選べるか
    const HAS_SLANTS = false;

    // 選ぶ前の傾き
    const SLANT = DigitSettings.SLANTED;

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
                return ([Rez.Drawables.PlateStandardSlantedBoldLarge8, Rez.Drawables.LineStandardSlantedBoldLarge0, Rez.Drawables.LineStandardSlantedBoldLarge5, Rez.Drawables.PlateChamferSlantedLightSmall0, Rez.Drawables.PlateChamferSlantedLightSmall2,
                        Rez.Drawables.PlateChamferSlantedLightSmall4, Rez.Drawables.PlateChamferSlantedLightSmall6, Rez.Drawables.PlateChamferSlantedLightSmall8, Rez.Drawables.LineChamferSlantedLightSmall0, Rez.Drawables.LineChamferSlantedLightSmall5] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.PlateChamferSlantedRegularSmall0, Rez.Drawables.PlateChamferSlantedRegularSmall2, Rez.Drawables.PlateChamferSlantedRegularSmall4, Rez.Drawables.PlateChamferSlantedRegularSmall6, Rez.Drawables.PlateChamferSlantedRegularSmall8,
                        Rez.Drawables.LineChamferSlantedRegularSmall0, Rez.Drawables.LineChamferSlantedRegularSmall5, Rez.Drawables.PlateChamferSlantedBoldSmall0, Rez.Drawables.PlateChamferSlantedBoldSmall2, Rez.Drawables.PlateChamferSlantedBoldSmall4] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.PlateChamferSlantedBoldSmall6, Rez.Drawables.PlateChamferSlantedBoldSmall8, Rez.Drawables.LineChamferSlantedBoldSmall0, Rez.Drawables.LineChamferSlantedBoldSmall5, Rez.Drawables.PlateChamferSlantedLightMedium0,
                        Rez.Drawables.PlateChamferSlantedLightMedium2, Rez.Drawables.PlateChamferSlantedLightMedium4, Rez.Drawables.PlateChamferSlantedLightMedium6, Rez.Drawables.PlateChamferSlantedLightMedium8, Rez.Drawables.LineChamferSlantedLightMedium0] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.LineChamferSlantedLightMedium5, Rez.Drawables.PlateChamferSlantedRegularMedium0, Rez.Drawables.PlateChamferSlantedRegularMedium2, Rez.Drawables.PlateChamferSlantedRegularMedium4, Rez.Drawables.PlateChamferSlantedRegularMedium6,
                        Rez.Drawables.PlateChamferSlantedRegularMedium8, Rez.Drawables.LineChamferSlantedRegularMedium0, Rez.Drawables.LineChamferSlantedRegularMedium5, Rez.Drawables.PlateChamferSlantedBoldMedium0, Rez.Drawables.PlateChamferSlantedBoldMedium2] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.PlateChamferSlantedBoldMedium4, Rez.Drawables.PlateChamferSlantedBoldMedium6, Rez.Drawables.PlateChamferSlantedBoldMedium8, Rez.Drawables.LineChamferSlantedBoldMedium0, Rez.Drawables.LineChamferSlantedBoldMedium5,
                        Rez.Drawables.PlateChamferSlantedLightLarge0, Rez.Drawables.PlateChamferSlantedLightLarge2, Rez.Drawables.PlateChamferSlantedLightLarge4, Rez.Drawables.PlateChamferSlantedLightLarge6, Rez.Drawables.PlateChamferSlantedLightLarge8] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.LineChamferSlantedLightLarge0, Rez.Drawables.LineChamferSlantedLightLarge5, Rez.Drawables.PlateChamferSlantedRegularLarge0, Rez.Drawables.PlateChamferSlantedRegularLarge2, Rez.Drawables.PlateChamferSlantedRegularLarge4,
                        Rez.Drawables.PlateChamferSlantedRegularLarge6, Rez.Drawables.PlateChamferSlantedRegularLarge8, Rez.Drawables.LineChamferSlantedRegularLarge0, Rez.Drawables.LineChamferSlantedRegularLarge5, Rez.Drawables.PlateChamferSlantedBoldLarge0] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.PlateChamferSlantedBoldLarge2, Rez.Drawables.PlateChamferSlantedBoldLarge4, Rez.Drawables.PlateChamferSlantedBoldLarge6, Rez.Drawables.PlateChamferSlantedBoldLarge8, Rez.Drawables.LineChamferSlantedBoldLarge0,
                        Rez.Drawables.LineChamferSlantedBoldLarge5, Rez.Drawables.PlatePixelSlantedLightSmall0, Rez.Drawables.PlatePixelSlantedLightSmall2, Rez.Drawables.PlatePixelSlantedLightSmall4, Rez.Drawables.PlatePixelSlantedLightSmall6] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.PlatePixelSlantedLightSmall8, Rez.Drawables.LinePixelSlantedLightSmall0, Rez.Drawables.LinePixelSlantedLightSmall5, Rez.Drawables.PlatePixelSlantedRegularSmall0, Rez.Drawables.PlatePixelSlantedRegularSmall2,
                        Rez.Drawables.PlatePixelSlantedRegularSmall4, Rez.Drawables.PlatePixelSlantedRegularSmall6, Rez.Drawables.PlatePixelSlantedRegularSmall8, Rez.Drawables.LinePixelSlantedRegularSmall0, Rez.Drawables.LinePixelSlantedRegularSmall5] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.PlatePixelSlantedBoldSmall0, Rez.Drawables.PlatePixelSlantedBoldSmall2, Rez.Drawables.PlatePixelSlantedBoldSmall4, Rez.Drawables.PlatePixelSlantedBoldSmall6, Rez.Drawables.PlatePixelSlantedBoldSmall8,
                        Rez.Drawables.LinePixelSlantedBoldSmall0, Rez.Drawables.LinePixelSlantedBoldSmall5, Rez.Drawables.PlatePixelSlantedLightMedium0, Rez.Drawables.PlatePixelSlantedLightMedium2, Rez.Drawables.PlatePixelSlantedLightMedium4] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.PlatePixelSlantedLightMedium6, Rez.Drawables.PlatePixelSlantedLightMedium8, Rez.Drawables.LinePixelSlantedLightMedium0, Rez.Drawables.LinePixelSlantedLightMedium5, Rez.Drawables.PlatePixelSlantedRegularMedium0,
                        Rez.Drawables.PlatePixelSlantedRegularMedium2, Rez.Drawables.PlatePixelSlantedRegularMedium4, Rez.Drawables.PlatePixelSlantedRegularMedium6, Rez.Drawables.PlatePixelSlantedRegularMedium8, Rez.Drawables.LinePixelSlantedRegularMedium0] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.LinePixelSlantedRegularMedium5, Rez.Drawables.PlatePixelSlantedBoldMedium0, Rez.Drawables.PlatePixelSlantedBoldMedium2, Rez.Drawables.PlatePixelSlantedBoldMedium4, Rez.Drawables.PlatePixelSlantedBoldMedium6,
                        Rez.Drawables.PlatePixelSlantedBoldMedium8, Rez.Drawables.LinePixelSlantedBoldMedium0, Rez.Drawables.LinePixelSlantedBoldMedium5, Rez.Drawables.PlatePixelSlantedLightLarge0, Rez.Drawables.PlatePixelSlantedLightLarge2] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.PlatePixelSlantedLightLarge4, Rez.Drawables.PlatePixelSlantedLightLarge6, Rez.Drawables.PlatePixelSlantedLightLarge8, Rez.Drawables.LinePixelSlantedLightLarge0, Rez.Drawables.LinePixelSlantedLightLarge5,
                        Rez.Drawables.PlatePixelSlantedRegularLarge0, Rez.Drawables.PlatePixelSlantedRegularLarge2, Rez.Drawables.PlatePixelSlantedRegularLarge4, Rez.Drawables.PlatePixelSlantedRegularLarge6, Rez.Drawables.PlatePixelSlantedRegularLarge8] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.LinePixelSlantedRegularLarge0, Rez.Drawables.LinePixelSlantedRegularLarge5, Rez.Drawables.PlatePixelSlantedBoldLarge0, Rez.Drawables.PlatePixelSlantedBoldLarge2, Rez.Drawables.PlatePixelSlantedBoldLarge4,
                        Rez.Drawables.PlatePixelSlantedBoldLarge6, Rez.Drawables.PlatePixelSlantedBoldLarge8, Rez.Drawables.LinePixelSlantedBoldLarge0, Rez.Drawables.LinePixelSlantedBoldLarge5, Rez.Drawables.PlateInlineSlantedLightSmall0] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.PlateInlineSlantedLightSmall2, Rez.Drawables.PlateInlineSlantedLightSmall4, Rez.Drawables.PlateInlineSlantedLightSmall6, Rez.Drawables.PlateInlineSlantedLightSmall8, Rez.Drawables.LineInlineSlantedLightSmall0,
                        Rez.Drawables.LineInlineSlantedLightSmall5, Rez.Drawables.PlateInlineSlantedRegularSmall0, Rez.Drawables.PlateInlineSlantedRegularSmall2, Rez.Drawables.PlateInlineSlantedRegularSmall4, Rez.Drawables.PlateInlineSlantedRegularSmall6] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.PlateInlineSlantedRegularSmall8, Rez.Drawables.LineInlineSlantedRegularSmall0, Rez.Drawables.LineInlineSlantedRegularSmall5, Rez.Drawables.PlateInlineSlantedBoldSmall0, Rez.Drawables.PlateInlineSlantedBoldSmall2,
                        Rez.Drawables.PlateInlineSlantedBoldSmall4, Rez.Drawables.PlateInlineSlantedBoldSmall6, Rez.Drawables.PlateInlineSlantedBoldSmall8, Rez.Drawables.LineInlineSlantedBoldSmall0, Rez.Drawables.LineInlineSlantedBoldSmall5] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.PlateInlineSlantedLightMedium0, Rez.Drawables.PlateInlineSlantedLightMedium2, Rez.Drawables.PlateInlineSlantedLightMedium4, Rez.Drawables.PlateInlineSlantedLightMedium6, Rez.Drawables.PlateInlineSlantedLightMedium8,
                        Rez.Drawables.LineInlineSlantedLightMedium0, Rez.Drawables.LineInlineSlantedLightMedium5, Rez.Drawables.PlateInlineSlantedRegularMedium0, Rez.Drawables.PlateInlineSlantedRegularMedium2, Rez.Drawables.PlateInlineSlantedRegularMedium4] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.PlateInlineSlantedRegularMedium6, Rez.Drawables.PlateInlineSlantedRegularMedium8, Rez.Drawables.LineInlineSlantedRegularMedium0, Rez.Drawables.LineInlineSlantedRegularMedium5, Rez.Drawables.PlateInlineSlantedBoldMedium0,
                        Rez.Drawables.PlateInlineSlantedBoldMedium2, Rez.Drawables.PlateInlineSlantedBoldMedium4, Rez.Drawables.PlateInlineSlantedBoldMedium6, Rez.Drawables.PlateInlineSlantedBoldMedium8, Rez.Drawables.LineInlineSlantedBoldMedium0] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.LineInlineSlantedBoldMedium5, Rez.Drawables.PlateInlineSlantedLightLarge0, Rez.Drawables.PlateInlineSlantedLightLarge2, Rez.Drawables.PlateInlineSlantedLightLarge4, Rez.Drawables.PlateInlineSlantedLightLarge6,
                        Rez.Drawables.PlateInlineSlantedLightLarge8, Rez.Drawables.LineInlineSlantedLightLarge0, Rez.Drawables.LineInlineSlantedLightLarge5, Rez.Drawables.PlateInlineSlantedRegularLarge0, Rez.Drawables.PlateInlineSlantedRegularLarge2] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.PlateInlineSlantedRegularLarge4, Rez.Drawables.PlateInlineSlantedRegularLarge6, Rez.Drawables.PlateInlineSlantedRegularLarge8, Rez.Drawables.LineInlineSlantedRegularLarge0, Rez.Drawables.LineInlineSlantedRegularLarge5,
                        Rez.Drawables.PlateInlineSlantedBoldLarge0, Rez.Drawables.PlateInlineSlantedBoldLarge2, Rez.Drawables.PlateInlineSlantedBoldLarge4, Rez.Drawables.PlateInlineSlantedBoldLarge6, Rez.Drawables.PlateInlineSlantedBoldLarge8] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.LineInlineSlantedBoldLarge0, Rez.Drawables.LineInlineSlantedBoldLarge5, Rez.Drawables.PlateShadowSlantedLightSmall0, Rez.Drawables.PlateShadowSlantedLightSmall2, Rez.Drawables.PlateShadowSlantedLightSmall4,
                        Rez.Drawables.PlateShadowSlantedLightSmall6, Rez.Drawables.PlateShadowSlantedLightSmall8, Rez.Drawables.LineShadowSlantedLightSmall0, Rez.Drawables.LineShadowSlantedLightSmall5, Rez.Drawables.PlateShadowSlantedRegularSmall0] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.PlateShadowSlantedRegularSmall2, Rez.Drawables.PlateShadowSlantedRegularSmall4, Rez.Drawables.PlateShadowSlantedRegularSmall6, Rez.Drawables.PlateShadowSlantedRegularSmall8, Rez.Drawables.LineShadowSlantedRegularSmall0,
                        Rez.Drawables.LineShadowSlantedRegularSmall5, Rez.Drawables.PlateShadowSlantedBoldSmall0, Rez.Drawables.PlateShadowSlantedBoldSmall2, Rez.Drawables.PlateShadowSlantedBoldSmall4, Rez.Drawables.PlateShadowSlantedBoldSmall6] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.PlateShadowSlantedBoldSmall8, Rez.Drawables.LineShadowSlantedBoldSmall0, Rez.Drawables.LineShadowSlantedBoldSmall5, Rez.Drawables.PlateShadowSlantedLightMedium0, Rez.Drawables.PlateShadowSlantedLightMedium2,
                        Rez.Drawables.PlateShadowSlantedLightMedium4, Rez.Drawables.PlateShadowSlantedLightMedium6, Rez.Drawables.PlateShadowSlantedLightMedium8, Rez.Drawables.LineShadowSlantedLightMedium0, Rez.Drawables.LineShadowSlantedLightMedium5] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.PlateShadowSlantedRegularMedium0, Rez.Drawables.PlateShadowSlantedRegularMedium2, Rez.Drawables.PlateShadowSlantedRegularMedium4, Rez.Drawables.PlateShadowSlantedRegularMedium6, Rez.Drawables.PlateShadowSlantedRegularMedium8,
                        Rez.Drawables.LineShadowSlantedRegularMedium0, Rez.Drawables.LineShadowSlantedRegularMedium5, Rez.Drawables.PlateShadowSlantedBoldMedium0, Rez.Drawables.PlateShadowSlantedBoldMedium2, Rez.Drawables.PlateShadowSlantedBoldMedium4] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.PlateShadowSlantedBoldMedium6, Rez.Drawables.PlateShadowSlantedBoldMedium8, Rez.Drawables.LineShadowSlantedBoldMedium0, Rez.Drawables.LineShadowSlantedBoldMedium5, Rez.Drawables.PlateShadowSlantedLightLarge0,
                        Rez.Drawables.PlateShadowSlantedLightLarge2, Rez.Drawables.PlateShadowSlantedLightLarge4, Rez.Drawables.PlateShadowSlantedLightLarge6, Rez.Drawables.PlateShadowSlantedLightLarge8, Rez.Drawables.LineShadowSlantedLightLarge0] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.LineShadowSlantedLightLarge5, Rez.Drawables.PlateShadowSlantedRegularLarge0, Rez.Drawables.PlateShadowSlantedRegularLarge2, Rez.Drawables.PlateShadowSlantedRegularLarge4, Rez.Drawables.PlateShadowSlantedRegularLarge6,
                        Rez.Drawables.PlateShadowSlantedRegularLarge8, Rez.Drawables.LineShadowSlantedRegularLarge0, Rez.Drawables.LineShadowSlantedRegularLarge5, Rez.Drawables.PlateShadowSlantedBoldLarge0, Rez.Drawables.PlateShadowSlantedBoldLarge2] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.PlateShadowSlantedBoldLarge4, Rez.Drawables.PlateShadowSlantedBoldLarge6, Rez.Drawables.PlateShadowSlantedBoldLarge8, Rez.Drawables.LineShadowSlantedBoldLarge0, Rez.Drawables.LineShadowSlantedBoldLarge5,
                        Rez.Drawables.PlateHalftoneSlantedLightSmall0, Rez.Drawables.PlateHalftoneSlantedLightSmall2, Rez.Drawables.PlateHalftoneSlantedLightSmall4, Rez.Drawables.PlateHalftoneSlantedLightSmall6, Rez.Drawables.PlateHalftoneSlantedLightSmall8] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.LineHalftoneSlantedLightSmall0, Rez.Drawables.LineHalftoneSlantedLightSmall5, Rez.Drawables.PlateHalftoneSlantedRegularSmall0, Rez.Drawables.PlateHalftoneSlantedRegularSmall2, Rez.Drawables.PlateHalftoneSlantedRegularSmall4,
                        Rez.Drawables.PlateHalftoneSlantedRegularSmall6, Rez.Drawables.PlateHalftoneSlantedRegularSmall8, Rez.Drawables.LineHalftoneSlantedRegularSmall0, Rez.Drawables.LineHalftoneSlantedRegularSmall5, Rez.Drawables.PlateHalftoneSlantedBoldSmall0] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.PlateHalftoneSlantedBoldSmall2, Rez.Drawables.PlateHalftoneSlantedBoldSmall4, Rez.Drawables.PlateHalftoneSlantedBoldSmall6, Rez.Drawables.PlateHalftoneSlantedBoldSmall8, Rez.Drawables.LineHalftoneSlantedBoldSmall0,
                        Rez.Drawables.LineHalftoneSlantedBoldSmall5, Rez.Drawables.PlateHalftoneSlantedLightMedium0, Rez.Drawables.PlateHalftoneSlantedLightMedium2, Rez.Drawables.PlateHalftoneSlantedLightMedium4, Rez.Drawables.PlateHalftoneSlantedLightMedium6] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.PlateHalftoneSlantedLightMedium8, Rez.Drawables.LineHalftoneSlantedLightMedium0, Rez.Drawables.LineHalftoneSlantedLightMedium5, Rez.Drawables.PlateHalftoneSlantedRegularMedium0, Rez.Drawables.PlateHalftoneSlantedRegularMedium2,
                        Rez.Drawables.PlateHalftoneSlantedRegularMedium4, Rez.Drawables.PlateHalftoneSlantedRegularMedium6, Rez.Drawables.PlateHalftoneSlantedRegularMedium8, Rez.Drawables.LineHalftoneSlantedRegularMedium0, Rez.Drawables.LineHalftoneSlantedRegularMedium5] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.PlateHalftoneSlantedBoldMedium0, Rez.Drawables.PlateHalftoneSlantedBoldMedium2, Rez.Drawables.PlateHalftoneSlantedBoldMedium4, Rez.Drawables.PlateHalftoneSlantedBoldMedium6, Rez.Drawables.PlateHalftoneSlantedBoldMedium8,
                        Rez.Drawables.LineHalftoneSlantedBoldMedium0, Rez.Drawables.LineHalftoneSlantedBoldMedium5, Rez.Drawables.PlateHalftoneSlantedLightLarge0, Rez.Drawables.PlateHalftoneSlantedLightLarge2, Rez.Drawables.PlateHalftoneSlantedLightLarge4] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.PlateHalftoneSlantedLightLarge6, Rez.Drawables.PlateHalftoneSlantedLightLarge8, Rez.Drawables.LineHalftoneSlantedLightLarge0, Rez.Drawables.LineHalftoneSlantedLightLarge5, Rez.Drawables.PlateHalftoneSlantedRegularLarge0,
                        Rez.Drawables.PlateHalftoneSlantedRegularLarge2, Rez.Drawables.PlateHalftoneSlantedRegularLarge4, Rez.Drawables.PlateHalftoneSlantedRegularLarge6, Rez.Drawables.PlateHalftoneSlantedRegularLarge8, Rez.Drawables.LineHalftoneSlantedRegularLarge0] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.LineHalftoneSlantedRegularLarge5, Rez.Drawables.PlateHalftoneSlantedBoldLarge0, Rez.Drawables.PlateHalftoneSlantedBoldLarge2, Rez.Drawables.PlateHalftoneSlantedBoldLarge4, Rez.Drawables.PlateHalftoneSlantedBoldLarge6,
                        Rez.Drawables.PlateHalftoneSlantedBoldLarge8, Rez.Drawables.LineHalftoneSlantedBoldLarge0, Rez.Drawables.LineHalftoneSlantedBoldLarge5] as Array<ResourceId>)[i % 10];
        }
    }

    // 1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function cells(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [78, 108, 120, 106, 192, 90, 120, 192, 192, 176] as Array<Number>;
            case 1: return [92, 127, 106, 90, 192, 72, 106, 192, 192, 174] as Array<Number>;
            default: return [102, 141, 96, 78, 192, 57, 96, 192, 192, 171] as Array<Number>;
        }
    }

    // 4つの数字を覆う長方形の、左上と大きさ。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function block(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [120, 90, 150, 210] as Array<Number>;
            case 1: return [106, 72, 178, 247] as Array<Number>;
            default: return [96, 57, 198, 276] as Array<Number>;
        }
    }

    // 画面に写す長方形。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function blits(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[125, 112, 70, 183], [195, 96, 70, 183]] as Array<Array<Number>>;
            case 1: return [[112, 97, 83, 215], [195, 79, 83, 215]] as Array<Array<Number>>;
            default: return [[102, 85, 93, 241], [195, 64, 93, 241]] as Array<Array<Number>>;
        }
    }

    // 分の範囲。block の左上からの座標で、xとyを並べる。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function minuteArea(i as Number) as Array<Number> {
        switch (i) {
            case 0: return [-150, 153, 300, 57, 300, 330, -150, 330] as Array<Number>;
            case 1: return [-136, 171, 314, 75, 314, 348, -136, 348] as Array<Number>;
            default: return [-126, 186, 324, 90, 324, 363, -126, 363] as Array<Number>;
        }
    }

    // どの板も覆わない、黒くする範囲。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    function outside(i as Number) as Array<Array<Number>> {
        switch (i) {
            case 0: return [[-150, 67, 300, -28, 300, -150, -150, -150], [-150, 238, 300, 143, 300, 390, -150, 390]] as Array<Array<Number>>;
            case 1: return [[-136, 69, 314, -26, 314, -132, -136, -132], [-136, 273, 314, 177, 314, 408, -136, 408]] as Array<Array<Number>>;
            default: return [[-126, 72, 324, -24, 324, -117, -126, -117], [-126, 299, 324, 204, 324, 423, -126, 423]] as Array<Array<Number>>;
        }
    }

    // 画面の中央から、日付と電池の中心まで。並べ方(傾きの順、続けてナガレ) * 3 + 大きさ
    const DATA_DISTANCES = [112, 127, 139] as Array<Number>;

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
        [120, 90, 10],
        [106, 72, 12],
        [96, 57, 13],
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

    // 1つの大きさの輪郭線の数
    const ECHO_SET = 202;

    // 上、下、左、右の最初の番号
    const ECHO_START = [0, 24, 84, 102] as Array<Number>;

    // 輪郭線。大きさごとに、上(時)、下(分)、左(時の十*6+分の十)、右(時の一*10+分の一)
    function echo(i as Number) as ResourceId {
        switch (i / 10) {
            case 0:
                return ([Rez.Drawables.Top0Small, Rez.Drawables.Top1Small, Rez.Drawables.Top2Small, Rez.Drawables.Top3Small, Rez.Drawables.Top4Small,
                        Rez.Drawables.Top5Small, Rez.Drawables.Top6Small, Rez.Drawables.Top7Small, Rez.Drawables.Top8Small, Rez.Drawables.Top9Small] as Array<ResourceId>)[i % 10];
            case 1:
                return ([Rez.Drawables.Top10Small, Rez.Drawables.Top11Small, Rez.Drawables.Top12Small, Rez.Drawables.Top13Small, Rez.Drawables.Top14Small,
                        Rez.Drawables.Top15Small, Rez.Drawables.Top16Small, Rez.Drawables.Top17Small, Rez.Drawables.Top18Small, Rez.Drawables.Top19Small] as Array<ResourceId>)[i % 10];
            case 2:
                return ([Rez.Drawables.Top20Small, Rez.Drawables.Top21Small, Rez.Drawables.Top22Small, Rez.Drawables.Top23Small, Rez.Drawables.Bottom0Small,
                        Rez.Drawables.Bottom1Small, Rez.Drawables.Bottom2Small, Rez.Drawables.Bottom3Small, Rez.Drawables.Bottom4Small, Rez.Drawables.Bottom5Small] as Array<ResourceId>)[i % 10];
            case 3:
                return ([Rez.Drawables.Bottom6Small, Rez.Drawables.Bottom7Small, Rez.Drawables.Bottom8Small, Rez.Drawables.Bottom9Small, Rez.Drawables.Bottom10Small,
                        Rez.Drawables.Bottom11Small, Rez.Drawables.Bottom12Small, Rez.Drawables.Bottom13Small, Rez.Drawables.Bottom14Small, Rez.Drawables.Bottom15Small] as Array<ResourceId>)[i % 10];
            case 4:
                return ([Rez.Drawables.Bottom16Small, Rez.Drawables.Bottom17Small, Rez.Drawables.Bottom18Small, Rez.Drawables.Bottom19Small, Rez.Drawables.Bottom20Small,
                        Rez.Drawables.Bottom21Small, Rez.Drawables.Bottom22Small, Rez.Drawables.Bottom23Small, Rez.Drawables.Bottom24Small, Rez.Drawables.Bottom25Small] as Array<ResourceId>)[i % 10];
            case 5:
                return ([Rez.Drawables.Bottom26Small, Rez.Drawables.Bottom27Small, Rez.Drawables.Bottom28Small, Rez.Drawables.Bottom29Small, Rez.Drawables.Bottom30Small,
                        Rez.Drawables.Bottom31Small, Rez.Drawables.Bottom32Small, Rez.Drawables.Bottom33Small, Rez.Drawables.Bottom34Small, Rez.Drawables.Bottom35Small] as Array<ResourceId>)[i % 10];
            case 6:
                return ([Rez.Drawables.Bottom36Small, Rez.Drawables.Bottom37Small, Rez.Drawables.Bottom38Small, Rez.Drawables.Bottom39Small, Rez.Drawables.Bottom40Small,
                        Rez.Drawables.Bottom41Small, Rez.Drawables.Bottom42Small, Rez.Drawables.Bottom43Small, Rez.Drawables.Bottom44Small, Rez.Drawables.Bottom45Small] as Array<ResourceId>)[i % 10];
            case 7:
                return ([Rez.Drawables.Bottom46Small, Rez.Drawables.Bottom47Small, Rez.Drawables.Bottom48Small, Rez.Drawables.Bottom49Small, Rez.Drawables.Bottom50Small,
                        Rez.Drawables.Bottom51Small, Rez.Drawables.Bottom52Small, Rez.Drawables.Bottom53Small, Rez.Drawables.Bottom54Small, Rez.Drawables.Bottom55Small] as Array<ResourceId>)[i % 10];
            case 8:
                return ([Rez.Drawables.Bottom56Small, Rez.Drawables.Bottom57Small, Rez.Drawables.Bottom58Small, Rez.Drawables.Bottom59Small, Rez.Drawables.Left00Small,
                        Rez.Drawables.Left01Small, Rez.Drawables.Left02Small, Rez.Drawables.Left03Small, Rez.Drawables.Left04Small, Rez.Drawables.Left05Small] as Array<ResourceId>)[i % 10];
            case 9:
                return ([Rez.Drawables.Left10Small, Rez.Drawables.Left11Small, Rez.Drawables.Left12Small, Rez.Drawables.Left13Small, Rez.Drawables.Left14Small,
                        Rez.Drawables.Left15Small, Rez.Drawables.Left20Small, Rez.Drawables.Left21Small, Rez.Drawables.Left22Small, Rez.Drawables.Left23Small] as Array<ResourceId>)[i % 10];
            case 10:
                return ([Rez.Drawables.Left24Small, Rez.Drawables.Left25Small, Rez.Drawables.Right00Small, Rez.Drawables.Right01Small, Rez.Drawables.Right02Small,
                        Rez.Drawables.Right03Small, Rez.Drawables.Right04Small, Rez.Drawables.Right05Small, Rez.Drawables.Right06Small, Rez.Drawables.Right07Small] as Array<ResourceId>)[i % 10];
            case 11:
                return ([Rez.Drawables.Right08Small, Rez.Drawables.Right09Small, Rez.Drawables.Right10Small, Rez.Drawables.Right11Small, Rez.Drawables.Right12Small,
                        Rez.Drawables.Right13Small, Rez.Drawables.Right14Small, Rez.Drawables.Right15Small, Rez.Drawables.Right16Small, Rez.Drawables.Right17Small] as Array<ResourceId>)[i % 10];
            case 12:
                return ([Rez.Drawables.Right18Small, Rez.Drawables.Right19Small, Rez.Drawables.Right20Small, Rez.Drawables.Right21Small, Rez.Drawables.Right22Small,
                        Rez.Drawables.Right23Small, Rez.Drawables.Right24Small, Rez.Drawables.Right25Small, Rez.Drawables.Right26Small, Rez.Drawables.Right27Small] as Array<ResourceId>)[i % 10];
            case 13:
                return ([Rez.Drawables.Right28Small, Rez.Drawables.Right29Small, Rez.Drawables.Right30Small, Rez.Drawables.Right31Small, Rez.Drawables.Right32Small,
                        Rez.Drawables.Right33Small, Rez.Drawables.Right34Small, Rez.Drawables.Right35Small, Rez.Drawables.Right36Small, Rez.Drawables.Right37Small] as Array<ResourceId>)[i % 10];
            case 14:
                return ([Rez.Drawables.Right38Small, Rez.Drawables.Right39Small, Rez.Drawables.Right40Small, Rez.Drawables.Right41Small, Rez.Drawables.Right42Small,
                        Rez.Drawables.Right43Small, Rez.Drawables.Right44Small, Rez.Drawables.Right45Small, Rez.Drawables.Right46Small, Rez.Drawables.Right47Small] as Array<ResourceId>)[i % 10];
            case 15:
                return ([Rez.Drawables.Right48Small, Rez.Drawables.Right49Small, Rez.Drawables.Right50Small, Rez.Drawables.Right51Small, Rez.Drawables.Right52Small,
                        Rez.Drawables.Right53Small, Rez.Drawables.Right54Small, Rez.Drawables.Right55Small, Rez.Drawables.Right56Small, Rez.Drawables.Right57Small] as Array<ResourceId>)[i % 10];
            case 16:
                return ([Rez.Drawables.Right58Small, Rez.Drawables.Right59Small, Rez.Drawables.Right60Small, Rez.Drawables.Right61Small, Rez.Drawables.Right62Small,
                        Rez.Drawables.Right63Small, Rez.Drawables.Right64Small, Rez.Drawables.Right65Small, Rez.Drawables.Right66Small, Rez.Drawables.Right67Small] as Array<ResourceId>)[i % 10];
            case 17:
                return ([Rez.Drawables.Right68Small, Rez.Drawables.Right69Small, Rez.Drawables.Right70Small, Rez.Drawables.Right71Small, Rez.Drawables.Right72Small,
                        Rez.Drawables.Right73Small, Rez.Drawables.Right74Small, Rez.Drawables.Right75Small, Rez.Drawables.Right76Small, Rez.Drawables.Right77Small] as Array<ResourceId>)[i % 10];
            case 18:
                return ([Rez.Drawables.Right78Small, Rez.Drawables.Right79Small, Rez.Drawables.Right80Small, Rez.Drawables.Right81Small, Rez.Drawables.Right82Small,
                        Rez.Drawables.Right83Small, Rez.Drawables.Right84Small, Rez.Drawables.Right85Small, Rez.Drawables.Right86Small, Rez.Drawables.Right87Small] as Array<ResourceId>)[i % 10];
            case 19:
                return ([Rez.Drawables.Right88Small, Rez.Drawables.Right89Small, Rez.Drawables.Right90Small, Rez.Drawables.Right91Small, Rez.Drawables.Right92Small,
                        Rez.Drawables.Right93Small, Rez.Drawables.Right94Small, Rez.Drawables.Right95Small, Rez.Drawables.Right96Small, Rez.Drawables.Right97Small] as Array<ResourceId>)[i % 10];
            case 20:
                return ([Rez.Drawables.Right98Small, Rez.Drawables.Right99Small, Rez.Drawables.Top0Medium, Rez.Drawables.Top1Medium, Rez.Drawables.Top2Medium,
                        Rez.Drawables.Top3Medium, Rez.Drawables.Top4Medium, Rez.Drawables.Top5Medium, Rez.Drawables.Top6Medium, Rez.Drawables.Top7Medium] as Array<ResourceId>)[i % 10];
            case 21:
                return ([Rez.Drawables.Top8Medium, Rez.Drawables.Top9Medium, Rez.Drawables.Top10Medium, Rez.Drawables.Top11Medium, Rez.Drawables.Top12Medium,
                        Rez.Drawables.Top13Medium, Rez.Drawables.Top14Medium, Rez.Drawables.Top15Medium, Rez.Drawables.Top16Medium, Rez.Drawables.Top17Medium] as Array<ResourceId>)[i % 10];
            case 22:
                return ([Rez.Drawables.Top18Medium, Rez.Drawables.Top19Medium, Rez.Drawables.Top20Medium, Rez.Drawables.Top21Medium, Rez.Drawables.Top22Medium,
                        Rez.Drawables.Top23Medium, Rez.Drawables.Bottom0Medium, Rez.Drawables.Bottom1Medium, Rez.Drawables.Bottom2Medium, Rez.Drawables.Bottom3Medium] as Array<ResourceId>)[i % 10];
            case 23:
                return ([Rez.Drawables.Bottom4Medium, Rez.Drawables.Bottom5Medium, Rez.Drawables.Bottom6Medium, Rez.Drawables.Bottom7Medium, Rez.Drawables.Bottom8Medium,
                        Rez.Drawables.Bottom9Medium, Rez.Drawables.Bottom10Medium, Rez.Drawables.Bottom11Medium, Rez.Drawables.Bottom12Medium, Rez.Drawables.Bottom13Medium] as Array<ResourceId>)[i % 10];
            case 24:
                return ([Rez.Drawables.Bottom14Medium, Rez.Drawables.Bottom15Medium, Rez.Drawables.Bottom16Medium, Rez.Drawables.Bottom17Medium, Rez.Drawables.Bottom18Medium,
                        Rez.Drawables.Bottom19Medium, Rez.Drawables.Bottom20Medium, Rez.Drawables.Bottom21Medium, Rez.Drawables.Bottom22Medium, Rez.Drawables.Bottom23Medium] as Array<ResourceId>)[i % 10];
            case 25:
                return ([Rez.Drawables.Bottom24Medium, Rez.Drawables.Bottom25Medium, Rez.Drawables.Bottom26Medium, Rez.Drawables.Bottom27Medium, Rez.Drawables.Bottom28Medium,
                        Rez.Drawables.Bottom29Medium, Rez.Drawables.Bottom30Medium, Rez.Drawables.Bottom31Medium, Rez.Drawables.Bottom32Medium, Rez.Drawables.Bottom33Medium] as Array<ResourceId>)[i % 10];
            case 26:
                return ([Rez.Drawables.Bottom34Medium, Rez.Drawables.Bottom35Medium, Rez.Drawables.Bottom36Medium, Rez.Drawables.Bottom37Medium, Rez.Drawables.Bottom38Medium,
                        Rez.Drawables.Bottom39Medium, Rez.Drawables.Bottom40Medium, Rez.Drawables.Bottom41Medium, Rez.Drawables.Bottom42Medium, Rez.Drawables.Bottom43Medium] as Array<ResourceId>)[i % 10];
            case 27:
                return ([Rez.Drawables.Bottom44Medium, Rez.Drawables.Bottom45Medium, Rez.Drawables.Bottom46Medium, Rez.Drawables.Bottom47Medium, Rez.Drawables.Bottom48Medium,
                        Rez.Drawables.Bottom49Medium, Rez.Drawables.Bottom50Medium, Rez.Drawables.Bottom51Medium, Rez.Drawables.Bottom52Medium, Rez.Drawables.Bottom53Medium] as Array<ResourceId>)[i % 10];
            case 28:
                return ([Rez.Drawables.Bottom54Medium, Rez.Drawables.Bottom55Medium, Rez.Drawables.Bottom56Medium, Rez.Drawables.Bottom57Medium, Rez.Drawables.Bottom58Medium,
                        Rez.Drawables.Bottom59Medium, Rez.Drawables.Left00Medium, Rez.Drawables.Left01Medium, Rez.Drawables.Left02Medium, Rez.Drawables.Left03Medium] as Array<ResourceId>)[i % 10];
            case 29:
                return ([Rez.Drawables.Left04Medium, Rez.Drawables.Left05Medium, Rez.Drawables.Left10Medium, Rez.Drawables.Left11Medium, Rez.Drawables.Left12Medium,
                        Rez.Drawables.Left13Medium, Rez.Drawables.Left14Medium, Rez.Drawables.Left15Medium, Rez.Drawables.Left20Medium, Rez.Drawables.Left21Medium] as Array<ResourceId>)[i % 10];
            case 30:
                return ([Rez.Drawables.Left22Medium, Rez.Drawables.Left23Medium, Rez.Drawables.Left24Medium, Rez.Drawables.Left25Medium, Rez.Drawables.Right00Medium,
                        Rez.Drawables.Right01Medium, Rez.Drawables.Right02Medium, Rez.Drawables.Right03Medium, Rez.Drawables.Right04Medium, Rez.Drawables.Right05Medium] as Array<ResourceId>)[i % 10];
            case 31:
                return ([Rez.Drawables.Right06Medium, Rez.Drawables.Right07Medium, Rez.Drawables.Right08Medium, Rez.Drawables.Right09Medium, Rez.Drawables.Right10Medium,
                        Rez.Drawables.Right11Medium, Rez.Drawables.Right12Medium, Rez.Drawables.Right13Medium, Rez.Drawables.Right14Medium, Rez.Drawables.Right15Medium] as Array<ResourceId>)[i % 10];
            case 32:
                return ([Rez.Drawables.Right16Medium, Rez.Drawables.Right17Medium, Rez.Drawables.Right18Medium, Rez.Drawables.Right19Medium, Rez.Drawables.Right20Medium,
                        Rez.Drawables.Right21Medium, Rez.Drawables.Right22Medium, Rez.Drawables.Right23Medium, Rez.Drawables.Right24Medium, Rez.Drawables.Right25Medium] as Array<ResourceId>)[i % 10];
            case 33:
                return ([Rez.Drawables.Right26Medium, Rez.Drawables.Right27Medium, Rez.Drawables.Right28Medium, Rez.Drawables.Right29Medium, Rez.Drawables.Right30Medium,
                        Rez.Drawables.Right31Medium, Rez.Drawables.Right32Medium, Rez.Drawables.Right33Medium, Rez.Drawables.Right34Medium, Rez.Drawables.Right35Medium] as Array<ResourceId>)[i % 10];
            case 34:
                return ([Rez.Drawables.Right36Medium, Rez.Drawables.Right37Medium, Rez.Drawables.Right38Medium, Rez.Drawables.Right39Medium, Rez.Drawables.Right40Medium,
                        Rez.Drawables.Right41Medium, Rez.Drawables.Right42Medium, Rez.Drawables.Right43Medium, Rez.Drawables.Right44Medium, Rez.Drawables.Right45Medium] as Array<ResourceId>)[i % 10];
            case 35:
                return ([Rez.Drawables.Right46Medium, Rez.Drawables.Right47Medium, Rez.Drawables.Right48Medium, Rez.Drawables.Right49Medium, Rez.Drawables.Right50Medium,
                        Rez.Drawables.Right51Medium, Rez.Drawables.Right52Medium, Rez.Drawables.Right53Medium, Rez.Drawables.Right54Medium, Rez.Drawables.Right55Medium] as Array<ResourceId>)[i % 10];
            case 36:
                return ([Rez.Drawables.Right56Medium, Rez.Drawables.Right57Medium, Rez.Drawables.Right58Medium, Rez.Drawables.Right59Medium, Rez.Drawables.Right60Medium,
                        Rez.Drawables.Right61Medium, Rez.Drawables.Right62Medium, Rez.Drawables.Right63Medium, Rez.Drawables.Right64Medium, Rez.Drawables.Right65Medium] as Array<ResourceId>)[i % 10];
            case 37:
                return ([Rez.Drawables.Right66Medium, Rez.Drawables.Right67Medium, Rez.Drawables.Right68Medium, Rez.Drawables.Right69Medium, Rez.Drawables.Right70Medium,
                        Rez.Drawables.Right71Medium, Rez.Drawables.Right72Medium, Rez.Drawables.Right73Medium, Rez.Drawables.Right74Medium, Rez.Drawables.Right75Medium] as Array<ResourceId>)[i % 10];
            case 38:
                return ([Rez.Drawables.Right76Medium, Rez.Drawables.Right77Medium, Rez.Drawables.Right78Medium, Rez.Drawables.Right79Medium, Rez.Drawables.Right80Medium,
                        Rez.Drawables.Right81Medium, Rez.Drawables.Right82Medium, Rez.Drawables.Right83Medium, Rez.Drawables.Right84Medium, Rez.Drawables.Right85Medium] as Array<ResourceId>)[i % 10];
            case 39:
                return ([Rez.Drawables.Right86Medium, Rez.Drawables.Right87Medium, Rez.Drawables.Right88Medium, Rez.Drawables.Right89Medium, Rez.Drawables.Right90Medium,
                        Rez.Drawables.Right91Medium, Rez.Drawables.Right92Medium, Rez.Drawables.Right93Medium, Rez.Drawables.Right94Medium, Rez.Drawables.Right95Medium] as Array<ResourceId>)[i % 10];
            case 40:
                return ([Rez.Drawables.Right96Medium, Rez.Drawables.Right97Medium, Rez.Drawables.Right98Medium, Rez.Drawables.Right99Medium, Rez.Drawables.Top0Large,
                        Rez.Drawables.Top1Large, Rez.Drawables.Top2Large, Rez.Drawables.Top3Large, Rez.Drawables.Top4Large, Rez.Drawables.Top5Large] as Array<ResourceId>)[i % 10];
            case 41:
                return ([Rez.Drawables.Top6Large, Rez.Drawables.Top7Large, Rez.Drawables.Top8Large, Rez.Drawables.Top9Large, Rez.Drawables.Top10Large,
                        Rez.Drawables.Top11Large, Rez.Drawables.Top12Large, Rez.Drawables.Top13Large, Rez.Drawables.Top14Large, Rez.Drawables.Top15Large] as Array<ResourceId>)[i % 10];
            case 42:
                return ([Rez.Drawables.Top16Large, Rez.Drawables.Top17Large, Rez.Drawables.Top18Large, Rez.Drawables.Top19Large, Rez.Drawables.Top20Large,
                        Rez.Drawables.Top21Large, Rez.Drawables.Top22Large, Rez.Drawables.Top23Large, Rez.Drawables.Bottom0Large, Rez.Drawables.Bottom1Large] as Array<ResourceId>)[i % 10];
            case 43:
                return ([Rez.Drawables.Bottom2Large, Rez.Drawables.Bottom3Large, Rez.Drawables.Bottom4Large, Rez.Drawables.Bottom5Large, Rez.Drawables.Bottom6Large,
                        Rez.Drawables.Bottom7Large, Rez.Drawables.Bottom8Large, Rez.Drawables.Bottom9Large, Rez.Drawables.Bottom10Large, Rez.Drawables.Bottom11Large] as Array<ResourceId>)[i % 10];
            case 44:
                return ([Rez.Drawables.Bottom12Large, Rez.Drawables.Bottom13Large, Rez.Drawables.Bottom14Large, Rez.Drawables.Bottom15Large, Rez.Drawables.Bottom16Large,
                        Rez.Drawables.Bottom17Large, Rez.Drawables.Bottom18Large, Rez.Drawables.Bottom19Large, Rez.Drawables.Bottom20Large, Rez.Drawables.Bottom21Large] as Array<ResourceId>)[i % 10];
            case 45:
                return ([Rez.Drawables.Bottom22Large, Rez.Drawables.Bottom23Large, Rez.Drawables.Bottom24Large, Rez.Drawables.Bottom25Large, Rez.Drawables.Bottom26Large,
                        Rez.Drawables.Bottom27Large, Rez.Drawables.Bottom28Large, Rez.Drawables.Bottom29Large, Rez.Drawables.Bottom30Large, Rez.Drawables.Bottom31Large] as Array<ResourceId>)[i % 10];
            case 46:
                return ([Rez.Drawables.Bottom32Large, Rez.Drawables.Bottom33Large, Rez.Drawables.Bottom34Large, Rez.Drawables.Bottom35Large, Rez.Drawables.Bottom36Large,
                        Rez.Drawables.Bottom37Large, Rez.Drawables.Bottom38Large, Rez.Drawables.Bottom39Large, Rez.Drawables.Bottom40Large, Rez.Drawables.Bottom41Large] as Array<ResourceId>)[i % 10];
            case 47:
                return ([Rez.Drawables.Bottom42Large, Rez.Drawables.Bottom43Large, Rez.Drawables.Bottom44Large, Rez.Drawables.Bottom45Large, Rez.Drawables.Bottom46Large,
                        Rez.Drawables.Bottom47Large, Rez.Drawables.Bottom48Large, Rez.Drawables.Bottom49Large, Rez.Drawables.Bottom50Large, Rez.Drawables.Bottom51Large] as Array<ResourceId>)[i % 10];
            case 48:
                return ([Rez.Drawables.Bottom52Large, Rez.Drawables.Bottom53Large, Rez.Drawables.Bottom54Large, Rez.Drawables.Bottom55Large, Rez.Drawables.Bottom56Large,
                        Rez.Drawables.Bottom57Large, Rez.Drawables.Bottom58Large, Rez.Drawables.Bottom59Large, Rez.Drawables.Left00Large, Rez.Drawables.Left01Large] as Array<ResourceId>)[i % 10];
            case 49:
                return ([Rez.Drawables.Left02Large, Rez.Drawables.Left03Large, Rez.Drawables.Left04Large, Rez.Drawables.Left05Large, Rez.Drawables.Left10Large,
                        Rez.Drawables.Left11Large, Rez.Drawables.Left12Large, Rez.Drawables.Left13Large, Rez.Drawables.Left14Large, Rez.Drawables.Left15Large] as Array<ResourceId>)[i % 10];
            case 50:
                return ([Rez.Drawables.Left20Large, Rez.Drawables.Left21Large, Rez.Drawables.Left22Large, Rez.Drawables.Left23Large, Rez.Drawables.Left24Large,
                        Rez.Drawables.Left25Large, Rez.Drawables.Right00Large, Rez.Drawables.Right01Large, Rez.Drawables.Right02Large, Rez.Drawables.Right03Large] as Array<ResourceId>)[i % 10];
            case 51:
                return ([Rez.Drawables.Right04Large, Rez.Drawables.Right05Large, Rez.Drawables.Right06Large, Rez.Drawables.Right07Large, Rez.Drawables.Right08Large,
                        Rez.Drawables.Right09Large, Rez.Drawables.Right10Large, Rez.Drawables.Right11Large, Rez.Drawables.Right12Large, Rez.Drawables.Right13Large] as Array<ResourceId>)[i % 10];
            case 52:
                return ([Rez.Drawables.Right14Large, Rez.Drawables.Right15Large, Rez.Drawables.Right16Large, Rez.Drawables.Right17Large, Rez.Drawables.Right18Large,
                        Rez.Drawables.Right19Large, Rez.Drawables.Right20Large, Rez.Drawables.Right21Large, Rez.Drawables.Right22Large, Rez.Drawables.Right23Large] as Array<ResourceId>)[i % 10];
            case 53:
                return ([Rez.Drawables.Right24Large, Rez.Drawables.Right25Large, Rez.Drawables.Right26Large, Rez.Drawables.Right27Large, Rez.Drawables.Right28Large,
                        Rez.Drawables.Right29Large, Rez.Drawables.Right30Large, Rez.Drawables.Right31Large, Rez.Drawables.Right32Large, Rez.Drawables.Right33Large] as Array<ResourceId>)[i % 10];
            case 54:
                return ([Rez.Drawables.Right34Large, Rez.Drawables.Right35Large, Rez.Drawables.Right36Large, Rez.Drawables.Right37Large, Rez.Drawables.Right38Large,
                        Rez.Drawables.Right39Large, Rez.Drawables.Right40Large, Rez.Drawables.Right41Large, Rez.Drawables.Right42Large, Rez.Drawables.Right43Large] as Array<ResourceId>)[i % 10];
            case 55:
                return ([Rez.Drawables.Right44Large, Rez.Drawables.Right45Large, Rez.Drawables.Right46Large, Rez.Drawables.Right47Large, Rez.Drawables.Right48Large,
                        Rez.Drawables.Right49Large, Rez.Drawables.Right50Large, Rez.Drawables.Right51Large, Rez.Drawables.Right52Large, Rez.Drawables.Right53Large] as Array<ResourceId>)[i % 10];
            case 56:
                return ([Rez.Drawables.Right54Large, Rez.Drawables.Right55Large, Rez.Drawables.Right56Large, Rez.Drawables.Right57Large, Rez.Drawables.Right58Large,
                        Rez.Drawables.Right59Large, Rez.Drawables.Right60Large, Rez.Drawables.Right61Large, Rez.Drawables.Right62Large, Rez.Drawables.Right63Large] as Array<ResourceId>)[i % 10];
            case 57:
                return ([Rez.Drawables.Right64Large, Rez.Drawables.Right65Large, Rez.Drawables.Right66Large, Rez.Drawables.Right67Large, Rez.Drawables.Right68Large,
                        Rez.Drawables.Right69Large, Rez.Drawables.Right70Large, Rez.Drawables.Right71Large, Rez.Drawables.Right72Large, Rez.Drawables.Right73Large] as Array<ResourceId>)[i % 10];
            case 58:
                return ([Rez.Drawables.Right74Large, Rez.Drawables.Right75Large, Rez.Drawables.Right76Large, Rez.Drawables.Right77Large, Rez.Drawables.Right78Large,
                        Rez.Drawables.Right79Large, Rez.Drawables.Right80Large, Rez.Drawables.Right81Large, Rez.Drawables.Right82Large, Rez.Drawables.Right83Large] as Array<ResourceId>)[i % 10];
            case 59:
                return ([Rez.Drawables.Right84Large, Rez.Drawables.Right85Large, Rez.Drawables.Right86Large, Rez.Drawables.Right87Large, Rez.Drawables.Right88Large,
                        Rez.Drawables.Right89Large, Rez.Drawables.Right90Large, Rez.Drawables.Right91Large, Rez.Drawables.Right92Large, Rez.Drawables.Right93Large] as Array<ResourceId>)[i % 10];
            default:
                return ([Rez.Drawables.Right94Large, Rez.Drawables.Right95Large, Rez.Drawables.Right96Large, Rez.Drawables.Right97Large, Rez.Drawables.Right98Large,
                        Rez.Drawables.Right99Large] as Array<ResourceId>)[i % 10];
        }
    }

    // 輪郭線の左上。xとyを3桁ずつ並べる
    const ECHO_AT = "063035063038063035063035063035063035063035063035063035063035065035065038065035065035065035065035065035065035065035065035063035063038063035063035063229063229063229063229063229063229063229063229063229063229064229064229064229064229064229064229064229064229064229064229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063229063129063129063129063129063129063129063129064129063129063129063129063129063129063129063129063129063129063129270129256129270129270129270129270129270129267129270129270129256129256129256129256129256129256129256129256129256129256129271129256129271129271129271129271129271129267129271129271129270129256129270129270129270129270129270129267129270129270129271129256129271129271129271129271129271129267129271129271129270129256129270129270129270129270129270129267129270129270129270129256129270129270129270129270129270129267129270129270129262129256129262129262129262129262129262129262129262129262129270129256129270129270129270129270129270129267129270129270129270129256129270129270129270129270129270129267129270129270129051018051022051018051018051018051018051018051018051018051018053018053022053018053018053018053018053018053018053018053018051018051022051018051018051235051235051235051235051235051235051235051235051235051235052235052235052235052235052235052235052235052235052235052235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051235051117051117051117051117051117051117051117052117051117051117051117051117051117051117051117051117051117051117282117265117282117282117282117282117282117280117282117282117265117265117265117265117265117265117265117265117265117265117283117265117283117283117284117284117284117280117283117283117282117265117282117282117282117282117282117280117282117282117283117265117283117283117284117284117284117280117283117283117282117265117282117282117282117282117282117280117282117282117282117265117282117282117282117282117282117280117282117282117273117265117273117273117273117273117273117273117273117273117282117265117282117282117282117282117282117280117282117282117282117265117282117282117282117282117282117280117282117282117041000041000041000041000041000041000041000041000041000041000043000043000043000043000043000043000043000043000043000043000041000041000041000041000041240041240041240041240041240041240041240041240041240041240042240042240042240042240042240042240042240042240042240042240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041240041107041107041107041107041107041107041107042107041107041107041107041107041107041107041107041107041107041107292107272107292107292107292107292107292107288107292107292107272107272107272107272107272107272107272107272107272107272107293107272107293107293107293107293107293107288107293107293107292107272107292107292107292107292107292107288107292107292107294107272107294107294107294107294107294107288107294107294107292107272107292107292107292107292107292107288107292107292107292107272107292107292107292107292107292107288107292107292107281107272107281107281107282107282107282107281107281107281107292107272107292107292107292107292107292107288107292107292107292107272107292107292107292107292107292107288107292107292107";

    // 選べる配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72] as Array<Number>;
}
