import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class DayApp extends Application.AppBase {

    function initialize() {
        Timing.start();
        AppBase.initialize();
        DigitSettings.hasShapes = true;
        DigitSettings.hasSlants = true;
        DigitSettings.hasPalettes = true;
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [Preview.keep(new DayView())];
    }

    // 時計で文字盤を選び、「カスタマイズ」を押すと開く
    function getSettingsView() as [Views] or [Views, InputDelegates] or Null {
        return [new DigitSettingsMenu(), new DigitSettingsDelegate()];
    }
}
