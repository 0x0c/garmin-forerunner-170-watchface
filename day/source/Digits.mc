// tools/make_digits.py が書き出す。直接は編集しない
import Toybox.Lang;

module Digits {
    enum Weight {
        LIGHT,
        REGULAR,
        BOLD
    }

    // PLATEは数字の形に穴の開いた黒い板(ナガレでは白い字)、LINEは常時表示の輪郭
    enum Kind {
        PLATE,
        LINE
    }

    // 1つの画像に並んでいる数字の数。Kindの順
    const PER_IMAGE = [2, 5];

    // 0から9の数字を並べた画像。起動を遅くしないよう、一覧を全部は作らず、使う組だけを返す
    function images(shape as Number, slant as Number, size as Number, weight as Weight,
                    kind as Kind) as Array<ResourceId> {
        var all = Rez.Drawables; // 毎回 Rez から書くより、一覧のコードがずっと短くなる
        switch ((((shape * 2 + slant) * 3 + size) * 3 + weight) * 2 + kind) {
            case 0: // Standard Slanted Small Light Plate
                return [
                    all.StandardSlantedSmallLightPlate0, all.StandardSlantedSmallLightPlate2,
                    all.StandardSlantedSmallLightPlate4, all.StandardSlantedSmallLightPlate6,
                    all.StandardSlantedSmallLightPlate8
                ] as Array<ResourceId>;
            case 1: // Standard Slanted Small Light Line
                return [
                    all.StandardSlantedSmallLightLine0, all.StandardSlantedSmallLightLine5
                ] as Array<ResourceId>;
            case 2: // Standard Slanted Small Regular Plate
                return [
                    all.StandardSlantedSmallRegularPlate0, all.StandardSlantedSmallRegularPlate2,
                    all.StandardSlantedSmallRegularPlate4, all.StandardSlantedSmallRegularPlate6,
                    all.StandardSlantedSmallRegularPlate8
                ] as Array<ResourceId>;
            case 3: // Standard Slanted Small Regular Line
                return [
                    all.StandardSlantedSmallRegularLine0, all.StandardSlantedSmallRegularLine5
                ] as Array<ResourceId>;
            case 4: // Standard Slanted Small Bold Plate
                return [
                    all.StandardSlantedSmallBoldPlate0, all.StandardSlantedSmallBoldPlate2,
                    all.StandardSlantedSmallBoldPlate4, all.StandardSlantedSmallBoldPlate6,
                    all.StandardSlantedSmallBoldPlate8
                ] as Array<ResourceId>;
            case 5: // Standard Slanted Small Bold Line
                return [
                    all.StandardSlantedSmallBoldLine0, all.StandardSlantedSmallBoldLine5
                ] as Array<ResourceId>;
            case 6: // Standard Slanted Medium Light Plate
                return [
                    all.StandardSlantedMediumLightPlate0, all.StandardSlantedMediumLightPlate2,
                    all.StandardSlantedMediumLightPlate4, all.StandardSlantedMediumLightPlate6,
                    all.StandardSlantedMediumLightPlate8
                ] as Array<ResourceId>;
            case 7: // Standard Slanted Medium Light Line
                return [
                    all.StandardSlantedMediumLightLine0, all.StandardSlantedMediumLightLine5
                ] as Array<ResourceId>;
            case 8: // Standard Slanted Medium Regular Plate
                return [
                    all.StandardSlantedMediumRegularPlate0, all.StandardSlantedMediumRegularPlate2,
                    all.StandardSlantedMediumRegularPlate4, all.StandardSlantedMediumRegularPlate6,
                    all.StandardSlantedMediumRegularPlate8
                ] as Array<ResourceId>;
            case 9: // Standard Slanted Medium Regular Line
                return [
                    all.StandardSlantedMediumRegularLine0, all.StandardSlantedMediumRegularLine5
                ] as Array<ResourceId>;
            case 10: // Standard Slanted Medium Bold Plate
                return [
                    all.StandardSlantedMediumBoldPlate0, all.StandardSlantedMediumBoldPlate2,
                    all.StandardSlantedMediumBoldPlate4, all.StandardSlantedMediumBoldPlate6,
                    all.StandardSlantedMediumBoldPlate8
                ] as Array<ResourceId>;
            case 11: // Standard Slanted Medium Bold Line
                return [
                    all.StandardSlantedMediumBoldLine0, all.StandardSlantedMediumBoldLine5
                ] as Array<ResourceId>;
            case 12: // Standard Slanted Large Light Plate
                return [
                    all.StandardSlantedLargeLightPlate0, all.StandardSlantedLargeLightPlate2,
                    all.StandardSlantedLargeLightPlate4, all.StandardSlantedLargeLightPlate6,
                    all.StandardSlantedLargeLightPlate8
                ] as Array<ResourceId>;
            case 13: // Standard Slanted Large Light Line
                return [
                    all.StandardSlantedLargeLightLine0, all.StandardSlantedLargeLightLine5
                ] as Array<ResourceId>;
            case 14: // Standard Slanted Large Regular Plate
                return [
                    all.StandardSlantedLargeRegularPlate0, all.StandardSlantedLargeRegularPlate2,
                    all.StandardSlantedLargeRegularPlate4, all.StandardSlantedLargeRegularPlate6,
                    all.StandardSlantedLargeRegularPlate8
                ] as Array<ResourceId>;
            case 15: // Standard Slanted Large Regular Line
                return [
                    all.StandardSlantedLargeRegularLine0, all.StandardSlantedLargeRegularLine5
                ] as Array<ResourceId>;
            case 16: // Standard Slanted Large Bold Plate
                return [
                    all.StandardSlantedLargeBoldPlate0, all.StandardSlantedLargeBoldPlate2,
                    all.StandardSlantedLargeBoldPlate4, all.StandardSlantedLargeBoldPlate6,
                    all.StandardSlantedLargeBoldPlate8
                ] as Array<ResourceId>;
            case 17: // Standard Slanted Large Bold Line
                return [
                    all.StandardSlantedLargeBoldLine0, all.StandardSlantedLargeBoldLine5
                ] as Array<ResourceId>;
            case 18: // Standard Upright Small Light Plate
                return [
                    all.StandardUprightSmallLightPlate0, all.StandardUprightSmallLightPlate2,
                    all.StandardUprightSmallLightPlate4, all.StandardUprightSmallLightPlate6,
                    all.StandardUprightSmallLightPlate8
                ] as Array<ResourceId>;
            case 19: // Standard Upright Small Light Line
                return [
                    all.StandardUprightSmallLightLine0, all.StandardUprightSmallLightLine5
                ] as Array<ResourceId>;
            case 20: // Standard Upright Small Regular Plate
                return [
                    all.StandardUprightSmallRegularPlate0, all.StandardUprightSmallRegularPlate2,
                    all.StandardUprightSmallRegularPlate4, all.StandardUprightSmallRegularPlate6,
                    all.StandardUprightSmallRegularPlate8
                ] as Array<ResourceId>;
            case 21: // Standard Upright Small Regular Line
                return [
                    all.StandardUprightSmallRegularLine0, all.StandardUprightSmallRegularLine5
                ] as Array<ResourceId>;
            case 22: // Standard Upright Small Bold Plate
                return [
                    all.StandardUprightSmallBoldPlate0, all.StandardUprightSmallBoldPlate2,
                    all.StandardUprightSmallBoldPlate4, all.StandardUprightSmallBoldPlate6,
                    all.StandardUprightSmallBoldPlate8
                ] as Array<ResourceId>;
            case 23: // Standard Upright Small Bold Line
                return [
                    all.StandardUprightSmallBoldLine0, all.StandardUprightSmallBoldLine5
                ] as Array<ResourceId>;
            case 24: // Standard Upright Medium Light Plate
                return [
                    all.StandardUprightMediumLightPlate0, all.StandardUprightMediumLightPlate2,
                    all.StandardUprightMediumLightPlate4, all.StandardUprightMediumLightPlate6,
                    all.StandardUprightMediumLightPlate8
                ] as Array<ResourceId>;
            case 25: // Standard Upright Medium Light Line
                return [
                    all.StandardUprightMediumLightLine0, all.StandardUprightMediumLightLine5
                ] as Array<ResourceId>;
            case 26: // Standard Upright Medium Regular Plate
                return [
                    all.StandardUprightMediumRegularPlate0, all.StandardUprightMediumRegularPlate2,
                    all.StandardUprightMediumRegularPlate4, all.StandardUprightMediumRegularPlate6,
                    all.StandardUprightMediumRegularPlate8
                ] as Array<ResourceId>;
            case 27: // Standard Upright Medium Regular Line
                return [
                    all.StandardUprightMediumRegularLine0, all.StandardUprightMediumRegularLine5
                ] as Array<ResourceId>;
            case 28: // Standard Upright Medium Bold Plate
                return [
                    all.StandardUprightMediumBoldPlate0, all.StandardUprightMediumBoldPlate2,
                    all.StandardUprightMediumBoldPlate4, all.StandardUprightMediumBoldPlate6,
                    all.StandardUprightMediumBoldPlate8
                ] as Array<ResourceId>;
            case 29: // Standard Upright Medium Bold Line
                return [
                    all.StandardUprightMediumBoldLine0, all.StandardUprightMediumBoldLine5
                ] as Array<ResourceId>;
            case 30: // Standard Upright Large Light Plate
                return [
                    all.StandardUprightLargeLightPlate0, all.StandardUprightLargeLightPlate2,
                    all.StandardUprightLargeLightPlate4, all.StandardUprightLargeLightPlate6,
                    all.StandardUprightLargeLightPlate8
                ] as Array<ResourceId>;
            case 31: // Standard Upright Large Light Line
                return [
                    all.StandardUprightLargeLightLine0, all.StandardUprightLargeLightLine5
                ] as Array<ResourceId>;
            case 32: // Standard Upright Large Regular Plate
                return [
                    all.StandardUprightLargeRegularPlate0, all.StandardUprightLargeRegularPlate2,
                    all.StandardUprightLargeRegularPlate4, all.StandardUprightLargeRegularPlate6,
                    all.StandardUprightLargeRegularPlate8
                ] as Array<ResourceId>;
            case 33: // Standard Upright Large Regular Line
                return [
                    all.StandardUprightLargeRegularLine0, all.StandardUprightLargeRegularLine5
                ] as Array<ResourceId>;
            case 34: // Standard Upright Large Bold Plate
                return [
                    all.StandardUprightLargeBoldPlate0, all.StandardUprightLargeBoldPlate2,
                    all.StandardUprightLargeBoldPlate4, all.StandardUprightLargeBoldPlate6,
                    all.StandardUprightLargeBoldPlate8
                ] as Array<ResourceId>;
            case 35: // Standard Upright Large Bold Line
                return [
                    all.StandardUprightLargeBoldLine0, all.StandardUprightLargeBoldLine5
                ] as Array<ResourceId>;
            case 36: // Chamfer Slanted Small Light Plate
                return [
                    all.ChamferSlantedSmallLightPlate0, all.ChamferSlantedSmallLightPlate2,
                    all.ChamferSlantedSmallLightPlate4, all.ChamferSlantedSmallLightPlate6,
                    all.ChamferSlantedSmallLightPlate8
                ] as Array<ResourceId>;
            case 37: // Chamfer Slanted Small Light Line
                return [
                    all.ChamferSlantedSmallLightLine0, all.ChamferSlantedSmallLightLine5
                ] as Array<ResourceId>;
            case 38: // Chamfer Slanted Small Regular Plate
                return [
                    all.ChamferSlantedSmallRegularPlate0, all.ChamferSlantedSmallRegularPlate2,
                    all.ChamferSlantedSmallRegularPlate4, all.ChamferSlantedSmallRegularPlate6,
                    all.ChamferSlantedSmallRegularPlate8
                ] as Array<ResourceId>;
            case 39: // Chamfer Slanted Small Regular Line
                return [
                    all.ChamferSlantedSmallRegularLine0, all.ChamferSlantedSmallRegularLine5
                ] as Array<ResourceId>;
            case 40: // Chamfer Slanted Small Bold Plate
                return [
                    all.ChamferSlantedSmallBoldPlate0, all.ChamferSlantedSmallBoldPlate2,
                    all.ChamferSlantedSmallBoldPlate4, all.ChamferSlantedSmallBoldPlate6,
                    all.ChamferSlantedSmallBoldPlate8
                ] as Array<ResourceId>;
            case 41: // Chamfer Slanted Small Bold Line
                return [
                    all.ChamferSlantedSmallBoldLine0, all.ChamferSlantedSmallBoldLine5
                ] as Array<ResourceId>;
            case 42: // Chamfer Slanted Medium Light Plate
                return [
                    all.ChamferSlantedMediumLightPlate0, all.ChamferSlantedMediumLightPlate2,
                    all.ChamferSlantedMediumLightPlate4, all.ChamferSlantedMediumLightPlate6,
                    all.ChamferSlantedMediumLightPlate8
                ] as Array<ResourceId>;
            case 43: // Chamfer Slanted Medium Light Line
                return [
                    all.ChamferSlantedMediumLightLine0, all.ChamferSlantedMediumLightLine5
                ] as Array<ResourceId>;
            case 44: // Chamfer Slanted Medium Regular Plate
                return [
                    all.ChamferSlantedMediumRegularPlate0, all.ChamferSlantedMediumRegularPlate2,
                    all.ChamferSlantedMediumRegularPlate4, all.ChamferSlantedMediumRegularPlate6,
                    all.ChamferSlantedMediumRegularPlate8
                ] as Array<ResourceId>;
            case 45: // Chamfer Slanted Medium Regular Line
                return [
                    all.ChamferSlantedMediumRegularLine0, all.ChamferSlantedMediumRegularLine5
                ] as Array<ResourceId>;
            case 46: // Chamfer Slanted Medium Bold Plate
                return [
                    all.ChamferSlantedMediumBoldPlate0, all.ChamferSlantedMediumBoldPlate2,
                    all.ChamferSlantedMediumBoldPlate4, all.ChamferSlantedMediumBoldPlate6,
                    all.ChamferSlantedMediumBoldPlate8
                ] as Array<ResourceId>;
            case 47: // Chamfer Slanted Medium Bold Line
                return [
                    all.ChamferSlantedMediumBoldLine0, all.ChamferSlantedMediumBoldLine5
                ] as Array<ResourceId>;
            case 48: // Chamfer Slanted Large Light Plate
                return [
                    all.ChamferSlantedLargeLightPlate0, all.ChamferSlantedLargeLightPlate2,
                    all.ChamferSlantedLargeLightPlate4, all.ChamferSlantedLargeLightPlate6,
                    all.ChamferSlantedLargeLightPlate8
                ] as Array<ResourceId>;
            case 49: // Chamfer Slanted Large Light Line
                return [
                    all.ChamferSlantedLargeLightLine0, all.ChamferSlantedLargeLightLine5
                ] as Array<ResourceId>;
            case 50: // Chamfer Slanted Large Regular Plate
                return [
                    all.ChamferSlantedLargeRegularPlate0, all.ChamferSlantedLargeRegularPlate2,
                    all.ChamferSlantedLargeRegularPlate4, all.ChamferSlantedLargeRegularPlate6,
                    all.ChamferSlantedLargeRegularPlate8
                ] as Array<ResourceId>;
            case 51: // Chamfer Slanted Large Regular Line
                return [
                    all.ChamferSlantedLargeRegularLine0, all.ChamferSlantedLargeRegularLine5
                ] as Array<ResourceId>;
            case 52: // Chamfer Slanted Large Bold Plate
                return [
                    all.ChamferSlantedLargeBoldPlate0, all.ChamferSlantedLargeBoldPlate2,
                    all.ChamferSlantedLargeBoldPlate4, all.ChamferSlantedLargeBoldPlate6,
                    all.ChamferSlantedLargeBoldPlate8
                ] as Array<ResourceId>;
            case 53: // Chamfer Slanted Large Bold Line
                return [
                    all.ChamferSlantedLargeBoldLine0, all.ChamferSlantedLargeBoldLine5
                ] as Array<ResourceId>;
            case 54: // Chamfer Upright Small Light Plate
                return [
                    all.ChamferUprightSmallLightPlate0, all.ChamferUprightSmallLightPlate2,
                    all.ChamferUprightSmallLightPlate4, all.ChamferUprightSmallLightPlate6,
                    all.ChamferUprightSmallLightPlate8
                ] as Array<ResourceId>;
            case 55: // Chamfer Upright Small Light Line
                return [
                    all.ChamferUprightSmallLightLine0, all.ChamferUprightSmallLightLine5
                ] as Array<ResourceId>;
            case 56: // Chamfer Upright Small Regular Plate
                return [
                    all.ChamferUprightSmallRegularPlate0, all.ChamferUprightSmallRegularPlate2,
                    all.ChamferUprightSmallRegularPlate4, all.ChamferUprightSmallRegularPlate6,
                    all.ChamferUprightSmallRegularPlate8
                ] as Array<ResourceId>;
            case 57: // Chamfer Upright Small Regular Line
                return [
                    all.ChamferUprightSmallRegularLine0, all.ChamferUprightSmallRegularLine5
                ] as Array<ResourceId>;
            case 58: // Chamfer Upright Small Bold Plate
                return [
                    all.ChamferUprightSmallBoldPlate0, all.ChamferUprightSmallBoldPlate2,
                    all.ChamferUprightSmallBoldPlate4, all.ChamferUprightSmallBoldPlate6,
                    all.ChamferUprightSmallBoldPlate8
                ] as Array<ResourceId>;
            case 59: // Chamfer Upright Small Bold Line
                return [
                    all.ChamferUprightSmallBoldLine0, all.ChamferUprightSmallBoldLine5
                ] as Array<ResourceId>;
            case 60: // Chamfer Upright Medium Light Plate
                return [
                    all.ChamferUprightMediumLightPlate0, all.ChamferUprightMediumLightPlate2,
                    all.ChamferUprightMediumLightPlate4, all.ChamferUprightMediumLightPlate6,
                    all.ChamferUprightMediumLightPlate8
                ] as Array<ResourceId>;
            case 61: // Chamfer Upright Medium Light Line
                return [
                    all.ChamferUprightMediumLightLine0, all.ChamferUprightMediumLightLine5
                ] as Array<ResourceId>;
            case 62: // Chamfer Upright Medium Regular Plate
                return [
                    all.ChamferUprightMediumRegularPlate0, all.ChamferUprightMediumRegularPlate2,
                    all.ChamferUprightMediumRegularPlate4, all.ChamferUprightMediumRegularPlate6,
                    all.ChamferUprightMediumRegularPlate8
                ] as Array<ResourceId>;
            case 63: // Chamfer Upright Medium Regular Line
                return [
                    all.ChamferUprightMediumRegularLine0, all.ChamferUprightMediumRegularLine5
                ] as Array<ResourceId>;
            case 64: // Chamfer Upright Medium Bold Plate
                return [
                    all.ChamferUprightMediumBoldPlate0, all.ChamferUprightMediumBoldPlate2,
                    all.ChamferUprightMediumBoldPlate4, all.ChamferUprightMediumBoldPlate6,
                    all.ChamferUprightMediumBoldPlate8
                ] as Array<ResourceId>;
            case 65: // Chamfer Upright Medium Bold Line
                return [
                    all.ChamferUprightMediumBoldLine0, all.ChamferUprightMediumBoldLine5
                ] as Array<ResourceId>;
            case 66: // Chamfer Upright Large Light Plate
                return [
                    all.ChamferUprightLargeLightPlate0, all.ChamferUprightLargeLightPlate2,
                    all.ChamferUprightLargeLightPlate4, all.ChamferUprightLargeLightPlate6,
                    all.ChamferUprightLargeLightPlate8
                ] as Array<ResourceId>;
            case 67: // Chamfer Upright Large Light Line
                return [
                    all.ChamferUprightLargeLightLine0, all.ChamferUprightLargeLightLine5
                ] as Array<ResourceId>;
            case 68: // Chamfer Upright Large Regular Plate
                return [
                    all.ChamferUprightLargeRegularPlate0, all.ChamferUprightLargeRegularPlate2,
                    all.ChamferUprightLargeRegularPlate4, all.ChamferUprightLargeRegularPlate6,
                    all.ChamferUprightLargeRegularPlate8
                ] as Array<ResourceId>;
            case 69: // Chamfer Upright Large Regular Line
                return [
                    all.ChamferUprightLargeRegularLine0, all.ChamferUprightLargeRegularLine5
                ] as Array<ResourceId>;
            case 70: // Chamfer Upright Large Bold Plate
                return [
                    all.ChamferUprightLargeBoldPlate0, all.ChamferUprightLargeBoldPlate2,
                    all.ChamferUprightLargeBoldPlate4, all.ChamferUprightLargeBoldPlate6,
                    all.ChamferUprightLargeBoldPlate8
                ] as Array<ResourceId>;
            case 71: // Chamfer Upright Large Bold Line
                return [
                    all.ChamferUprightLargeBoldLine0, all.ChamferUprightLargeBoldLine5
                ] as Array<ResourceId>;
            case 72: // Pixel Slanted Small Light Plate
                return [
                    all.PixelSlantedSmallLightPlate0, all.PixelSlantedSmallLightPlate2,
                    all.PixelSlantedSmallLightPlate4, all.PixelSlantedSmallLightPlate6,
                    all.PixelSlantedSmallLightPlate8
                ] as Array<ResourceId>;
            case 73: // Pixel Slanted Small Light Line
                return [
                    all.PixelSlantedSmallLightLine0, all.PixelSlantedSmallLightLine5
                ] as Array<ResourceId>;
            case 74: // Pixel Slanted Small Regular Plate
                return [
                    all.PixelSlantedSmallRegularPlate0, all.PixelSlantedSmallRegularPlate2,
                    all.PixelSlantedSmallRegularPlate4, all.PixelSlantedSmallRegularPlate6,
                    all.PixelSlantedSmallRegularPlate8
                ] as Array<ResourceId>;
            case 75: // Pixel Slanted Small Regular Line
                return [
                    all.PixelSlantedSmallRegularLine0, all.PixelSlantedSmallRegularLine5
                ] as Array<ResourceId>;
            case 76: // Pixel Slanted Small Bold Plate
                return [
                    all.PixelSlantedSmallBoldPlate0, all.PixelSlantedSmallBoldPlate2,
                    all.PixelSlantedSmallBoldPlate4, all.PixelSlantedSmallBoldPlate6,
                    all.PixelSlantedSmallBoldPlate8
                ] as Array<ResourceId>;
            case 77: // Pixel Slanted Small Bold Line
                return [
                    all.PixelSlantedSmallBoldLine0, all.PixelSlantedSmallBoldLine5
                ] as Array<ResourceId>;
            case 78: // Pixel Slanted Medium Light Plate
                return [
                    all.PixelSlantedMediumLightPlate0, all.PixelSlantedMediumLightPlate2,
                    all.PixelSlantedMediumLightPlate4, all.PixelSlantedMediumLightPlate6,
                    all.PixelSlantedMediumLightPlate8
                ] as Array<ResourceId>;
            case 79: // Pixel Slanted Medium Light Line
                return [
                    all.PixelSlantedMediumLightLine0, all.PixelSlantedMediumLightLine5
                ] as Array<ResourceId>;
            case 80: // Pixel Slanted Medium Regular Plate
                return [
                    all.PixelSlantedMediumRegularPlate0, all.PixelSlantedMediumRegularPlate2,
                    all.PixelSlantedMediumRegularPlate4, all.PixelSlantedMediumRegularPlate6,
                    all.PixelSlantedMediumRegularPlate8
                ] as Array<ResourceId>;
            case 81: // Pixel Slanted Medium Regular Line
                return [
                    all.PixelSlantedMediumRegularLine0, all.PixelSlantedMediumRegularLine5
                ] as Array<ResourceId>;
            case 82: // Pixel Slanted Medium Bold Plate
                return [
                    all.PixelSlantedMediumBoldPlate0, all.PixelSlantedMediumBoldPlate2,
                    all.PixelSlantedMediumBoldPlate4, all.PixelSlantedMediumBoldPlate6,
                    all.PixelSlantedMediumBoldPlate8
                ] as Array<ResourceId>;
            case 83: // Pixel Slanted Medium Bold Line
                return [
                    all.PixelSlantedMediumBoldLine0, all.PixelSlantedMediumBoldLine5
                ] as Array<ResourceId>;
            case 84: // Pixel Slanted Large Light Plate
                return [
                    all.PixelSlantedLargeLightPlate0, all.PixelSlantedLargeLightPlate2,
                    all.PixelSlantedLargeLightPlate4, all.PixelSlantedLargeLightPlate6,
                    all.PixelSlantedLargeLightPlate8
                ] as Array<ResourceId>;
            case 85: // Pixel Slanted Large Light Line
                return [
                    all.PixelSlantedLargeLightLine0, all.PixelSlantedLargeLightLine5
                ] as Array<ResourceId>;
            case 86: // Pixel Slanted Large Regular Plate
                return [
                    all.PixelSlantedLargeRegularPlate0, all.PixelSlantedLargeRegularPlate2,
                    all.PixelSlantedLargeRegularPlate4, all.PixelSlantedLargeRegularPlate6,
                    all.PixelSlantedLargeRegularPlate8
                ] as Array<ResourceId>;
            case 87: // Pixel Slanted Large Regular Line
                return [
                    all.PixelSlantedLargeRegularLine0, all.PixelSlantedLargeRegularLine5
                ] as Array<ResourceId>;
            case 88: // Pixel Slanted Large Bold Plate
                return [
                    all.PixelSlantedLargeBoldPlate0, all.PixelSlantedLargeBoldPlate2,
                    all.PixelSlantedLargeBoldPlate4, all.PixelSlantedLargeBoldPlate6,
                    all.PixelSlantedLargeBoldPlate8
                ] as Array<ResourceId>;
            case 89: // Pixel Slanted Large Bold Line
                return [
                    all.PixelSlantedLargeBoldLine0, all.PixelSlantedLargeBoldLine5
                ] as Array<ResourceId>;
            case 90: // Pixel Upright Small Light Plate
                return [
                    all.PixelUprightSmallLightPlate0, all.PixelUprightSmallLightPlate2,
                    all.PixelUprightSmallLightPlate4, all.PixelUprightSmallLightPlate6,
                    all.PixelUprightSmallLightPlate8
                ] as Array<ResourceId>;
            case 91: // Pixel Upright Small Light Line
                return [
                    all.PixelUprightSmallLightLine0, all.PixelUprightSmallLightLine5
                ] as Array<ResourceId>;
            case 92: // Pixel Upright Small Regular Plate
                return [
                    all.PixelUprightSmallRegularPlate0, all.PixelUprightSmallRegularPlate2,
                    all.PixelUprightSmallRegularPlate4, all.PixelUprightSmallRegularPlate6,
                    all.PixelUprightSmallRegularPlate8
                ] as Array<ResourceId>;
            case 93: // Pixel Upright Small Regular Line
                return [
                    all.PixelUprightSmallRegularLine0, all.PixelUprightSmallRegularLine5
                ] as Array<ResourceId>;
            case 94: // Pixel Upright Small Bold Plate
                return [
                    all.PixelUprightSmallBoldPlate0, all.PixelUprightSmallBoldPlate2,
                    all.PixelUprightSmallBoldPlate4, all.PixelUprightSmallBoldPlate6,
                    all.PixelUprightSmallBoldPlate8
                ] as Array<ResourceId>;
            case 95: // Pixel Upright Small Bold Line
                return [
                    all.PixelUprightSmallBoldLine0, all.PixelUprightSmallBoldLine5
                ] as Array<ResourceId>;
            case 96: // Pixel Upright Medium Light Plate
                return [
                    all.PixelUprightMediumLightPlate0, all.PixelUprightMediumLightPlate2,
                    all.PixelUprightMediumLightPlate4, all.PixelUprightMediumLightPlate6,
                    all.PixelUprightMediumLightPlate8
                ] as Array<ResourceId>;
            case 97: // Pixel Upright Medium Light Line
                return [
                    all.PixelUprightMediumLightLine0, all.PixelUprightMediumLightLine5
                ] as Array<ResourceId>;
            case 98: // Pixel Upright Medium Regular Plate
                return [
                    all.PixelUprightMediumRegularPlate0, all.PixelUprightMediumRegularPlate2,
                    all.PixelUprightMediumRegularPlate4, all.PixelUprightMediumRegularPlate6,
                    all.PixelUprightMediumRegularPlate8
                ] as Array<ResourceId>;
            case 99: // Pixel Upright Medium Regular Line
                return [
                    all.PixelUprightMediumRegularLine0, all.PixelUprightMediumRegularLine5
                ] as Array<ResourceId>;
            case 100: // Pixel Upright Medium Bold Plate
                return [
                    all.PixelUprightMediumBoldPlate0, all.PixelUprightMediumBoldPlate2,
                    all.PixelUprightMediumBoldPlate4, all.PixelUprightMediumBoldPlate6,
                    all.PixelUprightMediumBoldPlate8
                ] as Array<ResourceId>;
            case 101: // Pixel Upright Medium Bold Line
                return [
                    all.PixelUprightMediumBoldLine0, all.PixelUprightMediumBoldLine5
                ] as Array<ResourceId>;
            case 102: // Pixel Upright Large Light Plate
                return [
                    all.PixelUprightLargeLightPlate0, all.PixelUprightLargeLightPlate2,
                    all.PixelUprightLargeLightPlate4, all.PixelUprightLargeLightPlate6,
                    all.PixelUprightLargeLightPlate8
                ] as Array<ResourceId>;
            case 103: // Pixel Upright Large Light Line
                return [
                    all.PixelUprightLargeLightLine0, all.PixelUprightLargeLightLine5
                ] as Array<ResourceId>;
            case 104: // Pixel Upright Large Regular Plate
                return [
                    all.PixelUprightLargeRegularPlate0, all.PixelUprightLargeRegularPlate2,
                    all.PixelUprightLargeRegularPlate4, all.PixelUprightLargeRegularPlate6,
                    all.PixelUprightLargeRegularPlate8
                ] as Array<ResourceId>;
            case 105: // Pixel Upright Large Regular Line
                return [
                    all.PixelUprightLargeRegularLine0, all.PixelUprightLargeRegularLine5
                ] as Array<ResourceId>;
            case 106: // Pixel Upright Large Bold Plate
                return [
                    all.PixelUprightLargeBoldPlate0, all.PixelUprightLargeBoldPlate2,
                    all.PixelUprightLargeBoldPlate4, all.PixelUprightLargeBoldPlate6,
                    all.PixelUprightLargeBoldPlate8
                ] as Array<ResourceId>;
            case 107: // Pixel Upright Large Bold Line
                return [
                    all.PixelUprightLargeBoldLine0, all.PixelUprightLargeBoldLine5
                ] as Array<ResourceId>;
            case 108: // Inline Slanted Small Light Plate
                return [
                    all.InlineSlantedSmallLightPlate0, all.InlineSlantedSmallLightPlate2,
                    all.InlineSlantedSmallLightPlate4, all.InlineSlantedSmallLightPlate6,
                    all.InlineSlantedSmallLightPlate8
                ] as Array<ResourceId>;
            case 109: // Inline Slanted Small Light Line
                return [
                    all.InlineSlantedSmallLightLine0, all.InlineSlantedSmallLightLine5
                ] as Array<ResourceId>;
            case 110: // Inline Slanted Small Regular Plate
                return [
                    all.InlineSlantedSmallRegularPlate0, all.InlineSlantedSmallRegularPlate2,
                    all.InlineSlantedSmallRegularPlate4, all.InlineSlantedSmallRegularPlate6,
                    all.InlineSlantedSmallRegularPlate8
                ] as Array<ResourceId>;
            case 111: // Inline Slanted Small Regular Line
                return [
                    all.InlineSlantedSmallRegularLine0, all.InlineSlantedSmallRegularLine5
                ] as Array<ResourceId>;
            case 112: // Inline Slanted Small Bold Plate
                return [
                    all.InlineSlantedSmallBoldPlate0, all.InlineSlantedSmallBoldPlate2,
                    all.InlineSlantedSmallBoldPlate4, all.InlineSlantedSmallBoldPlate6,
                    all.InlineSlantedSmallBoldPlate8
                ] as Array<ResourceId>;
            case 113: // Inline Slanted Small Bold Line
                return [
                    all.InlineSlantedSmallBoldLine0, all.InlineSlantedSmallBoldLine5
                ] as Array<ResourceId>;
            case 114: // Inline Slanted Medium Light Plate
                return [
                    all.InlineSlantedMediumLightPlate0, all.InlineSlantedMediumLightPlate2,
                    all.InlineSlantedMediumLightPlate4, all.InlineSlantedMediumLightPlate6,
                    all.InlineSlantedMediumLightPlate8
                ] as Array<ResourceId>;
            case 115: // Inline Slanted Medium Light Line
                return [
                    all.InlineSlantedMediumLightLine0, all.InlineSlantedMediumLightLine5
                ] as Array<ResourceId>;
            case 116: // Inline Slanted Medium Regular Plate
                return [
                    all.InlineSlantedMediumRegularPlate0, all.InlineSlantedMediumRegularPlate2,
                    all.InlineSlantedMediumRegularPlate4, all.InlineSlantedMediumRegularPlate6,
                    all.InlineSlantedMediumRegularPlate8
                ] as Array<ResourceId>;
            case 117: // Inline Slanted Medium Regular Line
                return [
                    all.InlineSlantedMediumRegularLine0, all.InlineSlantedMediumRegularLine5
                ] as Array<ResourceId>;
            case 118: // Inline Slanted Medium Bold Plate
                return [
                    all.InlineSlantedMediumBoldPlate0, all.InlineSlantedMediumBoldPlate2,
                    all.InlineSlantedMediumBoldPlate4, all.InlineSlantedMediumBoldPlate6,
                    all.InlineSlantedMediumBoldPlate8
                ] as Array<ResourceId>;
            case 119: // Inline Slanted Medium Bold Line
                return [
                    all.InlineSlantedMediumBoldLine0, all.InlineSlantedMediumBoldLine5
                ] as Array<ResourceId>;
            case 120: // Inline Slanted Large Light Plate
                return [
                    all.InlineSlantedLargeLightPlate0, all.InlineSlantedLargeLightPlate2,
                    all.InlineSlantedLargeLightPlate4, all.InlineSlantedLargeLightPlate6,
                    all.InlineSlantedLargeLightPlate8
                ] as Array<ResourceId>;
            case 121: // Inline Slanted Large Light Line
                return [
                    all.InlineSlantedLargeLightLine0, all.InlineSlantedLargeLightLine5
                ] as Array<ResourceId>;
            case 122: // Inline Slanted Large Regular Plate
                return [
                    all.InlineSlantedLargeRegularPlate0, all.InlineSlantedLargeRegularPlate2,
                    all.InlineSlantedLargeRegularPlate4, all.InlineSlantedLargeRegularPlate6,
                    all.InlineSlantedLargeRegularPlate8
                ] as Array<ResourceId>;
            case 123: // Inline Slanted Large Regular Line
                return [
                    all.InlineSlantedLargeRegularLine0, all.InlineSlantedLargeRegularLine5
                ] as Array<ResourceId>;
            case 124: // Inline Slanted Large Bold Plate
                return [
                    all.InlineSlantedLargeBoldPlate0, all.InlineSlantedLargeBoldPlate2,
                    all.InlineSlantedLargeBoldPlate4, all.InlineSlantedLargeBoldPlate6,
                    all.InlineSlantedLargeBoldPlate8
                ] as Array<ResourceId>;
            case 125: // Inline Slanted Large Bold Line
                return [
                    all.InlineSlantedLargeBoldLine0, all.InlineSlantedLargeBoldLine5
                ] as Array<ResourceId>;
            case 126: // Inline Upright Small Light Plate
                return [
                    all.InlineUprightSmallLightPlate0, all.InlineUprightSmallLightPlate2,
                    all.InlineUprightSmallLightPlate4, all.InlineUprightSmallLightPlate6,
                    all.InlineUprightSmallLightPlate8
                ] as Array<ResourceId>;
            case 127: // Inline Upright Small Light Line
                return [
                    all.InlineUprightSmallLightLine0, all.InlineUprightSmallLightLine5
                ] as Array<ResourceId>;
            case 128: // Inline Upright Small Regular Plate
                return [
                    all.InlineUprightSmallRegularPlate0, all.InlineUprightSmallRegularPlate2,
                    all.InlineUprightSmallRegularPlate4, all.InlineUprightSmallRegularPlate6,
                    all.InlineUprightSmallRegularPlate8
                ] as Array<ResourceId>;
            case 129: // Inline Upright Small Regular Line
                return [
                    all.InlineUprightSmallRegularLine0, all.InlineUprightSmallRegularLine5
                ] as Array<ResourceId>;
            case 130: // Inline Upright Small Bold Plate
                return [
                    all.InlineUprightSmallBoldPlate0, all.InlineUprightSmallBoldPlate2,
                    all.InlineUprightSmallBoldPlate4, all.InlineUprightSmallBoldPlate6,
                    all.InlineUprightSmallBoldPlate8
                ] as Array<ResourceId>;
            case 131: // Inline Upright Small Bold Line
                return [
                    all.InlineUprightSmallBoldLine0, all.InlineUprightSmallBoldLine5
                ] as Array<ResourceId>;
            case 132: // Inline Upright Medium Light Plate
                return [
                    all.InlineUprightMediumLightPlate0, all.InlineUprightMediumLightPlate2,
                    all.InlineUprightMediumLightPlate4, all.InlineUprightMediumLightPlate6,
                    all.InlineUprightMediumLightPlate8
                ] as Array<ResourceId>;
            case 133: // Inline Upright Medium Light Line
                return [
                    all.InlineUprightMediumLightLine0, all.InlineUprightMediumLightLine5
                ] as Array<ResourceId>;
            case 134: // Inline Upright Medium Regular Plate
                return [
                    all.InlineUprightMediumRegularPlate0, all.InlineUprightMediumRegularPlate2,
                    all.InlineUprightMediumRegularPlate4, all.InlineUprightMediumRegularPlate6,
                    all.InlineUprightMediumRegularPlate8
                ] as Array<ResourceId>;
            case 135: // Inline Upright Medium Regular Line
                return [
                    all.InlineUprightMediumRegularLine0, all.InlineUprightMediumRegularLine5
                ] as Array<ResourceId>;
            case 136: // Inline Upright Medium Bold Plate
                return [
                    all.InlineUprightMediumBoldPlate0, all.InlineUprightMediumBoldPlate2,
                    all.InlineUprightMediumBoldPlate4, all.InlineUprightMediumBoldPlate6,
                    all.InlineUprightMediumBoldPlate8
                ] as Array<ResourceId>;
            case 137: // Inline Upright Medium Bold Line
                return [
                    all.InlineUprightMediumBoldLine0, all.InlineUprightMediumBoldLine5
                ] as Array<ResourceId>;
            case 138: // Inline Upright Large Light Plate
                return [
                    all.InlineUprightLargeLightPlate0, all.InlineUprightLargeLightPlate2,
                    all.InlineUprightLargeLightPlate4, all.InlineUprightLargeLightPlate6,
                    all.InlineUprightLargeLightPlate8
                ] as Array<ResourceId>;
            case 139: // Inline Upright Large Light Line
                return [
                    all.InlineUprightLargeLightLine0, all.InlineUprightLargeLightLine5
                ] as Array<ResourceId>;
            case 140: // Inline Upright Large Regular Plate
                return [
                    all.InlineUprightLargeRegularPlate0, all.InlineUprightLargeRegularPlate2,
                    all.InlineUprightLargeRegularPlate4, all.InlineUprightLargeRegularPlate6,
                    all.InlineUprightLargeRegularPlate8
                ] as Array<ResourceId>;
            case 141: // Inline Upright Large Regular Line
                return [
                    all.InlineUprightLargeRegularLine0, all.InlineUprightLargeRegularLine5
                ] as Array<ResourceId>;
            case 142: // Inline Upright Large Bold Plate
                return [
                    all.InlineUprightLargeBoldPlate0, all.InlineUprightLargeBoldPlate2,
                    all.InlineUprightLargeBoldPlate4, all.InlineUprightLargeBoldPlate6,
                    all.InlineUprightLargeBoldPlate8
                ] as Array<ResourceId>;
            case 143: // Inline Upright Large Bold Line
                return [
                    all.InlineUprightLargeBoldLine0, all.InlineUprightLargeBoldLine5
                ] as Array<ResourceId>;
            case 144: // Shadow Slanted Small Light Plate
                return [
                    all.ShadowSlantedSmallLightPlate0, all.ShadowSlantedSmallLightPlate2,
                    all.ShadowSlantedSmallLightPlate4, all.ShadowSlantedSmallLightPlate6,
                    all.ShadowSlantedSmallLightPlate8
                ] as Array<ResourceId>;
            case 145: // Shadow Slanted Small Light Line
                return [
                    all.ShadowSlantedSmallLightLine0, all.ShadowSlantedSmallLightLine5
                ] as Array<ResourceId>;
            case 146: // Shadow Slanted Small Regular Plate
                return [
                    all.ShadowSlantedSmallRegularPlate0, all.ShadowSlantedSmallRegularPlate2,
                    all.ShadowSlantedSmallRegularPlate4, all.ShadowSlantedSmallRegularPlate6,
                    all.ShadowSlantedSmallRegularPlate8
                ] as Array<ResourceId>;
            case 147: // Shadow Slanted Small Regular Line
                return [
                    all.ShadowSlantedSmallRegularLine0, all.ShadowSlantedSmallRegularLine5
                ] as Array<ResourceId>;
            case 148: // Shadow Slanted Small Bold Plate
                return [
                    all.ShadowSlantedSmallBoldPlate0, all.ShadowSlantedSmallBoldPlate2,
                    all.ShadowSlantedSmallBoldPlate4, all.ShadowSlantedSmallBoldPlate6,
                    all.ShadowSlantedSmallBoldPlate8
                ] as Array<ResourceId>;
            case 149: // Shadow Slanted Small Bold Line
                return [
                    all.ShadowSlantedSmallBoldLine0, all.ShadowSlantedSmallBoldLine5
                ] as Array<ResourceId>;
            case 150: // Shadow Slanted Medium Light Plate
                return [
                    all.ShadowSlantedMediumLightPlate0, all.ShadowSlantedMediumLightPlate2,
                    all.ShadowSlantedMediumLightPlate4, all.ShadowSlantedMediumLightPlate6,
                    all.ShadowSlantedMediumLightPlate8
                ] as Array<ResourceId>;
            case 151: // Shadow Slanted Medium Light Line
                return [
                    all.ShadowSlantedMediumLightLine0, all.ShadowSlantedMediumLightLine5
                ] as Array<ResourceId>;
            case 152: // Shadow Slanted Medium Regular Plate
                return [
                    all.ShadowSlantedMediumRegularPlate0, all.ShadowSlantedMediumRegularPlate2,
                    all.ShadowSlantedMediumRegularPlate4, all.ShadowSlantedMediumRegularPlate6,
                    all.ShadowSlantedMediumRegularPlate8
                ] as Array<ResourceId>;
            case 153: // Shadow Slanted Medium Regular Line
                return [
                    all.ShadowSlantedMediumRegularLine0, all.ShadowSlantedMediumRegularLine5
                ] as Array<ResourceId>;
            case 154: // Shadow Slanted Medium Bold Plate
                return [
                    all.ShadowSlantedMediumBoldPlate0, all.ShadowSlantedMediumBoldPlate2,
                    all.ShadowSlantedMediumBoldPlate4, all.ShadowSlantedMediumBoldPlate6,
                    all.ShadowSlantedMediumBoldPlate8
                ] as Array<ResourceId>;
            case 155: // Shadow Slanted Medium Bold Line
                return [
                    all.ShadowSlantedMediumBoldLine0, all.ShadowSlantedMediumBoldLine5
                ] as Array<ResourceId>;
            case 156: // Shadow Slanted Large Light Plate
                return [
                    all.ShadowSlantedLargeLightPlate0, all.ShadowSlantedLargeLightPlate2,
                    all.ShadowSlantedLargeLightPlate4, all.ShadowSlantedLargeLightPlate6,
                    all.ShadowSlantedLargeLightPlate8
                ] as Array<ResourceId>;
            case 157: // Shadow Slanted Large Light Line
                return [
                    all.ShadowSlantedLargeLightLine0, all.ShadowSlantedLargeLightLine5
                ] as Array<ResourceId>;
            case 158: // Shadow Slanted Large Regular Plate
                return [
                    all.ShadowSlantedLargeRegularPlate0, all.ShadowSlantedLargeRegularPlate2,
                    all.ShadowSlantedLargeRegularPlate4, all.ShadowSlantedLargeRegularPlate6,
                    all.ShadowSlantedLargeRegularPlate8
                ] as Array<ResourceId>;
            case 159: // Shadow Slanted Large Regular Line
                return [
                    all.ShadowSlantedLargeRegularLine0, all.ShadowSlantedLargeRegularLine5
                ] as Array<ResourceId>;
            case 160: // Shadow Slanted Large Bold Plate
                return [
                    all.ShadowSlantedLargeBoldPlate0, all.ShadowSlantedLargeBoldPlate2,
                    all.ShadowSlantedLargeBoldPlate4, all.ShadowSlantedLargeBoldPlate6,
                    all.ShadowSlantedLargeBoldPlate8
                ] as Array<ResourceId>;
            case 161: // Shadow Slanted Large Bold Line
                return [
                    all.ShadowSlantedLargeBoldLine0, all.ShadowSlantedLargeBoldLine5
                ] as Array<ResourceId>;
            case 162: // Shadow Upright Small Light Plate
                return [
                    all.ShadowUprightSmallLightPlate0, all.ShadowUprightSmallLightPlate2,
                    all.ShadowUprightSmallLightPlate4, all.ShadowUprightSmallLightPlate6,
                    all.ShadowUprightSmallLightPlate8
                ] as Array<ResourceId>;
            case 163: // Shadow Upright Small Light Line
                return [
                    all.ShadowUprightSmallLightLine0, all.ShadowUprightSmallLightLine5
                ] as Array<ResourceId>;
            case 164: // Shadow Upright Small Regular Plate
                return [
                    all.ShadowUprightSmallRegularPlate0, all.ShadowUprightSmallRegularPlate2,
                    all.ShadowUprightSmallRegularPlate4, all.ShadowUprightSmallRegularPlate6,
                    all.ShadowUprightSmallRegularPlate8
                ] as Array<ResourceId>;
            case 165: // Shadow Upright Small Regular Line
                return [
                    all.ShadowUprightSmallRegularLine0, all.ShadowUprightSmallRegularLine5
                ] as Array<ResourceId>;
            case 166: // Shadow Upright Small Bold Plate
                return [
                    all.ShadowUprightSmallBoldPlate0, all.ShadowUprightSmallBoldPlate2,
                    all.ShadowUprightSmallBoldPlate4, all.ShadowUprightSmallBoldPlate6,
                    all.ShadowUprightSmallBoldPlate8
                ] as Array<ResourceId>;
            case 167: // Shadow Upright Small Bold Line
                return [
                    all.ShadowUprightSmallBoldLine0, all.ShadowUprightSmallBoldLine5
                ] as Array<ResourceId>;
            case 168: // Shadow Upright Medium Light Plate
                return [
                    all.ShadowUprightMediumLightPlate0, all.ShadowUprightMediumLightPlate2,
                    all.ShadowUprightMediumLightPlate4, all.ShadowUprightMediumLightPlate6,
                    all.ShadowUprightMediumLightPlate8
                ] as Array<ResourceId>;
            case 169: // Shadow Upright Medium Light Line
                return [
                    all.ShadowUprightMediumLightLine0, all.ShadowUprightMediumLightLine5
                ] as Array<ResourceId>;
            case 170: // Shadow Upright Medium Regular Plate
                return [
                    all.ShadowUprightMediumRegularPlate0, all.ShadowUprightMediumRegularPlate2,
                    all.ShadowUprightMediumRegularPlate4, all.ShadowUprightMediumRegularPlate6,
                    all.ShadowUprightMediumRegularPlate8
                ] as Array<ResourceId>;
            case 171: // Shadow Upright Medium Regular Line
                return [
                    all.ShadowUprightMediumRegularLine0, all.ShadowUprightMediumRegularLine5
                ] as Array<ResourceId>;
            case 172: // Shadow Upright Medium Bold Plate
                return [
                    all.ShadowUprightMediumBoldPlate0, all.ShadowUprightMediumBoldPlate2,
                    all.ShadowUprightMediumBoldPlate4, all.ShadowUprightMediumBoldPlate6,
                    all.ShadowUprightMediumBoldPlate8
                ] as Array<ResourceId>;
            case 173: // Shadow Upright Medium Bold Line
                return [
                    all.ShadowUprightMediumBoldLine0, all.ShadowUprightMediumBoldLine5
                ] as Array<ResourceId>;
            case 174: // Shadow Upright Large Light Plate
                return [
                    all.ShadowUprightLargeLightPlate0, all.ShadowUprightLargeLightPlate2,
                    all.ShadowUprightLargeLightPlate4, all.ShadowUprightLargeLightPlate6,
                    all.ShadowUprightLargeLightPlate8
                ] as Array<ResourceId>;
            case 175: // Shadow Upright Large Light Line
                return [
                    all.ShadowUprightLargeLightLine0, all.ShadowUprightLargeLightLine5
                ] as Array<ResourceId>;
            case 176: // Shadow Upright Large Regular Plate
                return [
                    all.ShadowUprightLargeRegularPlate0, all.ShadowUprightLargeRegularPlate2,
                    all.ShadowUprightLargeRegularPlate4, all.ShadowUprightLargeRegularPlate6,
                    all.ShadowUprightLargeRegularPlate8
                ] as Array<ResourceId>;
            case 177: // Shadow Upright Large Regular Line
                return [
                    all.ShadowUprightLargeRegularLine0, all.ShadowUprightLargeRegularLine5
                ] as Array<ResourceId>;
            case 178: // Shadow Upright Large Bold Plate
                return [
                    all.ShadowUprightLargeBoldPlate0, all.ShadowUprightLargeBoldPlate2,
                    all.ShadowUprightLargeBoldPlate4, all.ShadowUprightLargeBoldPlate6,
                    all.ShadowUprightLargeBoldPlate8
                ] as Array<ResourceId>;
            case 179: // Shadow Upright Large Bold Line
                return [
                    all.ShadowUprightLargeBoldLine0, all.ShadowUprightLargeBoldLine5
                ] as Array<ResourceId>;
            case 180: // Halftone Slanted Small Light Plate
                return [
                    all.HalftoneSlantedSmallLightPlate0, all.HalftoneSlantedSmallLightPlate2,
                    all.HalftoneSlantedSmallLightPlate4, all.HalftoneSlantedSmallLightPlate6,
                    all.HalftoneSlantedSmallLightPlate8
                ] as Array<ResourceId>;
            case 181: // Halftone Slanted Small Light Line
                return [
                    all.HalftoneSlantedSmallLightLine0, all.HalftoneSlantedSmallLightLine5
                ] as Array<ResourceId>;
            case 182: // Halftone Slanted Small Regular Plate
                return [
                    all.HalftoneSlantedSmallRegularPlate0, all.HalftoneSlantedSmallRegularPlate2,
                    all.HalftoneSlantedSmallRegularPlate4, all.HalftoneSlantedSmallRegularPlate6,
                    all.HalftoneSlantedSmallRegularPlate8
                ] as Array<ResourceId>;
            case 183: // Halftone Slanted Small Regular Line
                return [
                    all.HalftoneSlantedSmallRegularLine0, all.HalftoneSlantedSmallRegularLine5
                ] as Array<ResourceId>;
            case 184: // Halftone Slanted Small Bold Plate
                return [
                    all.HalftoneSlantedSmallBoldPlate0, all.HalftoneSlantedSmallBoldPlate2,
                    all.HalftoneSlantedSmallBoldPlate4, all.HalftoneSlantedSmallBoldPlate6,
                    all.HalftoneSlantedSmallBoldPlate8
                ] as Array<ResourceId>;
            case 185: // Halftone Slanted Small Bold Line
                return [
                    all.HalftoneSlantedSmallBoldLine0, all.HalftoneSlantedSmallBoldLine5
                ] as Array<ResourceId>;
            case 186: // Halftone Slanted Medium Light Plate
                return [
                    all.HalftoneSlantedMediumLightPlate0, all.HalftoneSlantedMediumLightPlate2,
                    all.HalftoneSlantedMediumLightPlate4, all.HalftoneSlantedMediumLightPlate6,
                    all.HalftoneSlantedMediumLightPlate8
                ] as Array<ResourceId>;
            case 187: // Halftone Slanted Medium Light Line
                return [
                    all.HalftoneSlantedMediumLightLine0, all.HalftoneSlantedMediumLightLine5
                ] as Array<ResourceId>;
            case 188: // Halftone Slanted Medium Regular Plate
                return [
                    all.HalftoneSlantedMediumRegularPlate0, all.HalftoneSlantedMediumRegularPlate2,
                    all.HalftoneSlantedMediumRegularPlate4, all.HalftoneSlantedMediumRegularPlate6,
                    all.HalftoneSlantedMediumRegularPlate8
                ] as Array<ResourceId>;
            case 189: // Halftone Slanted Medium Regular Line
                return [
                    all.HalftoneSlantedMediumRegularLine0, all.HalftoneSlantedMediumRegularLine5
                ] as Array<ResourceId>;
            case 190: // Halftone Slanted Medium Bold Plate
                return [
                    all.HalftoneSlantedMediumBoldPlate0, all.HalftoneSlantedMediumBoldPlate2,
                    all.HalftoneSlantedMediumBoldPlate4, all.HalftoneSlantedMediumBoldPlate6,
                    all.HalftoneSlantedMediumBoldPlate8
                ] as Array<ResourceId>;
            case 191: // Halftone Slanted Medium Bold Line
                return [
                    all.HalftoneSlantedMediumBoldLine0, all.HalftoneSlantedMediumBoldLine5
                ] as Array<ResourceId>;
            case 192: // Halftone Slanted Large Light Plate
                return [
                    all.HalftoneSlantedLargeLightPlate0, all.HalftoneSlantedLargeLightPlate2,
                    all.HalftoneSlantedLargeLightPlate4, all.HalftoneSlantedLargeLightPlate6,
                    all.HalftoneSlantedLargeLightPlate8
                ] as Array<ResourceId>;
            case 193: // Halftone Slanted Large Light Line
                return [
                    all.HalftoneSlantedLargeLightLine0, all.HalftoneSlantedLargeLightLine5
                ] as Array<ResourceId>;
            case 194: // Halftone Slanted Large Regular Plate
                return [
                    all.HalftoneSlantedLargeRegularPlate0, all.HalftoneSlantedLargeRegularPlate2,
                    all.HalftoneSlantedLargeRegularPlate4, all.HalftoneSlantedLargeRegularPlate6,
                    all.HalftoneSlantedLargeRegularPlate8
                ] as Array<ResourceId>;
            case 195: // Halftone Slanted Large Regular Line
                return [
                    all.HalftoneSlantedLargeRegularLine0, all.HalftoneSlantedLargeRegularLine5
                ] as Array<ResourceId>;
            case 196: // Halftone Slanted Large Bold Plate
                return [
                    all.HalftoneSlantedLargeBoldPlate0, all.HalftoneSlantedLargeBoldPlate2,
                    all.HalftoneSlantedLargeBoldPlate4, all.HalftoneSlantedLargeBoldPlate6,
                    all.HalftoneSlantedLargeBoldPlate8
                ] as Array<ResourceId>;
            case 197: // Halftone Slanted Large Bold Line
                return [
                    all.HalftoneSlantedLargeBoldLine0, all.HalftoneSlantedLargeBoldLine5
                ] as Array<ResourceId>;
            case 198: // Halftone Upright Small Light Plate
                return [
                    all.HalftoneUprightSmallLightPlate0, all.HalftoneUprightSmallLightPlate2,
                    all.HalftoneUprightSmallLightPlate4, all.HalftoneUprightSmallLightPlate6,
                    all.HalftoneUprightSmallLightPlate8
                ] as Array<ResourceId>;
            case 199: // Halftone Upright Small Light Line
                return [
                    all.HalftoneUprightSmallLightLine0, all.HalftoneUprightSmallLightLine5
                ] as Array<ResourceId>;
            case 200: // Halftone Upright Small Regular Plate
                return [
                    all.HalftoneUprightSmallRegularPlate0, all.HalftoneUprightSmallRegularPlate2,
                    all.HalftoneUprightSmallRegularPlate4, all.HalftoneUprightSmallRegularPlate6,
                    all.HalftoneUprightSmallRegularPlate8
                ] as Array<ResourceId>;
            case 201: // Halftone Upright Small Regular Line
                return [
                    all.HalftoneUprightSmallRegularLine0, all.HalftoneUprightSmallRegularLine5
                ] as Array<ResourceId>;
            case 202: // Halftone Upright Small Bold Plate
                return [
                    all.HalftoneUprightSmallBoldPlate0, all.HalftoneUprightSmallBoldPlate2,
                    all.HalftoneUprightSmallBoldPlate4, all.HalftoneUprightSmallBoldPlate6,
                    all.HalftoneUprightSmallBoldPlate8
                ] as Array<ResourceId>;
            case 203: // Halftone Upright Small Bold Line
                return [
                    all.HalftoneUprightSmallBoldLine0, all.HalftoneUprightSmallBoldLine5
                ] as Array<ResourceId>;
            case 204: // Halftone Upright Medium Light Plate
                return [
                    all.HalftoneUprightMediumLightPlate0, all.HalftoneUprightMediumLightPlate2,
                    all.HalftoneUprightMediumLightPlate4, all.HalftoneUprightMediumLightPlate6,
                    all.HalftoneUprightMediumLightPlate8
                ] as Array<ResourceId>;
            case 205: // Halftone Upright Medium Light Line
                return [
                    all.HalftoneUprightMediumLightLine0, all.HalftoneUprightMediumLightLine5
                ] as Array<ResourceId>;
            case 206: // Halftone Upright Medium Regular Plate
                return [
                    all.HalftoneUprightMediumRegularPlate0, all.HalftoneUprightMediumRegularPlate2,
                    all.HalftoneUprightMediumRegularPlate4, all.HalftoneUprightMediumRegularPlate6,
                    all.HalftoneUprightMediumRegularPlate8
                ] as Array<ResourceId>;
            case 207: // Halftone Upright Medium Regular Line
                return [
                    all.HalftoneUprightMediumRegularLine0, all.HalftoneUprightMediumRegularLine5
                ] as Array<ResourceId>;
            case 208: // Halftone Upright Medium Bold Plate
                return [
                    all.HalftoneUprightMediumBoldPlate0, all.HalftoneUprightMediumBoldPlate2,
                    all.HalftoneUprightMediumBoldPlate4, all.HalftoneUprightMediumBoldPlate6,
                    all.HalftoneUprightMediumBoldPlate8
                ] as Array<ResourceId>;
            case 209: // Halftone Upright Medium Bold Line
                return [
                    all.HalftoneUprightMediumBoldLine0, all.HalftoneUprightMediumBoldLine5
                ] as Array<ResourceId>;
            case 210: // Halftone Upright Large Light Plate
                return [
                    all.HalftoneUprightLargeLightPlate0, all.HalftoneUprightLargeLightPlate2,
                    all.HalftoneUprightLargeLightPlate4, all.HalftoneUprightLargeLightPlate6,
                    all.HalftoneUprightLargeLightPlate8
                ] as Array<ResourceId>;
            case 211: // Halftone Upright Large Light Line
                return [
                    all.HalftoneUprightLargeLightLine0, all.HalftoneUprightLargeLightLine5
                ] as Array<ResourceId>;
            case 212: // Halftone Upright Large Regular Plate
                return [
                    all.HalftoneUprightLargeRegularPlate0, all.HalftoneUprightLargeRegularPlate2,
                    all.HalftoneUprightLargeRegularPlate4, all.HalftoneUprightLargeRegularPlate6,
                    all.HalftoneUprightLargeRegularPlate8
                ] as Array<ResourceId>;
            case 213: // Halftone Upright Large Regular Line
                return [
                    all.HalftoneUprightLargeRegularLine0, all.HalftoneUprightLargeRegularLine5
                ] as Array<ResourceId>;
            case 214: // Halftone Upright Large Bold Plate
                return [
                    all.HalftoneUprightLargeBoldPlate0, all.HalftoneUprightLargeBoldPlate2,
                    all.HalftoneUprightLargeBoldPlate4, all.HalftoneUprightLargeBoldPlate6,
                    all.HalftoneUprightLargeBoldPlate8
                ] as Array<ResourceId>;
            case 215: // Halftone Upright Large Bold Line
                return [
                    all.HalftoneUprightLargeBoldLine0, all.HalftoneUprightLargeBoldLine5
                ] as Array<ResourceId>;
            case 216: // Nagare Slanted Small Light Plate
                return [
                    all.NagareSlantedSmallLightInk0, all.NagareSlantedSmallLightInk2,
                    all.NagareSlantedSmallLightInk4, all.NagareSlantedSmallLightInk6,
                    all.NagareSlantedSmallLightInk8
                ] as Array<ResourceId>;
            case 217: // Nagare Slanted Small Light Line
                return [
                    all.NagareSlantedSmallLightLine0, all.NagareSlantedSmallLightLine5
                ] as Array<ResourceId>;
            case 218: // Nagare Slanted Small Regular Plate
                return [
                    all.NagareSlantedSmallRegularInk0, all.NagareSlantedSmallRegularInk2,
                    all.NagareSlantedSmallRegularInk4, all.NagareSlantedSmallRegularInk6,
                    all.NagareSlantedSmallRegularInk8
                ] as Array<ResourceId>;
            case 219: // Nagare Slanted Small Regular Line
                return [
                    all.NagareSlantedSmallRegularLine0, all.NagareSlantedSmallRegularLine5
                ] as Array<ResourceId>;
            case 220: // Nagare Slanted Small Bold Plate
                return [
                    all.NagareSlantedSmallBoldInk0, all.NagareSlantedSmallBoldInk2,
                    all.NagareSlantedSmallBoldInk4, all.NagareSlantedSmallBoldInk6,
                    all.NagareSlantedSmallBoldInk8
                ] as Array<ResourceId>;
            case 221: // Nagare Slanted Small Bold Line
                return [
                    all.NagareSlantedSmallBoldLine0, all.NagareSlantedSmallBoldLine5
                ] as Array<ResourceId>;
            case 222: // Nagare Slanted Medium Light Plate
                return [
                    all.NagareSlantedMediumLightInk0, all.NagareSlantedMediumLightInk2,
                    all.NagareSlantedMediumLightInk4, all.NagareSlantedMediumLightInk6,
                    all.NagareSlantedMediumLightInk8
                ] as Array<ResourceId>;
            case 223: // Nagare Slanted Medium Light Line
                return [
                    all.NagareSlantedMediumLightLine0, all.NagareSlantedMediumLightLine5
                ] as Array<ResourceId>;
            case 224: // Nagare Slanted Medium Regular Plate
                return [
                    all.NagareSlantedMediumRegularInk0, all.NagareSlantedMediumRegularInk2,
                    all.NagareSlantedMediumRegularInk4, all.NagareSlantedMediumRegularInk6,
                    all.NagareSlantedMediumRegularInk8
                ] as Array<ResourceId>;
            case 225: // Nagare Slanted Medium Regular Line
                return [
                    all.NagareSlantedMediumRegularLine0, all.NagareSlantedMediumRegularLine5
                ] as Array<ResourceId>;
            case 226: // Nagare Slanted Medium Bold Plate
                return [
                    all.NagareSlantedMediumBoldInk0, all.NagareSlantedMediumBoldInk2,
                    all.NagareSlantedMediumBoldInk4, all.NagareSlantedMediumBoldInk6,
                    all.NagareSlantedMediumBoldInk8
                ] as Array<ResourceId>;
            case 227: // Nagare Slanted Medium Bold Line
                return [
                    all.NagareSlantedMediumBoldLine0, all.NagareSlantedMediumBoldLine5
                ] as Array<ResourceId>;
            case 228: // Nagare Slanted Large Light Plate
                return [
                    all.NagareSlantedLargeLightInk0, all.NagareSlantedLargeLightInk2,
                    all.NagareSlantedLargeLightInk4, all.NagareSlantedLargeLightInk6,
                    all.NagareSlantedLargeLightInk8
                ] as Array<ResourceId>;
            case 229: // Nagare Slanted Large Light Line
                return [
                    all.NagareSlantedLargeLightLine0, all.NagareSlantedLargeLightLine5
                ] as Array<ResourceId>;
            case 230: // Nagare Slanted Large Regular Plate
                return [
                    all.NagareSlantedLargeRegularInk0, all.NagareSlantedLargeRegularInk2,
                    all.NagareSlantedLargeRegularInk4, all.NagareSlantedLargeRegularInk6,
                    all.NagareSlantedLargeRegularInk8
                ] as Array<ResourceId>;
            case 231: // Nagare Slanted Large Regular Line
                return [
                    all.NagareSlantedLargeRegularLine0, all.NagareSlantedLargeRegularLine5
                ] as Array<ResourceId>;
            case 232: // Nagare Slanted Large Bold Plate
                return [
                    all.NagareSlantedLargeBoldInk0, all.NagareSlantedLargeBoldInk2,
                    all.NagareSlantedLargeBoldInk4, all.NagareSlantedLargeBoldInk6,
                    all.NagareSlantedLargeBoldInk8
                ] as Array<ResourceId>;
            case 233: // Nagare Slanted Large Bold Line
                return [
                    all.NagareSlantedLargeBoldLine0, all.NagareSlantedLargeBoldLine5
                ] as Array<ResourceId>;
        }
        return [];
    }

