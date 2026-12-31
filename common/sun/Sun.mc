import Toybox.Complications;
import Toybox.Graphics;
import Toybox.Lang;

// 日の出と日の入り、それに合わせた色
module Sun {
    // 取得できないときの日の出と日の入り(時)
    const DEFAULT_RISE = 6.0;
    const DEFAULT_SET = 18.0;

    // 日の出と日の入りを、0時からの時間数で返す
    function times() as [Float, Float] {
        var rise = hours(Complications.COMPLICATION_TYPE_SUNRISE);
        var set = hours(Complications.COMPLICATION_TYPE_SUNSET);
        if (rise == null || set == null || set <= rise) {
            return [DEFAULT_RISE, DEFAULT_SET];
        }
        return [rise, set];
    }

    function hours(type as Complications.Type) as Float? {
        try {
            var value = Complications.getComplication(new Complications.Id(type)).value;
            if (value instanceof Number) {
                return value / 3600.0;
            }
        } catch (e instanceof Complications.ComplicationNotFoundException) {
            // この時計にない項目。既定の時刻を使う
        }
        return null;
    }

    // 空の色。画像は tools/make_digits.py の SKIES の順に並ぶ
    enum Sky {
        DAWN,
        DAY,
        DUSK,
        NIGHT
    }

    // アイコンの色。空のグラデーションの中央の色
    const SKY_COLORS = [0xFF6F7D, 0x6FC4FF, 0xFF4F6A, 0x7F8CF5];

    function sky(now as Float, rise as Float, set as Float) as Sky {
        if (now >= rise - 1.35 && now < rise + 1.35) {
            return DAWN;
        }
        if (now >= set - 1.0 && now < set + 1.4) {
            return DUSK;
        }
        return now >= rise && now < set ? DAY : NIGHT;
    }

    // 色の並びを0から1の位置tでなめらかにつなぐ
    function mix(colors as Array<Number>, t as Float) as Number {
        var last = colors.size() - 1;
        if (t <= 0) {
            return colors[0];
        }
        if (t >= 1) {
            return colors[last];
        }
        var at = t * last;
        var i = at.toNumber();
        var part = at - i;
        var a = colors[i];
        var b = colors[i + 1];
        var color = 0;
        for (var shift = 16; shift >= 0; shift -= 8) {
            var from = (a >> shift) & 0xFF;
            var to = (b >> shift) & 0xFF;
            color |= (from + (to - from) * part + 0.5).toNumber() << shift;
        }
        return color;
    }
}
