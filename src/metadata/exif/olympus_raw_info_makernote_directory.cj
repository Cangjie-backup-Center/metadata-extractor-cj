/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusRawInfoMakernoteDirectory <: Directory {
    
    private static let _class_Name = "OlympusRawInfoMakernoteDirectory"

    public func getClassName():String {
        return _class_Name
    }

    public static let TagRawInfoVersion : Int32 = 0x0000

    public static let TagWbRbLevelsUsed : Int32 = 0x0100

    public static let TagWbRbLevelsAuto : Int32 = 0x0110

    public static let TagWbRbLevelsShade : Int32 = 0x0120

    public static let TagWbRbLevelsCloudy : Int32 = 0x0121

    public static let TagWbRbLevelsFineWeather : Int32 = 0x0122

    public static let TagWbRbLevelsTungsten : Int32 = 0x0123

    public static let TagWbRbLevelsEveningSunlight : Int32 = 0x0124

    public static let TagWbRbLevelsDaylightFluor : Int32 = 0x0130

    public static let TagWbRbLevelsDayWhiteFluor : Int32 = 0x0131

    public static let TagWbRbLevelsCoolWhiteFluor : Int32 = 0x0132

    public static let TagWbRbLevelsWhiteFluorescent : Int32 = 0x0133

    public static let TagColorMatrix2 : Int32 = 0x0200

    public static let TagCoringFilter : Int32 = 0x0310

    public static let TagCoringValues : Int32 = 0x0311

    public static let TagBlackLevel2 : Int32 = 0x0600

    public static let TagYCbCrCoefficients : Int32 = 0x0601

    public static let TagValidPixelDepth : Int32 = 0x0611

    public static let TagCropLeft : Int32 = 0x0612

    public static let TagCropTop : Int32 = 0x0613

    public static let TagCropWidth : Int32 = 0x0614

    public static let TagCropHeight : Int32 = 0x0615

    public static let TagLightSource : Int32 = 0x1000

    public static let TagWhiteBalanceComp : Int32 = 0x1001

    public static let TagSaturationSetting : Int32 = 0x1010

    public static let TagHueSetting : Int32 = 0x1011

    public static let TagContrastSetting : Int32 = 0x1012

    public static let TagSharpnessSetting : Int32 = 0x1013

    public static let TagCmExposureCompensation : Int32 = 0x2000

    public static let TagCmWhiteBalance : Int32 = 0x2001

    public static let TagCmWhiteBalanceComp : Int32 = 0x2002

    public static let TagCmWhiteBalanceGrayPoint : Int32 = 0x2010

    public static let TagCmSaturation : Int32 = 0x2020

    public static let TagCmHue : Int32 = 0x2021

    public static let TagCmContrast : Int32 = 0x2022

    public static let TagCmSharpness : Int32 = 0x2023

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TagRawInfoVersion, "Raw Info Version")
        _tagNameMap.add(TagWbRbLevelsUsed, "WB RB Levels Used")
        _tagNameMap.add(TagWbRbLevelsAuto, "WB RB Levels Auto")
        _tagNameMap.add(TagWbRbLevelsShade, "WB RB Levels Shade")
        _tagNameMap.add(TagWbRbLevelsCloudy, "WB RB Levels Cloudy")
        _tagNameMap.add(TagWbRbLevelsFineWeather, "WB RB Levels Fine Weather")
        _tagNameMap.add(TagWbRbLevelsTungsten, "WB RB Levels Tungsten")
        _tagNameMap.add(TagWbRbLevelsEveningSunlight, "WB RB Levels Evening Sunlight")
        _tagNameMap.add(TagWbRbLevelsDaylightFluor, "WB RB Levels Daylight Fluor")
        _tagNameMap.add(TagWbRbLevelsDayWhiteFluor, "WB RB Levels Day White Fluor")
        _tagNameMap.add(TagWbRbLevelsCoolWhiteFluor, "WB RB Levels Cool White Fluor")
        _tagNameMap.add(TagWbRbLevelsWhiteFluorescent, "WB RB Levels White Fluorescent")
        _tagNameMap.add(TagColorMatrix2, "Color Matrix 2")
        _tagNameMap.add(TagCoringFilter, "Coring Filter")
        _tagNameMap.add(TagCoringValues, "Coring Values")
        _tagNameMap.add(TagBlackLevel2, "Black Level 2")
        _tagNameMap.add(TagYCbCrCoefficients, "YCbCrCoefficients")
        _tagNameMap.add(TagValidPixelDepth, "Valid Pixel Depth")
        _tagNameMap.add(TagCropLeft, "Crop Left")
        _tagNameMap.add(TagCropTop, "Crop Top")
        _tagNameMap.add(TagCropWidth, "Crop Width")
        _tagNameMap.add(TagCropHeight, "Crop Height")
        _tagNameMap.add(TagLightSource, "Light Source")
        _tagNameMap.add(TagWhiteBalanceComp, "White Balance Comp")
        _tagNameMap.add(TagSaturationSetting, "Saturation Setting")
        _tagNameMap.add(TagHueSetting, "Hue Setting")
        _tagNameMap.add(TagContrastSetting, "Contrast Setting")
        _tagNameMap.add(TagSharpnessSetting, "Sharpness Setting")
        _tagNameMap.add(TagCmExposureCompensation, "CM Exposure Compensation")
        _tagNameMap.add(TagCmWhiteBalance, "CM White Balance")
        _tagNameMap.add(TagCmWhiteBalanceComp, "CM White Balance Comp")
        _tagNameMap.add(TagCmWhiteBalanceGrayPoint, "CM White Balance Gray Point")
        _tagNameMap.add(TagCmSaturation, "CM Saturation")
        _tagNameMap.add(TagCmHue, "CM Hue")
        _tagNameMap.add(TagCmContrast, "CM Contrast")
        _tagNameMap.add(TagCmSharpness, "CM Sharpness")
    }

    public init() {
        super()
        this.setDescriptor(OlympusRawInfoMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Olympus Raw Info"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