    // 時のグラデーション。大きさごとに、Sun.mc の Sky の順、続けて配色の順
    const SKIES = [
        [Rez.Drawables.SkyDawnSmall, Rez.Drawables.SkyDaySmall, Rez.Drawables.SkyDuskSmall, Rez.Drawables.SkyNightSmall, Rez.Drawables.SkyOceanSmall, Rez.Drawables.SkyAuroraSmall, Rez.Drawables.SkyForestSmall, Rez.Drawables.SkyFlameSmall, Rez.Drawables.SkySakuraSmall, Rez.Drawables.SkyMonoSmall, Rez.Drawables.SkyBlackSmall, Rez.Drawables.SkyWhitestoneSmall, Rez.Drawables.SkyTealGreenSmall, Rez.Drawables.SkyRedPinkSmall, Rez.Drawables.SkySunriseSmall],
        [Rez.Drawables.SkyDawnMedium, Rez.Drawables.SkyDayMedium, Rez.Drawables.SkyDuskMedium, Rez.Drawables.SkyNightMedium, Rez.Drawables.SkyOceanMedium, Rez.Drawables.SkyAuroraMedium, Rez.Drawables.SkyForestMedium, Rez.Drawables.SkyFlameMedium, Rez.Drawables.SkySakuraMedium, Rez.Drawables.SkyMonoMedium, Rez.Drawables.SkyBlackMedium, Rez.Drawables.SkyWhitestoneMedium, Rez.Drawables.SkyTealGreenMedium, Rez.Drawables.SkyRedPinkMedium, Rez.Drawables.SkySunriseMedium],
        [Rez.Drawables.SkyDawnLarge, Rez.Drawables.SkyDayLarge, Rez.Drawables.SkyDuskLarge, Rez.Drawables.SkyNightLarge, Rez.Drawables.SkyOceanLarge, Rez.Drawables.SkyAuroraLarge, Rez.Drawables.SkyForestLarge, Rez.Drawables.SkyFlameLarge, Rez.Drawables.SkySakuraLarge, Rez.Drawables.SkyMonoLarge, Rez.Drawables.SkyBlackLarge, Rez.Drawables.SkyWhitestoneLarge, Rez.Drawables.SkyTealGreenLarge, Rez.Drawables.SkyRedPinkLarge, Rez.Drawables.SkySunriseLarge],
    ] as Array<Array<ResourceId>>;

