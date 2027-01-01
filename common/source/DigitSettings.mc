import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

// 数字の形、傾き、色、大きさ、太さの設定。時計の中に、文字盤ごとに保存する。
// 使う文字盤は、getSettingsViewで [new DigitSettingsMenu(), new DigitSettingsDelegate()] を返し、
// ViewのonShowで size() と weight() を読み直す。
// 形、傾き、配色の画像がある文字盤は、AppBaseのinitializeで hasShapes、hasSlants、
// hasPalettes を true にし、shape()、slant()、palette() も読み直す
module DigitSettings {
    enum Size {
        SMALL,
        MEDIUM,
        LARGE
    }

    enum Weight {
        LIGHT,
        REGULAR,
        BOLD,
        BOLD_LIGHT // 時は太字、分は細字
    }

    enum Shape {
        STANDARD,
        CHAMFER,
        PIXEL,
        INLINE,
        SHADOW,
        HALFTONE,
        NAGARE // 筆の字。傾きありだけがある
    }

    enum Slant {
        SLANTED,
        UPRIGHT
    }

    // グラデーションの配色。色は tools/palettes.py にある
    enum Palette {
        ORIGINAL, // 文字盤ごとの元の色
        OCEAN,
        AURORA,
        FOREST,
        FLAME,
        SAKURA,
        MONO,
        BLACK, // ここから下は、Forerunner 170の本体の色
        WHITESTONE,
        TEAL_GREEN,
        RED_PINK
    }

    const SHAPE_KEY = "digitShape";
    const SLANT_KEY = "digitSlant";
    const PALETTE_KEY = "digitPalette";
    const SIZE_KEY = "digitSize";
    const WEIGHT_KEY = "digitWeight";

    // 選ぶ前の値。文字盤ごとに変えるときは、AppBaseのinitializeで書き換える
    var slantPreset as Number = SLANTED;
    var sizePreset as Number = MEDIUM;
    var weightPreset as Number = BOLD_LIGHT;

    var hasShapes as Boolean = false;
    var lastShape as Number = NAGARE; // 選べる形は、STANDARD からここまで
    var hasSlants as Boolean = false;
    var hasPalettes as Boolean = false;
    var originalLabel as ResourceId = Rez.Strings.PaletteOriginal; // 元の色の呼び名

    function shape() as Number {
        return hasShapes ? load(SHAPE_KEY, lastShape, STANDARD) : STANDARD;
    }

    // 今の形で傾きを選べるか。選べない間も、保存した値は残す
    function canSlant() as Boolean {
        return shape() != NAGARE;
    }

    function slant() as Number {
        return hasSlants && canSlant() ? load(SLANT_KEY, UPRIGHT, slantPreset) : SLANTED;
    }

    function palette() as Number {
        return hasPalettes ? load(PALETTE_KEY, RED_PINK, ORIGINAL) : ORIGINAL;
    }

    function size() as Number {
        return load(SIZE_KEY, LARGE, sizePreset);
    }

    function weight() as Number {
        return load(WEIGHT_KEY, BOLD_LIGHT, weightPreset);
    }

    function load(key as String, last as Number, preset as Number) as Number {
        var value = Trial.read(key);
        if (value instanceof Number && value >= 0 && value <= last) {
            return value;
        }
        return preset;
    }

    function shapeLabels() as Array<ResourceId> {
        return [Rez.Strings.ShapeStandard, Rez.Strings.ShapeChamfer, Rez.Strings.ShapePixel,
                Rez.Strings.ShapeInline, Rez.Strings.ShapeShadow, Rez.Strings.ShapeHalftone,
                Rez.Strings.ShapeNagare].slice(0, lastShape + 1) as Array<ResourceId>;
    }

    function slantLabels() as Array<ResourceId> {
        return [Rez.Strings.SlantSlanted, Rez.Strings.SlantUpright];
    }

    function paletteLabels() as Array<ResourceId> {
        return [originalLabel, Rez.Strings.PaletteOcean, Rez.Strings.PaletteAurora,
                Rez.Strings.PaletteForest, Rez.Strings.PaletteFlame, Rez.Strings.PaletteSakura,
                Rez.Strings.PaletteMono, Rez.Strings.PaletteBlack, Rez.Strings.PaletteWhitestone,
                Rez.Strings.PaletteTealGreen, Rez.Strings.PaletteRedPink];
    }

