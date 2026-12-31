// tools/make_digits.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    enum Weight {
        LIGHT,
        REGULAR,
        BOLD
    }

    // PLATEは時に使う、数字の形に穴の開いた黒い板。FILLは分、LINEは常時表示の輪郭
    enum Kind {
        PLATE,
        FILL,
        LINE
    }

    // 0から9の画像。起動を遅くしないよう、一覧を全部は作らず、使う組だけを返す
    function images(size as Number, weight as Weight, kind as Kind) as Array<ResourceId> {
        switch (size * 9 + weight * 3 + kind) {
            case 0: // Small Light Plate
                return [
                    Rez.Drawables.PlateLightSmall0, Rez.Drawables.PlateLightSmall1, Rez.Drawables.PlateLightSmall2, Rez.Drawables.PlateLightSmall3, Rez.Drawables.PlateLightSmall4,
                    Rez.Drawables.PlateLightSmall5, Rez.Drawables.PlateLightSmall6, Rez.Drawables.PlateLightSmall7, Rez.Drawables.PlateLightSmall8, Rez.Drawables.PlateLightSmall9
                ];
            case 1: // Small Light Fill
                return [
                    Rez.Drawables.FillLightSmall0, Rez.Drawables.FillLightSmall1, Rez.Drawables.FillLightSmall2, Rez.Drawables.FillLightSmall3, Rez.Drawables.FillLightSmall4,
                    Rez.Drawables.FillLightSmall5, Rez.Drawables.FillLightSmall6, Rez.Drawables.FillLightSmall7, Rez.Drawables.FillLightSmall8, Rez.Drawables.FillLightSmall9
                ];
            case 2: // Small Light Line
                return [
                    Rez.Drawables.LineLightSmall0, Rez.Drawables.LineLightSmall1, Rez.Drawables.LineLightSmall2, Rez.Drawables.LineLightSmall3, Rez.Drawables.LineLightSmall4,
                    Rez.Drawables.LineLightSmall5, Rez.Drawables.LineLightSmall6, Rez.Drawables.LineLightSmall7, Rez.Drawables.LineLightSmall8, Rez.Drawables.LineLightSmall9
                ];
            case 3: // Small Regular Plate
                return [
                    Rez.Drawables.PlateRegularSmall0, Rez.Drawables.PlateRegularSmall1, Rez.Drawables.PlateRegularSmall2, Rez.Drawables.PlateRegularSmall3, Rez.Drawables.PlateRegularSmall4,
                    Rez.Drawables.PlateRegularSmall5, Rez.Drawables.PlateRegularSmall6, Rez.Drawables.PlateRegularSmall7, Rez.Drawables.PlateRegularSmall8, Rez.Drawables.PlateRegularSmall9
                ];
            case 4: // Small Regular Fill
                return [
                    Rez.Drawables.FillRegularSmall0, Rez.Drawables.FillRegularSmall1, Rez.Drawables.FillRegularSmall2, Rez.Drawables.FillRegularSmall3, Rez.Drawables.FillRegularSmall4,
                    Rez.Drawables.FillRegularSmall5, Rez.Drawables.FillRegularSmall6, Rez.Drawables.FillRegularSmall7, Rez.Drawables.FillRegularSmall8, Rez.Drawables.FillRegularSmall9
                ];
            case 5: // Small Regular Line
                return [
                    Rez.Drawables.LineRegularSmall0, Rez.Drawables.LineRegularSmall1, Rez.Drawables.LineRegularSmall2, Rez.Drawables.LineRegularSmall3, Rez.Drawables.LineRegularSmall4,
                    Rez.Drawables.LineRegularSmall5, Rez.Drawables.LineRegularSmall6, Rez.Drawables.LineRegularSmall7, Rez.Drawables.LineRegularSmall8, Rez.Drawables.LineRegularSmall9
                ];
            case 6: // Small Bold Plate
                return [
                    Rez.Drawables.PlateBoldSmall0, Rez.Drawables.PlateBoldSmall1, Rez.Drawables.PlateBoldSmall2, Rez.Drawables.PlateBoldSmall3, Rez.Drawables.PlateBoldSmall4,
                    Rez.Drawables.PlateBoldSmall5, Rez.Drawables.PlateBoldSmall6, Rez.Drawables.PlateBoldSmall7, Rez.Drawables.PlateBoldSmall8, Rez.Drawables.PlateBoldSmall9
                ];
            case 7: // Small Bold Fill
                return [
                    Rez.Drawables.FillBoldSmall0, Rez.Drawables.FillBoldSmall1, Rez.Drawables.FillBoldSmall2, Rez.Drawables.FillBoldSmall3, Rez.Drawables.FillBoldSmall4,
                    Rez.Drawables.FillBoldSmall5, Rez.Drawables.FillBoldSmall6, Rez.Drawables.FillBoldSmall7, Rez.Drawables.FillBoldSmall8, Rez.Drawables.FillBoldSmall9
                ];
            case 8: // Small Bold Line
                return [
                    Rez.Drawables.LineBoldSmall0, Rez.Drawables.LineBoldSmall1, Rez.Drawables.LineBoldSmall2, Rez.Drawables.LineBoldSmall3, Rez.Drawables.LineBoldSmall4,
                    Rez.Drawables.LineBoldSmall5, Rez.Drawables.LineBoldSmall6, Rez.Drawables.LineBoldSmall7, Rez.Drawables.LineBoldSmall8, Rez.Drawables.LineBoldSmall9
                ];
            case 9: // Medium Light Plate
                return [
                    Rez.Drawables.PlateLightMedium0, Rez.Drawables.PlateLightMedium1, Rez.Drawables.PlateLightMedium2, Rez.Drawables.PlateLightMedium3, Rez.Drawables.PlateLightMedium4,
                    Rez.Drawables.PlateLightMedium5, Rez.Drawables.PlateLightMedium6, Rez.Drawables.PlateLightMedium7, Rez.Drawables.PlateLightMedium8, Rez.Drawables.PlateLightMedium9
                ];
            case 10: // Medium Light Fill
                return [
                    Rez.Drawables.FillLightMedium0, Rez.Drawables.FillLightMedium1, Rez.Drawables.FillLightMedium2, Rez.Drawables.FillLightMedium3, Rez.Drawables.FillLightMedium4,
                    Rez.Drawables.FillLightMedium5, Rez.Drawables.FillLightMedium6, Rez.Drawables.FillLightMedium7, Rez.Drawables.FillLightMedium8, Rez.Drawables.FillLightMedium9
                ];
            case 11: // Medium Light Line
                return [
                    Rez.Drawables.LineLightMedium0, Rez.Drawables.LineLightMedium1, Rez.Drawables.LineLightMedium2, Rez.Drawables.LineLightMedium3, Rez.Drawables.LineLightMedium4,
                    Rez.Drawables.LineLightMedium5, Rez.Drawables.LineLightMedium6, Rez.Drawables.LineLightMedium7, Rez.Drawables.LineLightMedium8, Rez.Drawables.LineLightMedium9
                ];
            case 12: // Medium Regular Plate
                return [
                    Rez.Drawables.PlateRegularMedium0, Rez.Drawables.PlateRegularMedium1, Rez.Drawables.PlateRegularMedium2, Rez.Drawables.PlateRegularMedium3, Rez.Drawables.PlateRegularMedium4,
                    Rez.Drawables.PlateRegularMedium5, Rez.Drawables.PlateRegularMedium6, Rez.Drawables.PlateRegularMedium7, Rez.Drawables.PlateRegularMedium8, Rez.Drawables.PlateRegularMedium9
                ];
            case 13: // Medium Regular Fill
                return [
                    Rez.Drawables.FillRegularMedium0, Rez.Drawables.FillRegularMedium1, Rez.Drawables.FillRegularMedium2, Rez.Drawables.FillRegularMedium3, Rez.Drawables.FillRegularMedium4,
                    Rez.Drawables.FillRegularMedium5, Rez.Drawables.FillRegularMedium6, Rez.Drawables.FillRegularMedium7, Rez.Drawables.FillRegularMedium8, Rez.Drawables.FillRegularMedium9
                ];
            case 14: // Medium Regular Line
                return [
                    Rez.Drawables.LineRegularMedium0, Rez.Drawables.LineRegularMedium1, Rez.Drawables.LineRegularMedium2, Rez.Drawables.LineRegularMedium3, Rez.Drawables.LineRegularMedium4,
                    Rez.Drawables.LineRegularMedium5, Rez.Drawables.LineRegularMedium6, Rez.Drawables.LineRegularMedium7, Rez.Drawables.LineRegularMedium8, Rez.Drawables.LineRegularMedium9
                ];
            case 15: // Medium Bold Plate
                return [
                    Rez.Drawables.PlateBoldMedium0, Rez.Drawables.PlateBoldMedium1, Rez.Drawables.PlateBoldMedium2, Rez.Drawables.PlateBoldMedium3, Rez.Drawables.PlateBoldMedium4,
                    Rez.Drawables.PlateBoldMedium5, Rez.Drawables.PlateBoldMedium6, Rez.Drawables.PlateBoldMedium7, Rez.Drawables.PlateBoldMedium8, Rez.Drawables.PlateBoldMedium9
                ];
            case 16: // Medium Bold Fill
                return [
                    Rez.Drawables.FillBoldMedium0, Rez.Drawables.FillBoldMedium1, Rez.Drawables.FillBoldMedium2, Rez.Drawables.FillBoldMedium3, Rez.Drawables.FillBoldMedium4,
                    Rez.Drawables.FillBoldMedium5, Rez.Drawables.FillBoldMedium6, Rez.Drawables.FillBoldMedium7, Rez.Drawables.FillBoldMedium8, Rez.Drawables.FillBoldMedium9
                ];
            case 17: // Medium Bold Line
                return [
                    Rez.Drawables.LineBoldMedium0, Rez.Drawables.LineBoldMedium1, Rez.Drawables.LineBoldMedium2, Rez.Drawables.LineBoldMedium3, Rez.Drawables.LineBoldMedium4,
                    Rez.Drawables.LineBoldMedium5, Rez.Drawables.LineBoldMedium6, Rez.Drawables.LineBoldMedium7, Rez.Drawables.LineBoldMedium8, Rez.Drawables.LineBoldMedium9
                ];
            case 18: // Large Light Plate
                return [
                    Rez.Drawables.PlateLightLarge0, Rez.Drawables.PlateLightLarge1, Rez.Drawables.PlateLightLarge2, Rez.Drawables.PlateLightLarge3, Rez.Drawables.PlateLightLarge4,
                    Rez.Drawables.PlateLightLarge5, Rez.Drawables.PlateLightLarge6, Rez.Drawables.PlateLightLarge7, Rez.Drawables.PlateLightLarge8, Rez.Drawables.PlateLightLarge9
                ];
            case 19: // Large Light Fill
                return [
                    Rez.Drawables.FillLightLarge0, Rez.Drawables.FillLightLarge1, Rez.Drawables.FillLightLarge2, Rez.Drawables.FillLightLarge3, Rez.Drawables.FillLightLarge4,
                    Rez.Drawables.FillLightLarge5, Rez.Drawables.FillLightLarge6, Rez.Drawables.FillLightLarge7, Rez.Drawables.FillLightLarge8, Rez.Drawables.FillLightLarge9
                ];
            case 20: // Large Light Line
                return [
                    Rez.Drawables.LineLightLarge0, Rez.Drawables.LineLightLarge1, Rez.Drawables.LineLightLarge2, Rez.Drawables.LineLightLarge3, Rez.Drawables.LineLightLarge4,
                    Rez.Drawables.LineLightLarge5, Rez.Drawables.LineLightLarge6, Rez.Drawables.LineLightLarge7, Rez.Drawables.LineLightLarge8, Rez.Drawables.LineLightLarge9
                ];
            case 21: // Large Regular Plate
                return [
                    Rez.Drawables.PlateRegularLarge0, Rez.Drawables.PlateRegularLarge1, Rez.Drawables.PlateRegularLarge2, Rez.Drawables.PlateRegularLarge3, Rez.Drawables.PlateRegularLarge4,
                    Rez.Drawables.PlateRegularLarge5, Rez.Drawables.PlateRegularLarge6, Rez.Drawables.PlateRegularLarge7, Rez.Drawables.PlateRegularLarge8, Rez.Drawables.PlateRegularLarge9
                ];
            case 22: // Large Regular Fill
                return [
                    Rez.Drawables.FillRegularLarge0, Rez.Drawables.FillRegularLarge1, Rez.Drawables.FillRegularLarge2, Rez.Drawables.FillRegularLarge3, Rez.Drawables.FillRegularLarge4,
                    Rez.Drawables.FillRegularLarge5, Rez.Drawables.FillRegularLarge6, Rez.Drawables.FillRegularLarge7, Rez.Drawables.FillRegularLarge8, Rez.Drawables.FillRegularLarge9
                ];
            case 23: // Large Regular Line
                return [
                    Rez.Drawables.LineRegularLarge0, Rez.Drawables.LineRegularLarge1, Rez.Drawables.LineRegularLarge2, Rez.Drawables.LineRegularLarge3, Rez.Drawables.LineRegularLarge4,
                    Rez.Drawables.LineRegularLarge5, Rez.Drawables.LineRegularLarge6, Rez.Drawables.LineRegularLarge7, Rez.Drawables.LineRegularLarge8, Rez.Drawables.LineRegularLarge9
                ];
            case 24: // Large Bold Plate
                return [
                    Rez.Drawables.PlateBoldLarge0, Rez.Drawables.PlateBoldLarge1, Rez.Drawables.PlateBoldLarge2, Rez.Drawables.PlateBoldLarge3, Rez.Drawables.PlateBoldLarge4,
                    Rez.Drawables.PlateBoldLarge5, Rez.Drawables.PlateBoldLarge6, Rez.Drawables.PlateBoldLarge7, Rez.Drawables.PlateBoldLarge8, Rez.Drawables.PlateBoldLarge9
                ];
            case 25: // Large Bold Fill
                return [
                    Rez.Drawables.FillBoldLarge0, Rez.Drawables.FillBoldLarge1, Rez.Drawables.FillBoldLarge2, Rez.Drawables.FillBoldLarge3, Rez.Drawables.FillBoldLarge4,
                    Rez.Drawables.FillBoldLarge5, Rez.Drawables.FillBoldLarge6, Rez.Drawables.FillBoldLarge7, Rez.Drawables.FillBoldLarge8, Rez.Drawables.FillBoldLarge9
                ];
            case 26: // Large Bold Line
                return [
                    Rez.Drawables.LineBoldLarge0, Rez.Drawables.LineBoldLarge1, Rez.Drawables.LineBoldLarge2, Rez.Drawables.LineBoldLarge3, Rez.Drawables.LineBoldLarge4,
                    Rez.Drawables.LineBoldLarge5, Rez.Drawables.LineBoldLarge6, Rez.Drawables.LineBoldLarge7, Rez.Drawables.LineBoldLarge8, Rez.Drawables.LineBoldLarge9
                ];
        }
        return [];
    }

    // 時のグラデーション。大きさごとに、Sun.mc の Sky の順
    const SKIES = [
        [Rez.Drawables.SkyDawnSmall, Rez.Drawables.SkyDaySmall, Rez.Drawables.SkyDuskSmall, Rez.Drawables.SkyNightSmall],
        [Rez.Drawables.SkyDawnMedium, Rez.Drawables.SkyDayMedium, Rez.Drawables.SkyDuskMedium, Rez.Drawables.SkyNightMedium],
        [Rez.Drawables.SkyDawnLarge, Rez.Drawables.SkyDayLarge, Rez.Drawables.SkyDuskLarge, Rez.Drawables.SkyNightLarge],
    ] as Array<Array<ResourceId>>;

    // 外周の目盛り。左の昼、左の夜、右の昼、右の夜の順に、上から並べる
    const RINGS = [
        [Rez.Drawables.RingDayLeft0, Rez.Drawables.RingDayLeft1, Rez.Drawables.RingDayLeft2, Rez.Drawables.RingDayLeft3, Rez.Drawables.RingDayLeft4],
        [Rez.Drawables.RingNightLeft0, Rez.Drawables.RingNightLeft1, Rez.Drawables.RingNightLeft2, Rez.Drawables.RingNightLeft3, Rez.Drawables.RingNightLeft4],
        [Rez.Drawables.RingDayRight0, Rez.Drawables.RingDayRight1, Rez.Drawables.RingDayRight2, Rez.Drawables.RingDayRight3, Rez.Drawables.RingDayRight4],
        [Rez.Drawables.RingNightRight0, Rez.Drawables.RingNightRight1, Rez.Drawables.RingNightRight2, Rez.Drawables.RingNightRight3, Rez.Drawables.RingNightRight4],
    ] as Array<Array<ResourceId>>;

    // その長方形の上端、高さ、左半分での左端、右半分での左端
    const RING_BANDS = [
        [0, 42, 87, 195],
        [42, 56, 30, 292],
        [98, 194, 3, 348],
        [292, 56, 35, 292],
        [348, 42, 87, 195],
    ] as Array<Array<Number>>;
}