    // 配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE0F500, 0x6CC8FF, 0x22DFAE, 0xFF5A72, 0xFF6F7D] as Array<Number>;

    // グラデーションの上、中、下の色。SKIES の中の順
    const SKY_STOPS = [
        [0x5B4BE0, 0xFF6F7D, 0xFFC65C],
        [0x2F7DF6, 0x6FC4FF, 0xFFF1C9],
        [0x7A3FD0, 0xFF4F6A, 0xFFB03A],
        [0x3A4FD8, 0x7F8CF5, 0xDFE3FF],
        [0x2F5BEA, 0x18B6E8, 0xA8F5E6],
        [0x7A4BE8, 0x22B8C8, 0x8DFF9A],
        [0x0F9D6B, 0x5FD35A, 0xF0F27A],
        [0xE02F2F, 0xFF7A1F, 0xFFE04A],
        [0xC04BD8, 0xFF7FB2, 0xFFE0E6],
        [0x7D8694, 0xC3C9D2, 0xFFFFFF],
        [0x8AC400, 0xD6F000, 0xFBFF45],
        [0x1E9BFF, 0x7FD4FF, 0xFFFFFF],
        [0x00B8C4, 0x2FE6A6, 0xEAFF4D],
        [0xFF2F6E, 0xFF6A4A, 0xFFC21F],
        [0x5B4BE0, 0xFF6F7D, 0xFFC65C],
    ] as Array<Array<Number>>;

    // ナガレの1文字の幅と高さ、続けて、時の十の位、一の位、分の十の位、一の位の左上。大きさごと
    const BRUSH = [
        [99, 108, 126, 92, 182, 88, 112, 193, 168, 189],
        [114, 125, 115, 77, 179, 71, 100, 193, 164, 187],
        [130, 143, 104, 60, 177, 54, 86, 192, 159, 186],
    ] as Array<Array<Number>>;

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
