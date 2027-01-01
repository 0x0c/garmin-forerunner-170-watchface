import Toybox.Application;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

// 天気と設定を順に切り替えて、見た目とメモリーを確かめるための仕掛け。
// make build SAMPLE=1 のときだけ組み込む。普段のビルドでは何もしない
(:noSample)
module Sample {
    function fill(now as Now) as Boolean {
        return false;
    }

    function clock(time as ClockTime) as ClockTime {
        return time;
    }

    function begin(view as WeatherFaceView) as Void {
    }

    function end() as Void {
    }
}

(:sample)
module Sample {
    const SETTINGS = 7 * 2 * 3 * 4 * 2; // 形、傾き、大きさ、太さ、常時表示かどうかの組み合わせ
    const ROUNDS = 4; // 全部の組み合わせを回す回数。2回目からは、離れた組み合わせへ飛ぶ
    const HOLD = 5000; // 場面ごとに見せる時間(ミリ秒)

    // 時、分、アイコン、気温、体感、最高、最低、湿度、風速、風向き、降水確率、気圧、紫外線、雲。
    // アイコンが-9なら、天気が何もわからない場面
    const SCENES = [
        [13, 5, 0, 34, 38, 35, 25, 58, 3, 190, 0, 1012, 8, 5],
        [10, 42, 2, 14, 12, 17, 8, 62, 4, 40, 20, 1016, 2, 90],
        [17, 38, 3, 19, 18, 23, 16, 92, 7, 230, 80, 1002, 0, 100],
        [7, 26, 4, -4, -10, 1, -7, 81, 9, 320, 70, 994, 1, 100],
        [15, 20, 6, 27, 30, 33, 23, 85, 11, 250, 90, 998, 2, 100],
        [6, 42, 7, 6, 5, 12, 5, 97, 1, 90, 10, 1021, 0, 100],
        [20, 58, 4, -12, -18, -10, -19, 100, 14, 300, 100, 1034, 11, 100],
        [9, 14, 1, 17, 17, 21, 11, 55, 4, 200, 10, 1018, 4, 40],
        [8, 36, 5, 1, -3, 3, -1, 90, 6, 300, 60, 1003, 0, 100],
        [16, 25, 8, 15, 11, 18, 9, 45, 15, 270, 10, 1000, 1, 60],
        [23, 48, 0, 22, 22, 27, 19, 60, 2, 180, 0, 1013, 0, 0],
        [6, 42, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        [20, 46, 1, 102, 104, 103, 100, 60, 2, 180, 0, 1013, 0, 40]
    ] as Array<Array<Number>>;

    // 場面、形、傾き、大きさ、太さ、配色、常時表示か、隠す値(8桁の2進数)、出す項目(心拍数、歩数、日付、電池)。
    // -1は、その文字盤の初めの値
    const STEPS = [
        [0, 0, -1, -1, -1, 0, 0, 0, 0], [1, 0, -1, -1, -1, 0, 0, 0, 0], [2, 0, -1, -1, -1, 0, 0, 0, 0],
        [3, 0, -1, -1, -1, 0, 0, 0, 0], [4, 0, -1, -1, -1, 0, 0, 0, 0], [5, 0, -1, -1, -1, 0, 0, 0, 0],
        [6, 0, -1, -1, -1, 0, 0, 0, 0], [7, 0, -1, -1, -1, 0, 0, 0, 0], [8, 0, -1, -1, -1, 0, 0, 0, 0],
        [9, 0, -1, -1, -1, 0, 0, 0, 0], [10, 0, -1, -1, -1, 0, 0, 0, 0], [11, 0, -1, -1, -1, 0, 0, 0, 0],
        [12, 0, -1, -1, -1, 0, 0, 0, 0], [2, 0, -1, -1, -1, 0, 1, 0, 0], [6, 0, -1, -1, -1, 0, 1, 0, 0],
        [0, 0, 0, 2, 2, 0, 0, 0, 0], [2, 0, 0, 2, 2, 0, 1, 0, 0], [6, 0, 0, 2, 2, 1, 0, 0, 0],
        [7, 0, 1, 1, 2, 4, 0, 0, 0], [4, 0, 1, 0, 2, 9, 0, 0, 0], [2, 0, 1, 2, 0, 0, 0, 0, 0],
        [4, 0, 1, 2, 1, 0, 0, 0, 0], [0, 0, 1, 2, 3, 2, 0, 0, 0], [3, 1, 1, 2, 2, 0, 0, 0, 0],
        [4, 2, 1, 2, 2, 0, 0, 0, 0], [5, 3, 1, 2, 2, 0, 0, 0, 0], [2, 4, 1, 2, 2, 0, 0, 0, 0],
        [7, 5, 1, 2, 2, 0, 0, 0, 0], [4, 6, 0, 2, 2, 0, 0, 0, 0], [6, 6, 0, 2, 2, 5, 0, 0, 15],
        [6, 6, 0, 2, 2, 0, 1, 0, 0], [2, 0, 1, 2, 2, 0, 0, 0, 15], [2, 0, 1, 2, 2, 0, 0, 36, 15],
        [2, 0, 0, 2, 2, 7, 0, 0, 15], [7, 0, 1, 2, 2, 0, 0, 255, 15], [6, 0, 1, 2, 2, 0, 0, 0, 4]
    ] as Array<Array<Number>>;

    var _step as Number = -1;
    var _scene as Number = 0;
    var _since as Number = 0;
    var _began as Number = 0;
    var _isWarm as Boolean = false;
    var _peak as Number = 0;
    var _slowest as Number = 0;

    function put(key as String, value as Application.Storage.ValueType, isSet as Boolean) as Void {
        if (isSet) {
            Application.Storage.setValue(key, value);
        } else {
            Application.Storage.deleteValue(key);
        }
    }

    function apply(view as WeatherFaceView, step as Array<Number>) as Void {
        _scene = step[0];
        put(DigitSettings.SHAPE_KEY, step[1], true);
        put(DigitSettings.SLANT_KEY, step[2], step[2] >= 0);
        put(DigitSettings.SIZE_KEY, step[3], step[3] >= 0);
        put(DigitSettings.WEIGHT_KEY, step[4], step[4] >= 0);
        put(DigitSettings.PALETTE_KEY, step[5], true);
        for (var i = 0; i < NowSettings.COUNT; i++) {
            put(NowSettings.KEYS[i], (step[7] >> i & 1) == 0, true);
        }
        for (var i = 0; i < 4; i++) {
            put(DataSettings.KEYS[i], (step[8] >> i & 1) == 1, true);
        }
        view.restart(step[6] == 1);
    }

    // 見せる場面が終わったら、形、傾き、大きさ、太さの全部の組み合わせを続けて描く
    function begin(view as WeatherFaceView) as Void {
        var now = System.getTimer();
        if (_step < STEPS.size()) {
            if (_step < 0 || now - _since >= HOLD) {
                _since = now;
                _step++;
                if (_step < STEPS.size()) {
                    apply(view, STEPS[_step]);
                }
            }
        }
        if (_step >= STEPS.size()) {
            var k = _step - STEPS.size();
            _step++;
            if (k < SETTINGS * ROUNDS) {
                k = k < SETTINGS ? k : k * 97 % SETTINGS;
                apply(view, [k % 13, k / 48, k / 24 % 2, k / 8 % 3, k / 2 % 4, k % 11, k % 2, 0, 15]);
            } else if (k == SETTINGS * ROUNDS) {
                System.println("sweep done");
            }
        }
        _began = System.getTimer();
    }

    function end() as Void {
        var time = System.getTimer() - _began;
        var used = System.getSystemStats().usedMemory;
        _slowest = time > _slowest ? time : _slowest;
        _peak = used > _peak ? used : _peak;
        System.println(Lang.format("step $1$ scene $2$ ms $3$ used $4$ max $5$ slowest $6$",
                                   [_step, _scene, time, used, _peak, _slowest]));
        WatchUi.requestUpdate();
    }

    function clock(time as ClockTime) as ClockTime {
        time.hour = SCENES[_scene][0];
        time.min = SCENES[_scene][1];
        return time;
    }

    function fill(now as Now) as Boolean {
        var s = SCENES[_scene];
        now.clear();
        if (s[2] == -9) {
            return true;
        }
        now.exists = true;
        now.icon = s[2];
        // 102度の場面は、カ氏を選んだ時計の3桁を確かめるため、そのままの数字を摂氏として出す
        now.temp = s[3].toFloat();
        now.feels = s[4].toFloat();
        now.high = s[5].toFloat();
        now.low = s[6].toFloat();
        now.humidity = s[7].toFloat();
        now.wind = s[8].toFloat();
        now.bearing = s[9].toFloat();
        now.rain = s[10].toFloat();
        now.pressure = s[11].toFloat();
        now.uv = s[12].toFloat();
        now.cloud = s[13].toFloat();
        return true;
    }
}
