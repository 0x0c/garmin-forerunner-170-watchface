import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

// デイブレイク以外の文字盤の入口。文字盤ごとの中身は、それぞれの source/Face.mc にある
class FaceApp extends Application.AppBase {

    function initialize() {
        Timing.start();
        AppBase.initialize();
        DigitSettings.sizePreset = Face.SIZE;
        DigitSettings.weightPreset = Face.WEIGHT;
        DigitSettings.slantPreset = Digits.SLANT;
        DigitSettings.hasShapes = Digits.LAST_SHAPE > 0;
        DigitSettings.lastShape = Digits.LAST_SHAPE;
        DigitSettings.hasSlants = Digits.HAS_SLANTS;
        DigitSettings.hasPalettes = true;
        DataSettings.preset = Face.DATA;
        DataSettings.rooms = Face.ROOMS;
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [Preview.keep(new Face.View())];
    }

    // 時計で文字盤を選び、「カスタマイズ」を押すと開く
    function getSettingsView() as [Views] or [Views, InputDelegates] or Null {
        return [new DigitSettingsMenu(), new DigitSettingsDelegate()];
    }
}
