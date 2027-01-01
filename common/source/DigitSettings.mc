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
        var value = Application.Storage.getValue(key);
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

class DigitSettingsDelegate extends WatchUi.Menu2InputDelegate {

    function initialize() {
        Menu2InputDelegate.initialize();
    }

    function onSelect(item as MenuItem) as Void {
        if (DataSettings.onSelect(item)) { return; }
        var key = item.getId() as String;
        var title = Rez.Strings.WeightTitle;
        var labels = DigitSettings.weightLabels();
        var current = DigitSettings.weight();
        if (key.equals(DigitSettings.SHAPE_KEY)) {
            title = Rez.Strings.ShapeTitle;
            labels = DigitSettings.shapeLabels();
            current = DigitSettings.shape();
        } else if (key.equals(DigitSettings.SLANT_KEY)) {
            if (!DigitSettings.canSlant()) {
                return;
            }
            title = Rez.Strings.SlantTitle;
            labels = DigitSettings.slantLabels();
            current = DigitSettings.slant();
        } else if (key.equals(DigitSettings.PALETTE_KEY)) {
            title = Rez.Strings.PaletteTitle;
            labels = DigitSettings.paletteLabels();
            current = DigitSettings.palette();
        } else if (key.equals(DigitSettings.SIZE_KEY)) {
            title = Rez.Strings.SizeTitle;
            labels = DigitSettings.sizeLabels();
            current = DigitSettings.size();
        }
        var menu = new DigitChoiceMenu(title, labels, current);
        if (key.equals(DigitSettings.PALETTE_KEY)) {
            menu.markWatchColors(current);
        }
        WatchUi.pushView(menu,
                         new DigitChoiceDelegate(item, labels), WatchUi.SLIDE_LEFT);
    }
}

// 1つの項目の選択肢
class DigitChoiceMenu extends WatchUi.Menu2 {

    function initialize(title as ResourceId, labels as Array<ResourceId>, current as Number) {
        Menu2.initialize({:title => title});
        for (var i = 0; i < labels.size(); i++) {
            addItem(new WatchUi.MenuItem(
                labels[i], i == current ? Rez.Strings.Selected : null, i, null));
        }
        setFocus(current);
    }

    // 時計の本体に合わせた配色に、そう書き添える
    function markWatchColors(current as Number) as Void {
        for (var i = DigitSettings.BLACK as Number; i <= DigitSettings.RED_PINK; i++) {
            if (i != current) {
                (getItem(i) as MenuItem).setSubLabel(Rez.Strings.PaletteWatch);
            }
        }
    }
}

class DigitChoiceDelegate extends WatchUi.Menu2InputDelegate {

    private var _parent as MenuItem;
    private var _labels as Array<ResourceId>;

    function initialize(parent as MenuItem, labels as Array<ResourceId>) {
        Menu2InputDelegate.initialize();
        _parent = parent;
        _labels = labels;
    }

    // 選んだら保存し、入口の画面に戻って新しい値を見せる
    function onSelect(item as MenuItem) as Void {
        var value = item.getId() as Number;
        Application.Storage.setValue(_parent.getId() as String, value);
        _parent.setSubLabel(_labels[value]);
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
    }
}
