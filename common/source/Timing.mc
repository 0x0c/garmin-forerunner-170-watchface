import Toybox.Graphics;
import Toybox.Lang;
import Toybox.System;

// 描くのにかかった時間を画面の下に出す。make watch TIMING=1 のときだけ組み込む。
// 「起動から最初の表示まで / 最初の1枚 / 直前の1枚 / 起動してからの秒数」の順で、
// 秒数のほかはミリ秒。ほかの画面から戻って秒数が0に戻れば、文字盤は起動し直している。
(:timing)
module Timing {
    var _start as Number = 0;
    var _begin as Number = 0;
    var _boot as Number = -1;
    var _first as Number = 0;

    function start() as Void {
        _start = System.getTimer();
    }

    function begin() as Void {
        _begin = System.getTimer();
    }

    function end(dc as Dc) as Void {
        var now = System.getTimer();
        var last = now - _begin;
        if (_boot < 0) {
            _boot = now - _start;
            _first = last;
        }
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.drawText(195, 338, Graphics.FONT_XTINY,
                    Lang.format("$1$/$2$/$3$/$4$", [_boot, _first, last, (now - _start) / 1000]),
                    Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER);
    }
}

(:noTiming)
module Timing {
    function start() as Void {
    }

    function begin() as Void {
    }

    function end(dc as Dc) as Void {
    }
}