    function sizeLabels() as Array<ResourceId> {
        return [Rez.Strings.SizeSmall, Rez.Strings.SizeMedium, Rez.Strings.SizeLarge];
    }

    function weightLabels() as Array<ResourceId> {
        return [Rez.Strings.WeightLight, Rez.Strings.WeightRegular, Rez.Strings.WeightBold,
                Rez.Strings.WeightBoldLight];
    }
}

// 設定の入口。項目の下に今の値を出す
class DigitSettingsMenu extends WatchUi.Menu2 {

    function initialize() {
        Menu2.initialize({:title => Rez.Strings.SettingsTitle});
        if (DigitSettings.hasShapes) {
            addItem(new WatchUi.MenuItem(Rez.Strings.ShapeTitle,
                DigitSettings.shapeLabels()[DigitSettings.shape()], DigitSettings.SHAPE_KEY, null));
        }
        if (DigitSettings.hasSlants) {
            addItem(new WatchUi.MenuItem(Rez.Strings.SlantTitle,
                DigitSettings.slantLabels()[DigitSettings.slant()], DigitSettings.SLANT_KEY, null));
        }
        if (DigitSettings.hasPalettes) {
            addItem(new WatchUi.MenuItem(Rez.Strings.PaletteTitle,
                DigitSettings.paletteLabels()[DigitSettings.palette()], DigitSettings.PALETTE_KEY, null));
        }
        addItem(new WatchUi.MenuItem(Rez.Strings.SizeTitle,
            DigitSettings.sizeLabels()[DigitSettings.size()], DigitSettings.SIZE_KEY, null));
        addItem(new WatchUi.MenuItem(Rez.Strings.WeightTitle,
            DigitSettings.weightLabels()[DigitSettings.weight()], DigitSettings.WEIGHT_KEY, null));
        DataSettings.addItems(self);
    }

    // 形を選んで戻ったときも、ここを通る。傾きを選べない形なら、その行で断る
    function onShow() as Void {
        Menu2.onShow();
        var index = findItemById(DigitSettings.SLANT_KEY);
        if (index >= 0) {
            (getItem(index) as MenuItem).setSubLabel(DigitSettings.canSlant()
                ? DigitSettings.slantLabels()[DigitSettings.slant()] : Rez.Strings.SlantFixed);
        }
    }
}

// 項目を選んだら、文字盤を見ながら値を選ぶ画面を開く
class DigitSettingsDelegate extends WatchUi.Menu2InputDelegate {

    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item as MenuItem) as Void {
        var key = item.getId() as String;
        if (key.equals(DigitSettings.SLANT_KEY) && !DigitSettings.canSlant()) {
            return;
        }
        var choices = choicesOf(key);
        if (choices == null) {
            choices = DataSettings.choices(item);
        }
        var view = new PreviewView(choices);
        WatchUi.pushView(view, new PreviewDelegate(choices, view, item), WatchUi.SLIDE_LEFT);
    }

    // 数字の見た目の項目でなければ null
    private function choicesOf(key as String) as Choices? {
        if (key.equals(DigitSettings.SHAPE_KEY)) {
            return new Choices(key, Rez.Strings.ShapeTitle, DigitSettings.shapeLabels(), DigitSettings.shape());
        } else if (key.equals(DigitSettings.SLANT_KEY)) {
            return new Choices(key, Rez.Strings.SlantTitle, DigitSettings.slantLabels(), DigitSettings.slant());
        } else if (key.equals(DigitSettings.PALETTE_KEY)) {
            var choices = new Choices(key, Rez.Strings.PaletteTitle, DigitSettings.paletteLabels(),
                                      DigitSettings.palette());
            // 時計の本体に合わせた配色に、そう書き添える
            for (var i = DigitSettings.BLACK as Number; i <= DigitSettings.RED_PINK; i++) {
                choices.titles[i] = Rez.Strings.PaletteWatch;
            }
            return choices;
        } else if (key.equals(DigitSettings.SIZE_KEY)) {
            return new Choices(key, Rez.Strings.SizeTitle, DigitSettings.sizeLabels(), DigitSettings.size());
        } else if (key.equals(DigitSettings.WEIGHT_KEY)) {
            return new Choices(key, Rez.Strings.WeightTitle, DigitSettings.weightLabels(), DigitSettings.weight());
        }
        return null;
    }
}
