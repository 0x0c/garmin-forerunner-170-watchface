// tools/make_digits.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    // 並びは、大きさ(小、中、大)、時か分か、塗りか線か、の順
    const IMAGES = [
        // Small Hour
        [
            Rez.Drawables.HourPlateSmall0, Rez.Drawables.HourPlateSmall1, Rez.Drawables.HourPlateSmall2, Rez.Drawables.HourPlateSmall3, Rez.Drawables.HourPlateSmall4,
            Rez.Drawables.HourPlateSmall5, Rez.Drawables.HourPlateSmall6, Rez.Drawables.HourPlateSmall7, Rez.Drawables.HourPlateSmall8, Rez.Drawables.HourPlateSmall9
        ],
        // Small Hour Line
        [
            Rez.Drawables.HourLineSmall0, Rez.Drawables.HourLineSmall1, Rez.Drawables.HourLineSmall2, Rez.Drawables.HourLineSmall3, Rez.Drawables.HourLineSmall4,
            Rez.Drawables.HourLineSmall5, Rez.Drawables.HourLineSmall6, Rez.Drawables.HourLineSmall7, Rez.Drawables.HourLineSmall8, Rez.Drawables.HourLineSmall9
        ],
        // Small Minute
        [
            Rez.Drawables.MinuteSmall0, Rez.Drawables.MinuteSmall1, Rez.Drawables.MinuteSmall2, Rez.Drawables.MinuteSmall3, Rez.Drawables.MinuteSmall4,
            Rez.Drawables.MinuteSmall5, Rez.Drawables.MinuteSmall6, Rez.Drawables.MinuteSmall7, Rez.Drawables.MinuteSmall8, Rez.Drawables.MinuteSmall9
        ],
        // Small Minute Line
        [
            Rez.Drawables.MinuteLineSmall0, Rez.Drawables.MinuteLineSmall1, Rez.Drawables.MinuteLineSmall2, Rez.Drawables.MinuteLineSmall3, Rez.Drawables.MinuteLineSmall4,
            Rez.Drawables.MinuteLineSmall5, Rez.Drawables.MinuteLineSmall6, Rez.Drawables.MinuteLineSmall7, Rez.Drawables.MinuteLineSmall8, Rez.Drawables.MinuteLineSmall9
        ],
        // Medium Hour
        [
            Rez.Drawables.HourPlateMedium0, Rez.Drawables.HourPlateMedium1, Rez.Drawables.HourPlateMedium2, Rez.Drawables.HourPlateMedium3, Rez.Drawables.HourPlateMedium4,
            Rez.Drawables.HourPlateMedium5, Rez.Drawables.HourPlateMedium6, Rez.Drawables.HourPlateMedium7, Rez.Drawables.HourPlateMedium8, Rez.Drawables.HourPlateMedium9
        ],
        // Medium Hour Line
        [
            Rez.Drawables.HourLineMedium0, Rez.Drawables.HourLineMedium1, Rez.Drawables.HourLineMedium2, Rez.Drawables.HourLineMedium3, Rez.Drawables.HourLineMedium4,
            Rez.Drawables.HourLineMedium5, Rez.Drawables.HourLineMedium6, Rez.Drawables.HourLineMedium7, Rez.Drawables.HourLineMedium8, Rez.Drawables.HourLineMedium9
        ],
        // Medium Minute
        [
            Rez.Drawables.MinuteMedium0, Rez.Drawables.MinuteMedium1, Rez.Drawables.MinuteMedium2, Rez.Drawables.MinuteMedium3, Rez.Drawables.MinuteMedium4,
            Rez.Drawables.MinuteMedium5, Rez.Drawables.MinuteMedium6, Rez.Drawables.MinuteMedium7, Rez.Drawables.MinuteMedium8, Rez.Drawables.MinuteMedium9
        ],
        // Medium Minute Line
        [
            Rez.Drawables.MinuteLineMedium0, Rez.Drawables.MinuteLineMedium1, Rez.Drawables.MinuteLineMedium2, Rez.Drawables.MinuteLineMedium3, Rez.Drawables.MinuteLineMedium4,
            Rez.Drawables.MinuteLineMedium5, Rez.Drawables.MinuteLineMedium6, Rez.Drawables.MinuteLineMedium7, Rez.Drawables.MinuteLineMedium8, Rez.Drawables.MinuteLineMedium9
        ],
        // Large Hour
        [
            Rez.Drawables.HourPlateLarge0, Rez.Drawables.HourPlateLarge1, Rez.Drawables.HourPlateLarge2, Rez.Drawables.HourPlateLarge3, Rez.Drawables.HourPlateLarge4,
            Rez.Drawables.HourPlateLarge5, Rez.Drawables.HourPlateLarge6, Rez.Drawables.HourPlateLarge7, Rez.Drawables.HourPlateLarge8, Rez.Drawables.HourPlateLarge9
        ],
        // Large Hour Line
        [
            Rez.Drawables.HourLineLarge0, Rez.Drawables.HourLineLarge1, Rez.Drawables.HourLineLarge2, Rez.Drawables.HourLineLarge3, Rez.Drawables.HourLineLarge4,
            Rez.Drawables.HourLineLarge5, Rez.Drawables.HourLineLarge6, Rez.Drawables.HourLineLarge7, Rez.Drawables.HourLineLarge8, Rez.Drawables.HourLineLarge9
        ],
        // Large Minute
        [
            Rez.Drawables.MinuteLarge0, Rez.Drawables.MinuteLarge1, Rez.Drawables.MinuteLarge2, Rez.Drawables.MinuteLarge3, Rez.Drawables.MinuteLarge4,
            Rez.Drawables.MinuteLarge5, Rez.Drawables.MinuteLarge6, Rez.Drawables.MinuteLarge7, Rez.Drawables.MinuteLarge8, Rez.Drawables.MinuteLarge9
        ],
        // Large Minute Line
        [
            Rez.Drawables.MinuteLineLarge0, Rez.Drawables.MinuteLineLarge1, Rez.Drawables.MinuteLineLarge2, Rez.Drawables.MinuteLineLarge3, Rez.Drawables.MinuteLineLarge4,
            Rez.Drawables.MinuteLineLarge5, Rez.Drawables.MinuteLineLarge6, Rez.Drawables.MinuteLineLarge7, Rez.Drawables.MinuteLineLarge8, Rez.Drawables.MinuteLineLarge9
        ],
    ] as Array<Array<ResourceId>>;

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
