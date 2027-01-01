import Toybox.Lang;
import Toybox.WatchUi;

// 今の天気を見せる文字盤の入口
class WeatherApp extends FaceApp {

    function initialize() {
        FaceApp.initialize();
        DigitSettings.originalLabel = Rez.Strings.PaletteTemperature;
        DataSettings.hasForecast = false;
    }

    function getSettingsView() as [Views] or [Views, InputDelegates] or Null {
        return [new NowSettingsMenu(), new DigitSettingsDelegate()];
    }
}
