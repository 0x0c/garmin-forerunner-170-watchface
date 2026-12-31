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
        switch ((((shape * 2 + slant) * 3 + size) * 3 + weight) * 2 + kind) {
            case 0: // Standard Slanted Small Light Plate
                return [
                    Rez.Drawables.StandardSlantedSmallLightPlate0, Rez.Drawables.StandardSlantedSmallLightPlate2,
                    Rez.Drawables.StandardSlantedSmallLightPlate4, Rez.Drawables.StandardSlantedSmallLightPlate6,
                    Rez.Drawables.StandardSlantedSmallLightPlate8
                ];
            case 1: // Standard Slanted Small Light Line
                return [
                    Rez.Drawables.StandardSlantedSmallLightLine0, Rez.Drawables.StandardSlantedSmallLightLine5
                ];
            case 2: // Standard Slanted Small Regular Plate
                return [
                    Rez.Drawables.StandardSlantedSmallRegularPlate0, Rez.Drawables.StandardSlantedSmallRegularPlate2,
                    Rez.Drawables.StandardSlantedSmallRegularPlate4, Rez.Drawables.StandardSlantedSmallRegularPlate6,
                    Rez.Drawables.StandardSlantedSmallRegularPlate8
                ];
            case 3: // Standard Slanted Small Regular Line
                return [
                    Rez.Drawables.StandardSlantedSmallRegularLine0, Rez.Drawables.StandardSlantedSmallRegularLine5
                ];
            case 4: // Standard Slanted Small Bold Plate
                return [
                    Rez.Drawables.StandardSlantedSmallBoldPlate0, Rez.Drawables.StandardSlantedSmallBoldPlate2,
                    Rez.Drawables.StandardSlantedSmallBoldPlate4, Rez.Drawables.StandardSlantedSmallBoldPlate6,
                    Rez.Drawables.StandardSlantedSmallBoldPlate8
                ];
            case 5: // Standard Slanted Small Bold Line
                return [
                    Rez.Drawables.StandardSlantedSmallBoldLine0, Rez.Drawables.StandardSlantedSmallBoldLine5
                ];
            case 6: // Standard Slanted Medium Light Plate
                return [
                    Rez.Drawables.StandardSlantedMediumLightPlate0, Rez.Drawables.StandardSlantedMediumLightPlate2,
                    Rez.Drawables.StandardSlantedMediumLightPlate4, Rez.Drawables.StandardSlantedMediumLightPlate6,
                    Rez.Drawables.StandardSlantedMediumLightPlate8
                ];
            case 7: // Standard Slanted Medium Light Line
                return [
                    Rez.Drawables.StandardSlantedMediumLightLine0, Rez.Drawables.StandardSlantedMediumLightLine5
                ];
            case 8: // Standard Slanted Medium Regular Plate
                return [
                    Rez.Drawables.StandardSlantedMediumRegularPlate0, Rez.Drawables.StandardSlantedMediumRegularPlate2,
                    Rez.Drawables.StandardSlantedMediumRegularPlate4, Rez.Drawables.StandardSlantedMediumRegularPlate6,
                    Rez.Drawables.StandardSlantedMediumRegularPlate8
                ];
            case 9: // Standard Slanted Medium Regular Line
                return [
                    Rez.Drawables.StandardSlantedMediumRegularLine0, Rez.Drawables.StandardSlantedMediumRegularLine5
                ];
            case 10: // Standard Slanted Medium Bold Plate
                return [
                    Rez.Drawables.StandardSlantedMediumBoldPlate0, Rez.Drawables.StandardSlantedMediumBoldPlate2,
                    Rez.Drawables.StandardSlantedMediumBoldPlate4, Rez.Drawables.StandardSlantedMediumBoldPlate6,
                    Rez.Drawables.StandardSlantedMediumBoldPlate8
                ];
            case 11: // Standard Slanted Medium Bold Line
                return [
                    Rez.Drawables.StandardSlantedMediumBoldLine0, Rez.Drawables.StandardSlantedMediumBoldLine5
                ];
            case 12: // Standard Slanted Large Light Plate
                return [
                    Rez.Drawables.StandardSlantedLargeLightPlate0, Rez.Drawables.StandardSlantedLargeLightPlate2,
                    Rez.Drawables.StandardSlantedLargeLightPlate4, Rez.Drawables.StandardSlantedLargeLightPlate6,
                    Rez.Drawables.StandardSlantedLargeLightPlate8
                ];
            case 13: // Standard Slanted Large Light Line
                return [
                    Rez.Drawables.StandardSlantedLargeLightLine0, Rez.Drawables.StandardSlantedLargeLightLine5
                ];
            case 14: // Standard Slanted Large Regular Plate
                return [
                    Rez.Drawables.StandardSlantedLargeRegularPlate0, Rez.Drawables.StandardSlantedLargeRegularPlate2,
                    Rez.Drawables.StandardSlantedLargeRegularPlate4, Rez.Drawables.StandardSlantedLargeRegularPlate6,
                    Rez.Drawables.StandardSlantedLargeRegularPlate8
                ];
            case 15: // Standard Slanted Large Regular Line
                return [
                    Rez.Drawables.StandardSlantedLargeRegularLine0, Rez.Drawables.StandardSlantedLargeRegularLine5
                ];
            case 16: // Standard Slanted Large Bold Plate
                return [
                    Rez.Drawables.StandardSlantedLargeBoldPlate0, Rez.Drawables.StandardSlantedLargeBoldPlate2,
                    Rez.Drawables.StandardSlantedLargeBoldPlate4, Rez.Drawables.StandardSlantedLargeBoldPlate6,
                    Rez.Drawables.StandardSlantedLargeBoldPlate8
                ];
            case 17: // Standard Slanted Large Bold Line
                return [
                    Rez.Drawables.StandardSlantedLargeBoldLine0, Rez.Drawables.StandardSlantedLargeBoldLine5
                ];
            case 18: // Standard Upright Small Light Plate
                return [
                    Rez.Drawables.StandardUprightSmallLightPlate0, Rez.Drawables.StandardUprightSmallLightPlate2,
                    Rez.Drawables.StandardUprightSmallLightPlate4, Rez.Drawables.StandardUprightSmallLightPlate6,
                    Rez.Drawables.StandardUprightSmallLightPlate8
                ];
            case 19: // Standard Upright Small Light Line
                return [
                    Rez.Drawables.StandardUprightSmallLightLine0, Rez.Drawables.StandardUprightSmallLightLine5
                ];
            case 20: // Standard Upright Small Regular Plate
                return [
                    Rez.Drawables.StandardUprightSmallRegularPlate0, Rez.Drawables.StandardUprightSmallRegularPlate2,
                    Rez.Drawables.StandardUprightSmallRegularPlate4, Rez.Drawables.StandardUprightSmallRegularPlate6,
                    Rez.Drawables.StandardUprightSmallRegularPlate8
                ];
            case 21: // Standard Upright Small Regular Line
                return [
                    Rez.Drawables.StandardUprightSmallRegularLine0, Rez.Drawables.StandardUprightSmallRegularLine5
                ];
            case 22: // Standard Upright Small Bold Plate
                return [
                    Rez.Drawables.StandardUprightSmallBoldPlate0, Rez.Drawables.StandardUprightSmallBoldPlate2,
                    Rez.Drawables.StandardUprightSmallBoldPlate4, Rez.Drawables.StandardUprightSmallBoldPlate6,
                    Rez.Drawables.StandardUprightSmallBoldPlate8
                ];
            case 23: // Standard Upright Small Bold Line
                return [
                    Rez.Drawables.StandardUprightSmallBoldLine0, Rez.Drawables.StandardUprightSmallBoldLine5
                ];
            case 24: // Standard Upright Medium Light Plate
                return [
                    Rez.Drawables.StandardUprightMediumLightPlate0, Rez.Drawables.StandardUprightMediumLightPlate2,
                    Rez.Drawables.StandardUprightMediumLightPlate4, Rez.Drawables.StandardUprightMediumLightPlate6,
                    Rez.Drawables.StandardUprightMediumLightPlate8
                ];
            case 25: // Standard Upright Medium Light Line
                return [
                    Rez.Drawables.StandardUprightMediumLightLine0, Rez.Drawables.StandardUprightMediumLightLine5
                ];
            case 26: // Standard Upright Medium Regular Plate
                return [
                    Rez.Drawables.StandardUprightMediumRegularPlate0, Rez.Drawables.StandardUprightMediumRegularPlate2,
                    Rez.Drawables.StandardUprightMediumRegularPlate4, Rez.Drawables.StandardUprightMediumRegularPlate6,
                    Rez.Drawables.StandardUprightMediumRegularPlate8
                ];
            case 27: // Standard Upright Medium Regular Line
                return [
                    Rez.Drawables.StandardUprightMediumRegularLine0, Rez.Drawables.StandardUprightMediumRegularLine5
                ];
            case 28: // Standard Upright Medium Bold Plate
                return [
                    Rez.Drawables.StandardUprightMediumBoldPlate0, Rez.Drawables.StandardUprightMediumBoldPlate2,
                    Rez.Drawables.StandardUprightMediumBoldPlate4, Rez.Drawables.StandardUprightMediumBoldPlate6,
                    Rez.Drawables.StandardUprightMediumBoldPlate8
                ];
            case 29: // Standard Upright Medium Bold Line
                return [
                    Rez.Drawables.StandardUprightMediumBoldLine0, Rez.Drawables.StandardUprightMediumBoldLine5
                ];
            case 30: // Standard Upright Large Light Plate
                return [
                    Rez.Drawables.StandardUprightLargeLightPlate0, Rez.Drawables.StandardUprightLargeLightPlate2,
                    Rez.Drawables.StandardUprightLargeLightPlate4, Rez.Drawables.StandardUprightLargeLightPlate6,
                    Rez.Drawables.StandardUprightLargeLightPlate8
                ];
            case 31: // Standard Upright Large Light Line
                return [
                    Rez.Drawables.StandardUprightLargeLightLine0, Rez.Drawables.StandardUprightLargeLightLine5
                ];
            case 32: // Standard Upright Large Regular Plate
                return [
                    Rez.Drawables.StandardUprightLargeRegularPlate0, Rez.Drawables.StandardUprightLargeRegularPlate2,
                    Rez.Drawables.StandardUprightLargeRegularPlate4, Rez.Drawables.StandardUprightLargeRegularPlate6,
                    Rez.Drawables.StandardUprightLargeRegularPlate8
                ];
            case 33: // Standard Upright Large Regular Line
                return [
                    Rez.Drawables.StandardUprightLargeRegularLine0, Rez.Drawables.StandardUprightLargeRegularLine5
                ];
            case 34: // Standard Upright Large Bold Plate
                return [
                    Rez.Drawables.StandardUprightLargeBoldPlate0, Rez.Drawables.StandardUprightLargeBoldPlate2,
                    Rez.Drawables.StandardUprightLargeBoldPlate4, Rez.Drawables.StandardUprightLargeBoldPlate6,
                    Rez.Drawables.StandardUprightLargeBoldPlate8
                ];
            case 35: // Standard Upright Large Bold Line
                return [
                    Rez.Drawables.StandardUprightLargeBoldLine0, Rez.Drawables.StandardUprightLargeBoldLine5
                ];
            case 36: // Chamfer Slanted Small Light Plate
                return [
                    Rez.Drawables.ChamferSlantedSmallLightPlate0, Rez.Drawables.ChamferSlantedSmallLightPlate2,
                    Rez.Drawables.ChamferSlantedSmallLightPlate4, Rez.Drawables.ChamferSlantedSmallLightPlate6,
                    Rez.Drawables.ChamferSlantedSmallLightPlate8
                ];
            case 37: // Chamfer Slanted Small Light Line
                return [
                    Rez.Drawables.ChamferSlantedSmallLightLine0, Rez.Drawables.ChamferSlantedSmallLightLine5
                ];
            case 38: // Chamfer Slanted Small Regular Plate
                return [
                    Rez.Drawables.ChamferSlantedSmallRegularPlate0, Rez.Drawables.ChamferSlantedSmallRegularPlate2,
                    Rez.Drawables.ChamferSlantedSmallRegularPlate4, Rez.Drawables.ChamferSlantedSmallRegularPlate6,
                    Rez.Drawables.ChamferSlantedSmallRegularPlate8
                ];
            case 39: // Chamfer Slanted Small Regular Line
                return [
                    Rez.Drawables.ChamferSlantedSmallRegularLine0, Rez.Drawables.ChamferSlantedSmallRegularLine5
                ];
            case 40: // Chamfer Slanted Small Bold Plate
                return [
                    Rez.Drawables.ChamferSlantedSmallBoldPlate0, Rez.Drawables.ChamferSlantedSmallBoldPlate2,
                    Rez.Drawables.ChamferSlantedSmallBoldPlate4, Rez.Drawables.ChamferSlantedSmallBoldPlate6,
                    Rez.Drawables.ChamferSlantedSmallBoldPlate8
                ];
            case 41: // Chamfer Slanted Small Bold Line
                return [
                    Rez.Drawables.ChamferSlantedSmallBoldLine0, Rez.Drawables.ChamferSlantedSmallBoldLine5
                ];
            case 42: // Chamfer Slanted Medium Light Plate
                return [
                    Rez.Drawables.ChamferSlantedMediumLightPlate0, Rez.Drawables.ChamferSlantedMediumLightPlate2,
                    Rez.Drawables.ChamferSlantedMediumLightPlate4, Rez.Drawables.ChamferSlantedMediumLightPlate6,
                    Rez.Drawables.ChamferSlantedMediumLightPlate8
                ];
            case 43: // Chamfer Slanted Medium Light Line
                return [
                    Rez.Drawables.ChamferSlantedMediumLightLine0, Rez.Drawables.ChamferSlantedMediumLightLine5
                ];
            case 44: // Chamfer Slanted Medium Regular Plate
                return [
                    Rez.Drawables.ChamferSlantedMediumRegularPlate0, Rez.Drawables.ChamferSlantedMediumRegularPlate2,
                    Rez.Drawables.ChamferSlantedMediumRegularPlate4, Rez.Drawables.ChamferSlantedMediumRegularPlate6,
                    Rez.Drawables.ChamferSlantedMediumRegularPlate8
                ];
            case 45: // Chamfer Slanted Medium Regular Line
                return [
                    Rez.Drawables.ChamferSlantedMediumRegularLine0, Rez.Drawables.ChamferSlantedMediumRegularLine5
                ];
            case 46: // Chamfer Slanted Medium Bold Plate
                return [
                    Rez.Drawables.ChamferSlantedMediumBoldPlate0, Rez.Drawables.ChamferSlantedMediumBoldPlate2,
                    Rez.Drawables.ChamferSlantedMediumBoldPlate4, Rez.Drawables.ChamferSlantedMediumBoldPlate6,
                    Rez.Drawables.ChamferSlantedMediumBoldPlate8
                ];
            case 47: // Chamfer Slanted Medium Bold Line
                return [
                    Rez.Drawables.ChamferSlantedMediumBoldLine0, Rez.Drawables.ChamferSlantedMediumBoldLine5
                ];
            case 48: // Chamfer Slanted Large Light Plate
                return [
                    Rez.Drawables.ChamferSlantedLargeLightPlate0, Rez.Drawables.ChamferSlantedLargeLightPlate2,
                    Rez.Drawables.ChamferSlantedLargeLightPlate4, Rez.Drawables.ChamferSlantedLargeLightPlate6,
                    Rez.Drawables.ChamferSlantedLargeLightPlate8
                ];
            case 49: // Chamfer Slanted Large Light Line
                return [
                    Rez.Drawables.ChamferSlantedLargeLightLine0, Rez.Drawables.ChamferSlantedLargeLightLine5
                ];
            case 50: // Chamfer Slanted Large Regular Plate
                return [
                    Rez.Drawables.ChamferSlantedLargeRegularPlate0, Rez.Drawables.ChamferSlantedLargeRegularPlate2,
                    Rez.Drawables.ChamferSlantedLargeRegularPlate4, Rez.Drawables.ChamferSlantedLargeRegularPlate6,
                    Rez.Drawables.ChamferSlantedLargeRegularPlate8
                ];
            case 51: // Chamfer Slanted Large Regular Line
                return [
                    Rez.Drawables.ChamferSlantedLargeRegularLine0, Rez.Drawables.ChamferSlantedLargeRegularLine5
                ];
            case 52: // Chamfer Slanted Large Bold Plate
                return [
                    Rez.Drawables.ChamferSlantedLargeBoldPlate0, Rez.Drawables.ChamferSlantedLargeBoldPlate2,
                    Rez.Drawables.ChamferSlantedLargeBoldPlate4, Rez.Drawables.ChamferSlantedLargeBoldPlate6,
                    Rez.Drawables.ChamferSlantedLargeBoldPlate8
                ];
            case 53: // Chamfer Slanted Large Bold Line
                return [
                    Rez.Drawables.ChamferSlantedLargeBoldLine0, Rez.Drawables.ChamferSlantedLargeBoldLine5
                ];
            case 54: // Chamfer Upright Small Light Plate
                return [
                    Rez.Drawables.ChamferUprightSmallLightPlate0, Rez.Drawables.ChamferUprightSmallLightPlate2,
                    Rez.Drawables.ChamferUprightSmallLightPlate4, Rez.Drawables.ChamferUprightSmallLightPlate6,
                    Rez.Drawables.ChamferUprightSmallLightPlate8
                ];
            case 55: // Chamfer Upright Small Light Line
                return [
                    Rez.Drawables.ChamferUprightSmallLightLine0, Rez.Drawables.ChamferUprightSmallLightLine5
                ];
            case 56: // Chamfer Upright Small Regular Plate
                return [
                    Rez.Drawables.ChamferUprightSmallRegularPlate0, Rez.Drawables.ChamferUprightSmallRegularPlate2,
                    Rez.Drawables.ChamferUprightSmallRegularPlate4, Rez.Drawables.ChamferUprightSmallRegularPlate6,
                    Rez.Drawables.ChamferUprightSmallRegularPlate8
                ];
            case 57: // Chamfer Upright Small Regular Line
                return [
                    Rez.Drawables.ChamferUprightSmallRegularLine0, Rez.Drawables.ChamferUprightSmallRegularLine5
                ];
            case 58: // Chamfer Upright Small Bold Plate
                return [
                    Rez.Drawables.ChamferUprightSmallBoldPlate0, Rez.Drawables.ChamferUprightSmallBoldPlate2,
                    Rez.Drawables.ChamferUprightSmallBoldPlate4, Rez.Drawables.ChamferUprightSmallBoldPlate6,
                    Rez.Drawables.ChamferUprightSmallBoldPlate8
                ];
            case 59: // Chamfer Upright Small Bold Line
                return [
                    Rez.Drawables.ChamferUprightSmallBoldLine0, Rez.Drawables.ChamferUprightSmallBoldLine5
                ];
            case 60: // Chamfer Upright Medium Light Plate
                return [
                    Rez.Drawables.ChamferUprightMediumLightPlate0, Rez.Drawables.ChamferUprightMediumLightPlate2,
                    Rez.Drawables.ChamferUprightMediumLightPlate4, Rez.Drawables.ChamferUprightMediumLightPlate6,
                    Rez.Drawables.ChamferUprightMediumLightPlate8
                ];
            case 61: // Chamfer Upright Medium Light Line
                return [
                    Rez.Drawables.ChamferUprightMediumLightLine0, Rez.Drawables.ChamferUprightMediumLightLine5
                ];
            case 62: // Chamfer Upright Medium Regular Plate
                return [
                    Rez.Drawables.ChamferUprightMediumRegularPlate0, Rez.Drawables.ChamferUprightMediumRegularPlate2,
                    Rez.Drawables.ChamferUprightMediumRegularPlate4, Rez.Drawables.ChamferUprightMediumRegularPlate6,
                    Rez.Drawables.ChamferUprightMediumRegularPlate8
                ];
            case 63: // Chamfer Upright Medium Regular Line
                return [
                    Rez.Drawables.ChamferUprightMediumRegularLine0, Rez.Drawables.ChamferUprightMediumRegularLine5
                ];
            case 64: // Chamfer Upright Medium Bold Plate
                return [
                    Rez.Drawables.ChamferUprightMediumBoldPlate0, Rez.Drawables.ChamferUprightMediumBoldPlate2,
                    Rez.Drawables.ChamferUprightMediumBoldPlate4, Rez.Drawables.ChamferUprightMediumBoldPlate6,
                    Rez.Drawables.ChamferUprightMediumBoldPlate8
                ];
            case 65: // Chamfer Upright Medium Bold Line
                return [
                    Rez.Drawables.ChamferUprightMediumBoldLine0, Rez.Drawables.ChamferUprightMediumBoldLine5
                ];
            case 66: // Chamfer Upright Large Light Plate
                return [
                    Rez.Drawables.ChamferUprightLargeLightPlate0, Rez.Drawables.ChamferUprightLargeLightPlate2,
                    Rez.Drawables.ChamferUprightLargeLightPlate4, Rez.Drawables.ChamferUprightLargeLightPlate6,
                    Rez.Drawables.ChamferUprightLargeLightPlate8
                ];
            case 67: // Chamfer Upright Large Light Line
                return [
                    Rez.Drawables.ChamferUprightLargeLightLine0, Rez.Drawables.ChamferUprightLargeLightLine5
                ];
            case 68: // Chamfer Upright Large Regular Plate
                return [
                    Rez.Drawables.ChamferUprightLargeRegularPlate0, Rez.Drawables.ChamferUprightLargeRegularPlate2,
                    Rez.Drawables.ChamferUprightLargeRegularPlate4, Rez.Drawables.ChamferUprightLargeRegularPlate6,
                    Rez.Drawables.ChamferUprightLargeRegularPlate8
                ];
            case 69: // Chamfer Upright Large Regular Line
                return [
                    Rez.Drawables.ChamferUprightLargeRegularLine0, Rez.Drawables.ChamferUprightLargeRegularLine5
                ];
            case 70: // Chamfer Upright Large Bold Plate
                return [
                    Rez.Drawables.ChamferUprightLargeBoldPlate0, Rez.Drawables.ChamferUprightLargeBoldPlate2,
                    Rez.Drawables.ChamferUprightLargeBoldPlate4, Rez.Drawables.ChamferUprightLargeBoldPlate6,
                    Rez.Drawables.ChamferUprightLargeBoldPlate8
                ];
            case 71: // Chamfer Upright Large Bold Line
                return [
                    Rez.Drawables.ChamferUprightLargeBoldLine0, Rez.Drawables.ChamferUprightLargeBoldLine5
                ];
            case 72: // Pixel Slanted Small Light Plate
                return [
                    Rez.Drawables.PixelSlantedSmallLightPlate0, Rez.Drawables.PixelSlantedSmallLightPlate2,
                    Rez.Drawables.PixelSlantedSmallLightPlate4, Rez.Drawables.PixelSlantedSmallLightPlate6,
                    Rez.Drawables.PixelSlantedSmallLightPlate8
                ];
            case 73: // Pixel Slanted Small Light Line
                return [
                    Rez.Drawables.PixelSlantedSmallLightLine0, Rez.Drawables.PixelSlantedSmallLightLine5
                ];
            case 74: // Pixel Slanted Small Regular Plate
                return [
                    Rez.Drawables.PixelSlantedSmallRegularPlate0, Rez.Drawables.PixelSlantedSmallRegularPlate2,
                    Rez.Drawables.PixelSlantedSmallRegularPlate4, Rez.Drawables.PixelSlantedSmallRegularPlate6,
                    Rez.Drawables.PixelSlantedSmallRegularPlate8
                ];
            case 75: // Pixel Slanted Small Regular Line
                return [
                    Rez.Drawables.PixelSlantedSmallRegularLine0, Rez.Drawables.PixelSlantedSmallRegularLine5
                ];
            case 76: // Pixel Slanted Small Bold Plate
                return [
                    Rez.Drawables.PixelSlantedSmallBoldPlate0, Rez.Drawables.PixelSlantedSmallBoldPlate2,
                    Rez.Drawables.PixelSlantedSmallBoldPlate4, Rez.Drawables.PixelSlantedSmallBoldPlate6,
                    Rez.Drawables.PixelSlantedSmallBoldPlate8
                ];
            case 77: // Pixel Slanted Small Bold Line
                return [
                    Rez.Drawables.PixelSlantedSmallBoldLine0, Rez.Drawables.PixelSlantedSmallBoldLine5
                ];
            case 78: // Pixel Slanted Medium Light Plate
                return [
                    Rez.Drawables.PixelSlantedMediumLightPlate0, Rez.Drawables.PixelSlantedMediumLightPlate2,
                    Rez.Drawables.PixelSlantedMediumLightPlate4, Rez.Drawables.PixelSlantedMediumLightPlate6,
                    Rez.Drawables.PixelSlantedMediumLightPlate8
                ];
            case 79: // Pixel Slanted Medium Light Line
                return [
                    Rez.Drawables.PixelSlantedMediumLightLine0, Rez.Drawables.PixelSlantedMediumLightLine5
                ];
            case 80: // Pixel Slanted Medium Regular Plate
                return [
                    Rez.Drawables.PixelSlantedMediumRegularPlate0, Rez.Drawables.PixelSlantedMediumRegularPlate2,
                    Rez.Drawables.PixelSlantedMediumRegularPlate4, Rez.Drawables.PixelSlantedMediumRegularPlate6,
                    Rez.Drawables.PixelSlantedMediumRegularPlate8
                ];
            case 81: // Pixel Slanted Medium Regular Line
                return [
                    Rez.Drawables.PixelSlantedMediumRegularLine0, Rez.Drawables.PixelSlantedMediumRegularLine5
                ];
            case 82: // Pixel Slanted Medium Bold Plate
                return [
                    Rez.Drawables.PixelSlantedMediumBoldPlate0, Rez.Drawables.PixelSlantedMediumBoldPlate2,
                    Rez.Drawables.PixelSlantedMediumBoldPlate4, Rez.Drawables.PixelSlantedMediumBoldPlate6,
                    Rez.Drawables.PixelSlantedMediumBoldPlate8
                ];
            case 83: // Pixel Slanted Medium Bold Line
                return [
                    Rez.Drawables.PixelSlantedMediumBoldLine0, Rez.Drawables.PixelSlantedMediumBoldLine5
                ];
            case 84: // Pixel Slanted Large Light Plate
                return [
                    Rez.Drawables.PixelSlantedLargeLightPlate0, Rez.Drawables.PixelSlantedLargeLightPlate2,
                    Rez.Drawables.PixelSlantedLargeLightPlate4, Rez.Drawables.PixelSlantedLargeLightPlate6,
                    Rez.Drawables.PixelSlantedLargeLightPlate8
                ];
            case 85: // Pixel Slanted Large Light Line
                return [
                    Rez.Drawables.PixelSlantedLargeLightLine0, Rez.Drawables.PixelSlantedLargeLightLine5
                ];
            case 86: // Pixel Slanted Large Regular Plate
                return [
                    Rez.Drawables.PixelSlantedLargeRegularPlate0, Rez.Drawables.PixelSlantedLargeRegularPlate2,
                    Rez.Drawables.PixelSlantedLargeRegularPlate4, Rez.Drawables.PixelSlantedLargeRegularPlate6,
                    Rez.Drawables.PixelSlantedLargeRegularPlate8
                ];
            case 87: // Pixel Slanted Large Regular Line
                return [
                    Rez.Drawables.PixelSlantedLargeRegularLine0, Rez.Drawables.PixelSlantedLargeRegularLine5
                ];
            case 88: // Pixel Slanted Large Bold Plate
                return [
                    Rez.Drawables.PixelSlantedLargeBoldPlate0, Rez.Drawables.PixelSlantedLargeBoldPlate2,
                    Rez.Drawables.PixelSlantedLargeBoldPlate4, Rez.Drawables.PixelSlantedLargeBoldPlate6,
                    Rez.Drawables.PixelSlantedLargeBoldPlate8
                ];
            case 89: // Pixel Slanted Large Bold Line
                return [
                    Rez.Drawables.PixelSlantedLargeBoldLine0, Rez.Drawables.PixelSlantedLargeBoldLine5
                ];
            case 90: // Pixel Upright Small Light Plate
                return [
                    Rez.Drawables.PixelUprightSmallLightPlate0, Rez.Drawables.PixelUprightSmallLightPlate2,
                    Rez.Drawables.PixelUprightSmallLightPlate4, Rez.Drawables.PixelUprightSmallLightPlate6,
                    Rez.Drawables.PixelUprightSmallLightPlate8
                ];
            case 91: // Pixel Upright Small Light Line
                return [
                    Rez.Drawables.PixelUprightSmallLightLine0, Rez.Drawables.PixelUprightSmallLightLine5
                ];
            case 92: // Pixel Upright Small Regular Plate
                return [
                    Rez.Drawables.PixelUprightSmallRegularPlate0, Rez.Drawables.PixelUprightSmallRegularPlate2,
                    Rez.Drawables.PixelUprightSmallRegularPlate4, Rez.Drawables.PixelUprightSmallRegularPlate6,
                    Rez.Drawables.PixelUprightSmallRegularPlate8
                ];
            case 93: // Pixel Upright Small Regular Line
                return [
                    Rez.Drawables.PixelUprightSmallRegularLine0, Rez.Drawables.PixelUprightSmallRegularLine5
                ];
            case 94: // Pixel Upright Small Bold Plate
                return [
                    Rez.Drawables.PixelUprightSmallBoldPlate0, Rez.Drawables.PixelUprightSmallBoldPlate2,
                    Rez.Drawables.PixelUprightSmallBoldPlate4, Rez.Drawables.PixelUprightSmallBoldPlate6,
                    Rez.Drawables.PixelUprightSmallBoldPlate8
                ];
            case 95: // Pixel Upright Small Bold Line
                return [
                    Rez.Drawables.PixelUprightSmallBoldLine0, Rez.Drawables.PixelUprightSmallBoldLine5
                ];
            case 96: // Pixel Upright Medium Light Plate
                return [
                    Rez.Drawables.PixelUprightMediumLightPlate0, Rez.Drawables.PixelUprightMediumLightPlate2,
                    Rez.Drawables.PixelUprightMediumLightPlate4, Rez.Drawables.PixelUprightMediumLightPlate6,
                    Rez.Drawables.PixelUprightMediumLightPlate8
                ];
            case 97: // Pixel Upright Medium Light Line
                return [
                    Rez.Drawables.PixelUprightMediumLightLine0, Rez.Drawables.PixelUprightMediumLightLine5
                ];
            case 98: // Pixel Upright Medium Regular Plate
                return [
                    Rez.Drawables.PixelUprightMediumRegularPlate0, Rez.Drawables.PixelUprightMediumRegularPlate2,
                    Rez.Drawables.PixelUprightMediumRegularPlate4, Rez.Drawables.PixelUprightMediumRegularPlate6,
                    Rez.Drawables.PixelUprightMediumRegularPlate8
                ];
            case 99: // Pixel Upright Medium Regular Line
                return [
                    Rez.Drawables.PixelUprightMediumRegularLine0, Rez.Drawables.PixelUprightMediumRegularLine5
                ];
            case 100: // Pixel Upright Medium Bold Plate
                return [
                    Rez.Drawables.PixelUprightMediumBoldPlate0, Rez.Drawables.PixelUprightMediumBoldPlate2,
                    Rez.Drawables.PixelUprightMediumBoldPlate4, Rez.Drawables.PixelUprightMediumBoldPlate6,
                    Rez.Drawables.PixelUprightMediumBoldPlate8
                ];
            case 101: // Pixel Upright Medium Bold Line
                return [
                    Rez.Drawables.PixelUprightMediumBoldLine0, Rez.Drawables.PixelUprightMediumBoldLine5
                ];
            case 102: // Pixel Upright Large Light Plate
                return [
                    Rez.Drawables.PixelUprightLargeLightPlate0, Rez.Drawables.PixelUprightLargeLightPlate2,
                    Rez.Drawables.PixelUprightLargeLightPlate4, Rez.Drawables.PixelUprightLargeLightPlate6,
                    Rez.Drawables.PixelUprightLargeLightPlate8
                ];
            case 103: // Pixel Upright Large Light Line
                return [
                    Rez.Drawables.PixelUprightLargeLightLine0, Rez.Drawables.PixelUprightLargeLightLine5
                ];
            case 104: // Pixel Upright Large Regular Plate
                return [
                    Rez.Drawables.PixelUprightLargeRegularPlate0, Rez.Drawables.PixelUprightLargeRegularPlate2,
                    Rez.Drawables.PixelUprightLargeRegularPlate4, Rez.Drawables.PixelUprightLargeRegularPlate6,
                    Rez.Drawables.PixelUprightLargeRegularPlate8
                ];
            case 105: // Pixel Upright Large Regular Line
                return [
                    Rez.Drawables.PixelUprightLargeRegularLine0, Rez.Drawables.PixelUprightLargeRegularLine5
                ];
            case 106: // Pixel Upright Large Bold Plate
                return [
                    Rez.Drawables.PixelUprightLargeBoldPlate0, Rez.Drawables.PixelUprightLargeBoldPlate2,
                    Rez.Drawables.PixelUprightLargeBoldPlate4, Rez.Drawables.PixelUprightLargeBoldPlate6,
                    Rez.Drawables.PixelUprightLargeBoldPlate8
                ];
            case 107: // Pixel Upright Large Bold Line
                return [
                    Rez.Drawables.PixelUprightLargeBoldLine0, Rez.Drawables.PixelUprightLargeBoldLine5
                ];
            case 108: // Inline Slanted Small Light Plate
                return [
                    Rez.Drawables.InlineSlantedSmallLightPlate0, Rez.Drawables.InlineSlantedSmallLightPlate2,
                    Rez.Drawables.InlineSlantedSmallLightPlate4, Rez.Drawables.InlineSlantedSmallLightPlate6,
                    Rez.Drawables.InlineSlantedSmallLightPlate8
                ];
            case 109: // Inline Slanted Small Light Line
                return [
                    Rez.Drawables.InlineSlantedSmallLightLine0, Rez.Drawables.InlineSlantedSmallLightLine5
                ];
            case 110: // Inline Slanted Small Regular Plate
                return [
                    Rez.Drawables.InlineSlantedSmallRegularPlate0, Rez.Drawables.InlineSlantedSmallRegularPlate2,
                    Rez.Drawables.InlineSlantedSmallRegularPlate4, Rez.Drawables.InlineSlantedSmallRegularPlate6,
                    Rez.Drawables.InlineSlantedSmallRegularPlate8
                ];
            case 111: // Inline Slanted Small Regular Line
                return [
                    Rez.Drawables.InlineSlantedSmallRegularLine0, Rez.Drawables.InlineSlantedSmallRegularLine5
                ];
            case 112: // Inline Slanted Small Bold Plate
                return [
                    Rez.Drawables.InlineSlantedSmallBoldPlate0, Rez.Drawables.InlineSlantedSmallBoldPlate2,
                    Rez.Drawables.InlineSlantedSmallBoldPlate4, Rez.Drawables.InlineSlantedSmallBoldPlate6,
                    Rez.Drawables.InlineSlantedSmallBoldPlate8
                ];
            case 113: // Inline Slanted Small Bold Line
                return [
                    Rez.Drawables.InlineSlantedSmallBoldLine0, Rez.Drawables.InlineSlantedSmallBoldLine5
                ];
            case 114: // Inline Slanted Medium Light Plate
                return [
                    Rez.Drawables.InlineSlantedMediumLightPlate0, Rez.Drawables.InlineSlantedMediumLightPlate2,
                    Rez.Drawables.InlineSlantedMediumLightPlate4, Rez.Drawables.InlineSlantedMediumLightPlate6,
                    Rez.Drawables.InlineSlantedMediumLightPlate8
                ];
            case 115: // Inline Slanted Medium Light Line
                return [
                    Rez.Drawables.InlineSlantedMediumLightLine0, Rez.Drawables.InlineSlantedMediumLightLine5
                ];
            case 116: // Inline Slanted Medium Regular Plate
                return [
                    Rez.Drawables.InlineSlantedMediumRegularPlate0, Rez.Drawables.InlineSlantedMediumRegularPlate2,
                    Rez.Drawables.InlineSlantedMediumRegularPlate4, Rez.Drawables.InlineSlantedMediumRegularPlate6,
                    Rez.Drawables.InlineSlantedMediumRegularPlate8
                ];
            case 117: // Inline Slanted Medium Regular Line
                return [
                    Rez.Drawables.InlineSlantedMediumRegularLine0, Rez.Drawables.InlineSlantedMediumRegularLine5
                ];
            case 118: // Inline Slanted Medium Bold Plate
                return [
                    Rez.Drawables.InlineSlantedMediumBoldPlate0, Rez.Drawables.InlineSlantedMediumBoldPlate2,
                    Rez.Drawables.InlineSlantedMediumBoldPlate4, Rez.Drawables.InlineSlantedMediumBoldPlate6,
                    Rez.Drawables.InlineSlantedMediumBoldPlate8
                ];
            case 119: // Inline Slanted Medium Bold Line
                return [
                    Rez.Drawables.InlineSlantedMediumBoldLine0, Rez.Drawables.InlineSlantedMediumBoldLine5
                ];
            case 120: // Inline Slanted Large Light Plate
                return [
                    Rez.Drawables.InlineSlantedLargeLightPlate0, Rez.Drawables.InlineSlantedLargeLightPlate2,
                    Rez.Drawables.InlineSlantedLargeLightPlate4, Rez.Drawables.InlineSlantedLargeLightPlate6,
                    Rez.Drawables.InlineSlantedLargeLightPlate8
                ];
            case 121: // Inline Slanted Large Light Line
                return [
                    Rez.Drawables.InlineSlantedLargeLightLine0, Rez.Drawables.InlineSlantedLargeLightLine5
                ];
            case 122: // Inline Slanted Large Regular Plate
                return [
                    Rez.Drawables.InlineSlantedLargeRegularPlate0, Rez.Drawables.InlineSlantedLargeRegularPlate2,
                    Rez.Drawables.InlineSlantedLargeRegularPlate4, Rez.Drawables.InlineSlantedLargeRegularPlate6,
                    Rez.Drawables.InlineSlantedLargeRegularPlate8
                ];
            case 123: // Inline Slanted Large Regular Line
                return [
                    Rez.Drawables.InlineSlantedLargeRegularLine0, Rez.Drawables.InlineSlantedLargeRegularLine5
                ];
            case 124: // Inline Slanted Large Bold Plate
                return [
                    Rez.Drawables.InlineSlantedLargeBoldPlate0, Rez.Drawables.InlineSlantedLargeBoldPlate2,
                    Rez.Drawables.InlineSlantedLargeBoldPlate4, Rez.Drawables.InlineSlantedLargeBoldPlate6,
                    Rez.Drawables.InlineSlantedLargeBoldPlate8
                ];
            case 125: // Inline Slanted Large Bold Line
                return [
                    Rez.Drawables.InlineSlantedLargeBoldLine0, Rez.Drawables.InlineSlantedLargeBoldLine5
                ];
            case 126: // Inline Upright Small Light Plate
                return [
                    Rez.Drawables.InlineUprightSmallLightPlate0, Rez.Drawables.InlineUprightSmallLightPlate2,
                    Rez.Drawables.InlineUprightSmallLightPlate4, Rez.Drawables.InlineUprightSmallLightPlate6,
                    Rez.Drawables.InlineUprightSmallLightPlate8
                ];
            case 127: // Inline Upright Small Light Line
                return [
                    Rez.Drawables.InlineUprightSmallLightLine0, Rez.Drawables.InlineUprightSmallLightLine5
                ];
            case 128: // Inline Upright Small Regular Plate
                return [
                    Rez.Drawables.InlineUprightSmallRegularPlate0, Rez.Drawables.InlineUprightSmallRegularPlate2,
                    Rez.Drawables.InlineUprightSmallRegularPlate4, Rez.Drawables.InlineUprightSmallRegularPlate6,
                    Rez.Drawables.InlineUprightSmallRegularPlate8
                ];
            case 129: // Inline Upright Small Regular Line
                return [
                    Rez.Drawables.InlineUprightSmallRegularLine0, Rez.Drawables.InlineUprightSmallRegularLine5
                ];
            case 130: // Inline Upright Small Bold Plate
                return [
                    Rez.Drawables.InlineUprightSmallBoldPlate0, Rez.Drawables.InlineUprightSmallBoldPlate2,
                    Rez.Drawables.InlineUprightSmallBoldPlate4, Rez.Drawables.InlineUprightSmallBoldPlate6,
                    Rez.Drawables.InlineUprightSmallBoldPlate8
                ];
            case 131: // Inline Upright Small Bold Line
                return [
                    Rez.Drawables.InlineUprightSmallBoldLine0, Rez.Drawables.InlineUprightSmallBoldLine5
                ];
            case 132: // Inline Upright Medium Light Plate
                return [
                    Rez.Drawables.InlineUprightMediumLightPlate0, Rez.Drawables.InlineUprightMediumLightPlate2,
                    Rez.Drawables.InlineUprightMediumLightPlate4, Rez.Drawables.InlineUprightMediumLightPlate6,
                    Rez.Drawables.InlineUprightMediumLightPlate8
                ];
            case 133: // Inline Upright Medium Light Line
                return [
                    Rez.Drawables.InlineUprightMediumLightLine0, Rez.Drawables.InlineUprightMediumLightLine5
                ];
            case 134: // Inline Upright Medium Regular Plate
                return [
                    Rez.Drawables.InlineUprightMediumRegularPlate0, Rez.Drawables.InlineUprightMediumRegularPlate2,
                    Rez.Drawables.InlineUprightMediumRegularPlate4, Rez.Drawables.InlineUprightMediumRegularPlate6,
                    Rez.Drawables.InlineUprightMediumRegularPlate8
                ];
            case 135: // Inline Upright Medium Regular Line
                return [
                    Rez.Drawables.InlineUprightMediumRegularLine0, Rez.Drawables.InlineUprightMediumRegularLine5
                ];
            case 136: // Inline Upright Medium Bold Plate
                return [
                    Rez.Drawables.InlineUprightMediumBoldPlate0, Rez.Drawables.InlineUprightMediumBoldPlate2,
                    Rez.Drawables.InlineUprightMediumBoldPlate4, Rez.Drawables.InlineUprightMediumBoldPlate6,
                    Rez.Drawables.InlineUprightMediumBoldPlate8
                ];
            case 137: // Inline Upright Medium Bold Line
                return [
                    Rez.Drawables.InlineUprightMediumBoldLine0, Rez.Drawables.InlineUprightMediumBoldLine5
                ];
            case 138: // Inline Upright Large Light Plate
                return [
                    Rez.Drawables.InlineUprightLargeLightPlate0, Rez.Drawables.InlineUprightLargeLightPlate2,
                    Rez.Drawables.InlineUprightLargeLightPlate4, Rez.Drawables.InlineUprightLargeLightPlate6,
                    Rez.Drawables.InlineUprightLargeLightPlate8
                ];
            case 139: // Inline Upright Large Light Line
                return [
                    Rez.Drawables.InlineUprightLargeLightLine0, Rez.Drawables.InlineUprightLargeLightLine5
                ];
            case 140: // Inline Upright Large Regular Plate
                return [
                    Rez.Drawables.InlineUprightLargeRegularPlate0, Rez.Drawables.InlineUprightLargeRegularPlate2,
                    Rez.Drawables.InlineUprightLargeRegularPlate4, Rez.Drawables.InlineUprightLargeRegularPlate6,
                    Rez.Drawables.InlineUprightLargeRegularPlate8
                ];
            case 141: // Inline Upright Large Regular Line
                return [
                    Rez.Drawables.InlineUprightLargeRegularLine0, Rez.Drawables.InlineUprightLargeRegularLine5
                ];
            case 142: // Inline Upright Large Bold Plate
                return [
                    Rez.Drawables.InlineUprightLargeBoldPlate0, Rez.Drawables.InlineUprightLargeBoldPlate2,
                    Rez.Drawables.InlineUprightLargeBoldPlate4, Rez.Drawables.InlineUprightLargeBoldPlate6,
                    Rez.Drawables.InlineUprightLargeBoldPlate8
                ];
            case 143: // Inline Upright Large Bold Line
                return [
                    Rez.Drawables.InlineUprightLargeBoldLine0, Rez.Drawables.InlineUprightLargeBoldLine5
                ];
            case 144: // Shadow Slanted Small Light Plate
                return [
                    Rez.Drawables.ShadowSlantedSmallLightPlate0, Rez.Drawables.ShadowSlantedSmallLightPlate2,
                    Rez.Drawables.ShadowSlantedSmallLightPlate4, Rez.Drawables.ShadowSlantedSmallLightPlate6,
                    Rez.Drawables.ShadowSlantedSmallLightPlate8
                ];
            case 145: // Shadow Slanted Small Light Line
                return [
                    Rez.Drawables.ShadowSlantedSmallLightLine0, Rez.Drawables.ShadowSlantedSmallLightLine5
                ];
            case 146: // Shadow Slanted Small Regular Plate
                return [
                    Rez.Drawables.ShadowSlantedSmallRegularPlate0, Rez.Drawables.ShadowSlantedSmallRegularPlate2,
                    Rez.Drawables.ShadowSlantedSmallRegularPlate4, Rez.Drawables.ShadowSlantedSmallRegularPlate6,
                    Rez.Drawables.ShadowSlantedSmallRegularPlate8
                ];
            case 147: // Shadow Slanted Small Regular Line
                return [
                    Rez.Drawables.ShadowSlantedSmallRegularLine0, Rez.Drawables.ShadowSlantedSmallRegularLine5
                ];
            case 148: // Shadow Slanted Small Bold Plate
                return [
                    Rez.Drawables.ShadowSlantedSmallBoldPlate0, Rez.Drawables.ShadowSlantedSmallBoldPlate2,
                    Rez.Drawables.ShadowSlantedSmallBoldPlate4, Rez.Drawables.ShadowSlantedSmallBoldPlate6,
                    Rez.Drawables.ShadowSlantedSmallBoldPlate8
                ];
            case 149: // Shadow Slanted Small Bold Line
                return [
                    Rez.Drawables.ShadowSlantedSmallBoldLine0, Rez.Drawables.ShadowSlantedSmallBoldLine5
                ];
            case 150: // Shadow Slanted Medium Light Plate
                return [
                    Rez.Drawables.ShadowSlantedMediumLightPlate0, Rez.Drawables.ShadowSlantedMediumLightPlate2,
                    Rez.Drawables.ShadowSlantedMediumLightPlate4, Rez.Drawables.ShadowSlantedMediumLightPlate6,
                    Rez.Drawables.ShadowSlantedMediumLightPlate8
                ];
            case 151: // Shadow Slanted Medium Light Line
                return [
                    Rez.Drawables.ShadowSlantedMediumLightLine0, Rez.Drawables.ShadowSlantedMediumLightLine5
                ];
            case 152: // Shadow Slanted Medium Regular Plate
                return [
                    Rez.Drawables.ShadowSlantedMediumRegularPlate0, Rez.Drawables.ShadowSlantedMediumRegularPlate2,
                    Rez.Drawables.ShadowSlantedMediumRegularPlate4, Rez.Drawables.ShadowSlantedMediumRegularPlate6,
                    Rez.Drawables.ShadowSlantedMediumRegularPlate8
                ];
            case 153: // Shadow Slanted Medium Regular Line
                return [
                    Rez.Drawables.ShadowSlantedMediumRegularLine0, Rez.Drawables.ShadowSlantedMediumRegularLine5
                ];
            case 154: // Shadow Slanted Medium Bold Plate
                return [
                    Rez.Drawables.ShadowSlantedMediumBoldPlate0, Rez.Drawables.ShadowSlantedMediumBoldPlate2,
                    Rez.Drawables.ShadowSlantedMediumBoldPlate4, Rez.Drawables.ShadowSlantedMediumBoldPlate6,
                    Rez.Drawables.ShadowSlantedMediumBoldPlate8
                ];
            case 155: // Shadow Slanted Medium Bold Line
                return [
                    Rez.Drawables.ShadowSlantedMediumBoldLine0, Rez.Drawables.ShadowSlantedMediumBoldLine5
                ];
            case 156: // Shadow Slanted Large Light Plate
                return [
                    Rez.Drawables.ShadowSlantedLargeLightPlate0, Rez.Drawables.ShadowSlantedLargeLightPlate2,
                    Rez.Drawables.ShadowSlantedLargeLightPlate4, Rez.Drawables.ShadowSlantedLargeLightPlate6,
                    Rez.Drawables.ShadowSlantedLargeLightPlate8
                ];
            case 157: // Shadow Slanted Large Light Line
                return [
                    Rez.Drawables.ShadowSlantedLargeLightLine0, Rez.Drawables.ShadowSlantedLargeLightLine5
                ];
            case 158: // Shadow Slanted Large Regular Plate
                return [
                    Rez.Drawables.ShadowSlantedLargeRegularPlate0, Rez.Drawables.ShadowSlantedLargeRegularPlate2,
                    Rez.Drawables.ShadowSlantedLargeRegularPlate4, Rez.Drawables.ShadowSlantedLargeRegularPlate6,
                    Rez.Drawables.ShadowSlantedLargeRegularPlate8
                ];
            case 159: // Shadow Slanted Large Regular Line
                return [
                    Rez.Drawables.ShadowSlantedLargeRegularLine0, Rez.Drawables.ShadowSlantedLargeRegularLine5
                ];
            case 160: // Shadow Slanted Large Bold Plate
                return [
                    Rez.Drawables.ShadowSlantedLargeBoldPlate0, Rez.Drawables.ShadowSlantedLargeBoldPlate2,
                    Rez.Drawables.ShadowSlantedLargeBoldPlate4, Rez.Drawables.ShadowSlantedLargeBoldPlate6,
                    Rez.Drawables.ShadowSlantedLargeBoldPlate8
                ];
            case 161: // Shadow Slanted Large Bold Line
                return [
                    Rez.Drawables.ShadowSlantedLargeBoldLine0, Rez.Drawables.ShadowSlantedLargeBoldLine5
                ];
            case 162: // Shadow Upright Small Light Plate
                return [
                    Rez.Drawables.ShadowUprightSmallLightPlate0, Rez.Drawables.ShadowUprightSmallLightPlate2,
                    Rez.Drawables.ShadowUprightSmallLightPlate4, Rez.Drawables.ShadowUprightSmallLightPlate6,
                    Rez.Drawables.ShadowUprightSmallLightPlate8
                ];
            case 163: // Shadow Upright Small Light Line
                return [
                    Rez.Drawables.ShadowUprightSmallLightLine0, Rez.Drawables.ShadowUprightSmallLightLine5
                ];
            case 164: // Shadow Upright Small Regular Plate
                return [
                    Rez.Drawables.ShadowUprightSmallRegularPlate0, Rez.Drawables.ShadowUprightSmallRegularPlate2,
                    Rez.Drawables.ShadowUprightSmallRegularPlate4, Rez.Drawables.ShadowUprightSmallRegularPlate6,
                    Rez.Drawables.ShadowUprightSmallRegularPlate8
                ];
            case 165: // Shadow Upright Small Regular Line
                return [
                    Rez.Drawables.ShadowUprightSmallRegularLine0, Rez.Drawables.ShadowUprightSmallRegularLine5
                ];
            case 166: // Shadow Upright Small Bold Plate
                return [
                    Rez.Drawables.ShadowUprightSmallBoldPlate0, Rez.Drawables.ShadowUprightSmallBoldPlate2,
                    Rez.Drawables.ShadowUprightSmallBoldPlate4, Rez.Drawables.ShadowUprightSmallBoldPlate6,
                    Rez.Drawables.ShadowUprightSmallBoldPlate8
                ];
            case 167: // Shadow Upright Small Bold Line
                return [
                    Rez.Drawables.ShadowUprightSmallBoldLine0, Rez.Drawables.ShadowUprightSmallBoldLine5
                ];
            case 168: // Shadow Upright Medium Light Plate
                return [
                    Rez.Drawables.ShadowUprightMediumLightPlate0, Rez.Drawables.ShadowUprightMediumLightPlate2,
                    Rez.Drawables.ShadowUprightMediumLightPlate4, Rez.Drawables.ShadowUprightMediumLightPlate6,
                    Rez.Drawables.ShadowUprightMediumLightPlate8
                ];
            case 169: // Shadow Upright Medium Light Line
                return [
                    Rez.Drawables.ShadowUprightMediumLightLine0, Rez.Drawables.ShadowUprightMediumLightLine5
                ];
            case 170: // Shadow Upright Medium Regular Plate
                return [
                    Rez.Drawables.ShadowUprightMediumRegularPlate0, Rez.Drawables.ShadowUprightMediumRegularPlate2,
                    Rez.Drawables.ShadowUprightMediumRegularPlate4, Rez.Drawables.ShadowUprightMediumRegularPlate6,
                    Rez.Drawables.ShadowUprightMediumRegularPlate8
                ];
            case 171: // Shadow Upright Medium Regular Line
                return [
                    Rez.Drawables.ShadowUprightMediumRegularLine0, Rez.Drawables.ShadowUprightMediumRegularLine5
                ];
            case 172: // Shadow Upright Medium Bold Plate
                return [
                    Rez.Drawables.ShadowUprightMediumBoldPlate0, Rez.Drawables.ShadowUprightMediumBoldPlate2,
                    Rez.Drawables.ShadowUprightMediumBoldPlate4, Rez.Drawables.ShadowUprightMediumBoldPlate6,
                    Rez.Drawables.ShadowUprightMediumBoldPlate8
                ];
            case 173: // Shadow Upright Medium Bold Line
                return [
                    Rez.Drawables.ShadowUprightMediumBoldLine0, Rez.Drawables.ShadowUprightMediumBoldLine5
                ];
            case 174: // Shadow Upright Large Light Plate
                return [
                    Rez.Drawables.ShadowUprightLargeLightPlate0, Rez.Drawables.ShadowUprightLargeLightPlate2,
                    Rez.Drawables.ShadowUprightLargeLightPlate4, Rez.Drawables.ShadowUprightLargeLightPlate6,
                    Rez.Drawables.ShadowUprightLargeLightPlate8
                ];
            case 175: // Shadow Upright Large Light Line
                return [
                    Rez.Drawables.ShadowUprightLargeLightLine0, Rez.Drawables.ShadowUprightLargeLightLine5
                ];
            case 176: // Shadow Upright Large Regular Plate
                return [
                    Rez.Drawables.ShadowUprightLargeRegularPlate0, Rez.Drawables.ShadowUprightLargeRegularPlate2,
                    Rez.Drawables.ShadowUprightLargeRegularPlate4, Rez.Drawables.ShadowUprightLargeRegularPlate6,
                    Rez.Drawables.ShadowUprightLargeRegularPlate8
                ];
            case 177: // Shadow Upright Large Regular Line
                return [
                    Rez.Drawables.ShadowUprightLargeRegularLine0, Rez.Drawables.ShadowUprightLargeRegularLine5
                ];
            case 178: // Shadow Upright Large Bold Plate
                return [
                    Rez.Drawables.ShadowUprightLargeBoldPlate0, Rez.Drawables.ShadowUprightLargeBoldPlate2,
                    Rez.Drawables.ShadowUprightLargeBoldPlate4, Rez.Drawables.ShadowUprightLargeBoldPlate6,
                    Rez.Drawables.ShadowUprightLargeBoldPlate8
                ];
            case 179: // Shadow Upright Large Bold Line
                return [
                    Rez.Drawables.ShadowUprightLargeBoldLine0, Rez.Drawables.ShadowUprightLargeBoldLine5
                ];
            case 180: // Halftone Slanted Small Light Plate
                return [
                    Rez.Drawables.HalftoneSlantedSmallLightPlate0, Rez.Drawables.HalftoneSlantedSmallLightPlate2,
                    Rez.Drawables.HalftoneSlantedSmallLightPlate4, Rez.Drawables.HalftoneSlantedSmallLightPlate6,
                    Rez.Drawables.HalftoneSlantedSmallLightPlate8
                ];
            case 181: // Halftone Slanted Small Light Line
                return [
                    Rez.Drawables.HalftoneSlantedSmallLightLine0, Rez.Drawables.HalftoneSlantedSmallLightLine5
                ];
            case 182: // Halftone Slanted Small Regular Plate
                return [
                    Rez.Drawables.HalftoneSlantedSmallRegularPlate0, Rez.Drawables.HalftoneSlantedSmallRegularPlate2,
                    Rez.Drawables.HalftoneSlantedSmallRegularPlate4, Rez.Drawables.HalftoneSlantedSmallRegularPlate6,
                    Rez.Drawables.HalftoneSlantedSmallRegularPlate8
                ];
            case 183: // Halftone Slanted Small Regular Line
                return [
                    Rez.Drawables.HalftoneSlantedSmallRegularLine0, Rez.Drawables.HalftoneSlantedSmallRegularLine5
                ];
            case 184: // Halftone Slanted Small Bold Plate
                return [
                    Rez.Drawables.HalftoneSlantedSmallBoldPlate0, Rez.Drawables.HalftoneSlantedSmallBoldPlate2,
                    Rez.Drawables.HalftoneSlantedSmallBoldPlate4, Rez.Drawables.HalftoneSlantedSmallBoldPlate6,
                    Rez.Drawables.HalftoneSlantedSmallBoldPlate8
                ];
            case 185: // Halftone Slanted Small Bold Line
                return [
                    Rez.Drawables.HalftoneSlantedSmallBoldLine0, Rez.Drawables.HalftoneSlantedSmallBoldLine5
                ];
            case 186: // Halftone Slanted Medium Light Plate
                return [
                    Rez.Drawables.HalftoneSlantedMediumLightPlate0, Rez.Drawables.HalftoneSlantedMediumLightPlate2,
                    Rez.Drawables.HalftoneSlantedMediumLightPlate4, Rez.Drawables.HalftoneSlantedMediumLightPlate6,
                    Rez.Drawables.HalftoneSlantedMediumLightPlate8
                ];
            case 187: // Halftone Slanted Medium Light Line
                return [
                    Rez.Drawables.HalftoneSlantedMediumLightLine0, Rez.Drawables.HalftoneSlantedMediumLightLine5
                ];
            case 188: // Halftone Slanted Medium Regular Plate
                return [
                    Rez.Drawables.HalftoneSlantedMediumRegularPlate0, Rez.Drawables.HalftoneSlantedMediumRegularPlate2,
                    Rez.Drawables.HalftoneSlantedMediumRegularPlate4, Rez.Drawables.HalftoneSlantedMediumRegularPlate6,
                    Rez.Drawables.HalftoneSlantedMediumRegularPlate8
                ];
            case 189: // Halftone Slanted Medium Regular Line
                return [
                    Rez.Drawables.HalftoneSlantedMediumRegularLine0, Rez.Drawables.HalftoneSlantedMediumRegularLine5
                ];
            case 190: // Halftone Slanted Medium Bold Plate
                return [
                    Rez.Drawables.HalftoneSlantedMediumBoldPlate0, Rez.Drawables.HalftoneSlantedMediumBoldPlate2,
                    Rez.Drawables.HalftoneSlantedMediumBoldPlate4, Rez.Drawables.HalftoneSlantedMediumBoldPlate6,
                    Rez.Drawables.HalftoneSlantedMediumBoldPlate8
                ];
            case 191: // Halftone Slanted Medium Bold Line
                return [
                    Rez.Drawables.HalftoneSlantedMediumBoldLine0, Rez.Drawables.HalftoneSlantedMediumBoldLine5
                ];
            case 192: // Halftone Slanted Large Light Plate
                return [
                    Rez.Drawables.HalftoneSlantedLargeLightPlate0, Rez.Drawables.HalftoneSlantedLargeLightPlate2,
                    Rez.Drawables.HalftoneSlantedLargeLightPlate4, Rez.Drawables.HalftoneSlantedLargeLightPlate6,
                    Rez.Drawables.HalftoneSlantedLargeLightPlate8
                ];
            case 193: // Halftone Slanted Large Light Line
                return [
                    Rez.Drawables.HalftoneSlantedLargeLightLine0, Rez.Drawables.HalftoneSlantedLargeLightLine5
                ];
            case 194: // Halftone Slanted Large Regular Plate
                return [
                    Rez.Drawables.HalftoneSlantedLargeRegularPlate0, Rez.Drawables.HalftoneSlantedLargeRegularPlate2,
                    Rez.Drawables.HalftoneSlantedLargeRegularPlate4, Rez.Drawables.HalftoneSlantedLargeRegularPlate6,
                    Rez.Drawables.HalftoneSlantedLargeRegularPlate8
                ];
            case 195: // Halftone Slanted Large Regular Line
                return [
                    Rez.Drawables.HalftoneSlantedLargeRegularLine0, Rez.Drawables.HalftoneSlantedLargeRegularLine5
                ];
            case 196: // Halftone Slanted Large Bold Plate
                return [
                    Rez.Drawables.HalftoneSlantedLargeBoldPlate0, Rez.Drawables.HalftoneSlantedLargeBoldPlate2,
                    Rez.Drawables.HalftoneSlantedLargeBoldPlate4, Rez.Drawables.HalftoneSlantedLargeBoldPlate6,
                    Rez.Drawables.HalftoneSlantedLargeBoldPlate8
                ];
            case 197: // Halftone Slanted Large Bold Line
                return [
                    Rez.Drawables.HalftoneSlantedLargeBoldLine0, Rez.Drawables.HalftoneSlantedLargeBoldLine5
                ];
            case 198: // Halftone Upright Small Light Plate
                return [
                    Rez.Drawables.HalftoneUprightSmallLightPlate0, Rez.Drawables.HalftoneUprightSmallLightPlate2,
                    Rez.Drawables.HalftoneUprightSmallLightPlate4, Rez.Drawables.HalftoneUprightSmallLightPlate6,
                    Rez.Drawables.HalftoneUprightSmallLightPlate8
                ];
            case 199: // Halftone Upright Small Light Line
                return [
                    Rez.Drawables.HalftoneUprightSmallLightLine0, Rez.Drawables.HalftoneUprightSmallLightLine5
                ];
            case 200: // Halftone Upright Small Regular Plate
                return [
                    Rez.Drawables.HalftoneUprightSmallRegularPlate0, Rez.Drawables.HalftoneUprightSmallRegularPlate2,
                    Rez.Drawables.HalftoneUprightSmallRegularPlate4, Rez.Drawables.HalftoneUprightSmallRegularPlate6,
                    Rez.Drawables.HalftoneUprightSmallRegularPlate8
                ];
            case 201: // Halftone Upright Small Regular Line
                return [
                    Rez.Drawables.HalftoneUprightSmallRegularLine0, Rez.Drawables.HalftoneUprightSmallRegularLine5
                ];
            case 202: // Halftone Upright Small Bold Plate
                return [
                    Rez.Drawables.HalftoneUprightSmallBoldPlate0, Rez.Drawables.HalftoneUprightSmallBoldPlate2,
                    Rez.Drawables.HalftoneUprightSmallBoldPlate4, Rez.Drawables.HalftoneUprightSmallBoldPlate6,
                    Rez.Drawables.HalftoneUprightSmallBoldPlate8
                ];
            case 203: // Halftone Upright Small Bold Line
                return [
                    Rez.Drawables.HalftoneUprightSmallBoldLine0, Rez.Drawables.HalftoneUprightSmallBoldLine5
                ];
            case 204: // Halftone Upright Medium Light Plate
                return [
                    Rez.Drawables.HalftoneUprightMediumLightPlate0, Rez.Drawables.HalftoneUprightMediumLightPlate2,
                    Rez.Drawables.HalftoneUprightMediumLightPlate4, Rez.Drawables.HalftoneUprightMediumLightPlate6,
                    Rez.Drawables.HalftoneUprightMediumLightPlate8
                ];
            case 205: // Halftone Upright Medium Light Line
                return [
                    Rez.Drawables.HalftoneUprightMediumLightLine0, Rez.Drawables.HalftoneUprightMediumLightLine5
                ];
            case 206: // Halftone Upright Medium Regular Plate
                return [
                    Rez.Drawables.HalftoneUprightMediumRegularPlate0, Rez.Drawables.HalftoneUprightMediumRegularPlate2,
                    Rez.Drawables.HalftoneUprightMediumRegularPlate4, Rez.Drawables.HalftoneUprightMediumRegularPlate6,
                    Rez.Drawables.HalftoneUprightMediumRegularPlate8
                ];
            case 207: // Halftone Upright Medium Regular Line
                return [
                    Rez.Drawables.HalftoneUprightMediumRegularLine0, Rez.Drawables.HalftoneUprightMediumRegularLine5
                ];
            case 208: // Halftone Upright Medium Bold Plate
                return [
                    Rez.Drawables.HalftoneUprightMediumBoldPlate0, Rez.Drawables.HalftoneUprightMediumBoldPlate2,
                    Rez.Drawables.HalftoneUprightMediumBoldPlate4, Rez.Drawables.HalftoneUprightMediumBoldPlate6,
                    Rez.Drawables.HalftoneUprightMediumBoldPlate8
                ];
            case 209: // Halftone Upright Medium Bold Line
                return [
                    Rez.Drawables.HalftoneUprightMediumBoldLine0, Rez.Drawables.HalftoneUprightMediumBoldLine5
                ];
            case 210: // Halftone Upright Large Light Plate
                return [
                    Rez.Drawables.HalftoneUprightLargeLightPlate0, Rez.Drawables.HalftoneUprightLargeLightPlate2,
                    Rez.Drawables.HalftoneUprightLargeLightPlate4, Rez.Drawables.HalftoneUprightLargeLightPlate6,
                    Rez.Drawables.HalftoneUprightLargeLightPlate8
                ];
            case 211: // Halftone Upright Large Light Line
                return [
                    Rez.Drawables.HalftoneUprightLargeLightLine0, Rez.Drawables.HalftoneUprightLargeLightLine5
                ];
            case 212: // Halftone Upright Large Regular Plate
                return [
                    Rez.Drawables.HalftoneUprightLargeRegularPlate0, Rez.Drawables.HalftoneUprightLargeRegularPlate2,
                    Rez.Drawables.HalftoneUprightLargeRegularPlate4, Rez.Drawables.HalftoneUprightLargeRegularPlate6,
                    Rez.Drawables.HalftoneUprightLargeRegularPlate8
                ];
            case 213: // Halftone Upright Large Regular Line
                return [
                    Rez.Drawables.HalftoneUprightLargeRegularLine0, Rez.Drawables.HalftoneUprightLargeRegularLine5
                ];
            case 214: // Halftone Upright Large Bold Plate
                return [
                    Rez.Drawables.HalftoneUprightLargeBoldPlate0, Rez.Drawables.HalftoneUprightLargeBoldPlate2,
                    Rez.Drawables.HalftoneUprightLargeBoldPlate4, Rez.Drawables.HalftoneUprightLargeBoldPlate6,
                    Rez.Drawables.HalftoneUprightLargeBoldPlate8
                ];
            case 215: // Halftone Upright Large Bold Line
                return [
                    Rez.Drawables.HalftoneUprightLargeBoldLine0, Rez.Drawables.HalftoneUprightLargeBoldLine5
                ];
            case 216: // Nagare Slanted Small Light Plate
                return [
                    Rez.Drawables.NagareSlantedSmallLightInk0, Rez.Drawables.NagareSlantedSmallLightInk2,
                    Rez.Drawables.NagareSlantedSmallLightInk4, Rez.Drawables.NagareSlantedSmallLightInk6,
                    Rez.Drawables.NagareSlantedSmallLightInk8
                ];
            case 217: // Nagare Slanted Small Light Line
                return [
                    Rez.Drawables.NagareSlantedSmallLightLine0, Rez.Drawables.NagareSlantedSmallLightLine5
                ];
            case 218: // Nagare Slanted Small Regular Plate
                return [
                    Rez.Drawables.NagareSlantedSmallRegularInk0, Rez.Drawables.NagareSlantedSmallRegularInk2,
                    Rez.Drawables.NagareSlantedSmallRegularInk4, Rez.Drawables.NagareSlantedSmallRegularInk6,
                    Rez.Drawables.NagareSlantedSmallRegularInk8
                ];
            case 219: // Nagare Slanted Small Regular Line
                return [
                    Rez.Drawables.NagareSlantedSmallRegularLine0, Rez.Drawables.NagareSlantedSmallRegularLine5
                ];
            case 220: // Nagare Slanted Small Bold Plate
                return [
                    Rez.Drawables.NagareSlantedSmallBoldInk0, Rez.Drawables.NagareSlantedSmallBoldInk2,
                    Rez.Drawables.NagareSlantedSmallBoldInk4, Rez.Drawables.NagareSlantedSmallBoldInk6,
                    Rez.Drawables.NagareSlantedSmallBoldInk8
                ];
            case 221: // Nagare Slanted Small Bold Line
                return [
                    Rez.Drawables.NagareSlantedSmallBoldLine0, Rez.Drawables.NagareSlantedSmallBoldLine5
                ];
            case 222: // Nagare Slanted Medium Light Plate
                return [
                    Rez.Drawables.NagareSlantedMediumLightInk0, Rez.Drawables.NagareSlantedMediumLightInk2,
                    Rez.Drawables.NagareSlantedMediumLightInk4, Rez.Drawables.NagareSlantedMediumLightInk6,
                    Rez.Drawables.NagareSlantedMediumLightInk8
                ];
            case 223: // Nagare Slanted Medium Light Line
                return [
                    Rez.Drawables.NagareSlantedMediumLightLine0, Rez.Drawables.NagareSlantedMediumLightLine5
                ];
            case 224: // Nagare Slanted Medium Regular Plate
                return [
                    Rez.Drawables.NagareSlantedMediumRegularInk0, Rez.Drawables.NagareSlantedMediumRegularInk2,
                    Rez.Drawables.NagareSlantedMediumRegularInk4, Rez.Drawables.NagareSlantedMediumRegularInk6,
                    Rez.Drawables.NagareSlantedMediumRegularInk8
                ];
            case 225: // Nagare Slanted Medium Regular Line
                return [
                    Rez.Drawables.NagareSlantedMediumRegularLine0, Rez.Drawables.NagareSlantedMediumRegularLine5
                ];
            case 226: // Nagare Slanted Medium Bold Plate
                return [
                    Rez.Drawables.NagareSlantedMediumBoldInk0, Rez.Drawables.NagareSlantedMediumBoldInk2,
                    Rez.Drawables.NagareSlantedMediumBoldInk4, Rez.Drawables.NagareSlantedMediumBoldInk6,
                    Rez.Drawables.NagareSlantedMediumBoldInk8
                ];
            case 227: // Nagare Slanted Medium Bold Line
                return [
                    Rez.Drawables.NagareSlantedMediumBoldLine0, Rez.Drawables.NagareSlantedMediumBoldLine5
                ];
            case 228: // Nagare Slanted Large Light Plate
                return [
                    Rez.Drawables.NagareSlantedLargeLightInk0, Rez.Drawables.NagareSlantedLargeLightInk2,
                    Rez.Drawables.NagareSlantedLargeLightInk4, Rez.Drawables.NagareSlantedLargeLightInk6,
                    Rez.Drawables.NagareSlantedLargeLightInk8
                ];
            case 229: // Nagare Slanted Large Light Line
                return [
                    Rez.Drawables.NagareSlantedLargeLightLine0, Rez.Drawables.NagareSlantedLargeLightLine5
                ];
            case 230: // Nagare Slanted Large Regular Plate
                return [
                    Rez.Drawables.NagareSlantedLargeRegularInk0, Rez.Drawables.NagareSlantedLargeRegularInk2,
                    Rez.Drawables.NagareSlantedLargeRegularInk4, Rez.Drawables.NagareSlantedLargeRegularInk6,
                    Rez.Drawables.NagareSlantedLargeRegularInk8
                ];
            case 231: // Nagare Slanted Large Regular Line
                return [
                    Rez.Drawables.NagareSlantedLargeRegularLine0, Rez.Drawables.NagareSlantedLargeRegularLine5
                ];
            case 232: // Nagare Slanted Large Bold Plate
                return [
                    Rez.Drawables.NagareSlantedLargeBoldInk0, Rez.Drawables.NagareSlantedLargeBoldInk2,
                    Rez.Drawables.NagareSlantedLargeBoldInk4, Rez.Drawables.NagareSlantedLargeBoldInk6,
                    Rez.Drawables.NagareSlantedLargeBoldInk8
                ];
            case 233: // Nagare Slanted Large Bold Line
                return [
                    Rez.Drawables.NagareSlantedLargeBoldLine0, Rez.Drawables.NagareSlantedLargeBoldLine5
                ];
        }
        return [];
    }

    // 時のグラデーション。大きさごとに、Sun.mc の Sky の順、続けて配色の順
    const SKIES = [
        [Rez.Drawables.SkyDawnSmall, Rez.Drawables.SkyDaySmall, Rez.Drawables.SkyDuskSmall, Rez.Drawables.SkyNightSmall, Rez.Drawables.SkyOceanSmall, Rez.Drawables.SkyAuroraSmall, Rez.Drawables.SkyForestSmall, Rez.Drawables.SkyFlameSmall, Rez.Drawables.SkySakuraSmall, Rez.Drawables.SkyMonoSmall, Rez.Drawables.SkyBlackSmall, Rez.Drawables.SkyWhitestoneSmall, Rez.Drawables.SkyTealGreenSmall, Rez.Drawables.SkyRedPinkSmall],
        [Rez.Drawables.SkyDawnMedium, Rez.Drawables.SkyDayMedium, Rez.Drawables.SkyDuskMedium, Rez.Drawables.SkyNightMedium, Rez.Drawables.SkyOceanMedium, Rez.Drawables.SkyAuroraMedium, Rez.Drawables.SkyForestMedium, Rez.Drawables.SkyFlameMedium, Rez.Drawables.SkySakuraMedium, Rez.Drawables.SkyMonoMedium, Rez.Drawables.SkyBlackMedium, Rez.Drawables.SkyWhitestoneMedium, Rez.Drawables.SkyTealGreenMedium, Rez.Drawables.SkyRedPinkMedium],
        [Rez.Drawables.SkyDawnLarge, Rez.Drawables.SkyDayLarge, Rez.Drawables.SkyDuskLarge, Rez.Drawables.SkyNightLarge, Rez.Drawables.SkyOceanLarge, Rez.Drawables.SkyAuroraLarge, Rez.Drawables.SkyForestLarge, Rez.Drawables.SkyFlameLarge, Rez.Drawables.SkySakuraLarge, Rez.Drawables.SkyMonoLarge, Rez.Drawables.SkyBlackLarge, Rez.Drawables.SkyWhitestoneLarge, Rez.Drawables.SkyTealGreenLarge, Rez.Drawables.SkyRedPinkLarge],
    ] as Array<Array<ResourceId>>;

    // 配色ごとの、アイコンの色
    const PALETTE_COLORS = [0x4CC6F0, 0x4FD6B8, 0x6FD865, 0xFF8A33, 0xFF8FBC, 0xC3C9D2, 0xE5EC62, 0xB4D6E3, 0x66BDB0, 0xEE8A7C] as Array<Number>;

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
        [0x858A8F, 0xCDD45A, 0xF7FD7C],
        [0x7FB0C6, 0xC2DBE5, 0xF4F6F8],
        [0x2F9292, 0x80C8A4, 0xECF1BB],
        [0xDC6A60, 0xEC9257, 0xF8C454],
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
