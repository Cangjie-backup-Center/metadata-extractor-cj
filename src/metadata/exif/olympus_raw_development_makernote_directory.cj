/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusRawDevelopmentMakernoteDirectory <: Directory {
    
    private static let _class_Name = "OlympusRawDevelopmentMakernoteDirectory"

    public func getClassName():String {
        return _class_Name
    }
    
    public static let TagRawDevVersion : Int32 = 0x0000

    public static let TagRawDevExposureBiasValue : Int32 = 0x0100

    public static let TagRawDevWhiteBalanceValue : Int32 = 0x0101

    public static let TagRawDevWbFineAdjustment : Int32 = 0x0102

    public static let TagRawDevGrayPoint : Int32 = 0x0103

    public static let TagRawDevSaturationEmphasis : Int32 = 0x0104

    public static let TagRawDevMemoryColorEmphasis : Int32 = 0x0105

    public static let TagRawDevContrastValue : Int32 = 0x0106

    public static let TagRawDevSharpnessValue : Int32 = 0x0107

    public static let TagRawDevColorSpace : Int32 = 0x0108

    public static let TagRawDevEngine : Int32 = 0x0109

    public static let TagRawDevNoiseReduction : Int32 = 0x010a

    public static let TagRawDevEditStatus : Int32 = 0x010b

    public static let TagRawDevSettings : Int32 = 0x010c

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TagRawDevVersion, "Raw Dev Version")
        _tagNameMap.add(TagRawDevExposureBiasValue, "Raw Dev Exposure Bias Value")
        _tagNameMap.add(TagRawDevWhiteBalanceValue, "Raw Dev White Balance Value")
        _tagNameMap.add(TagRawDevWbFineAdjustment, "Raw Dev WB Fine Adjustment")
        _tagNameMap.add(TagRawDevGrayPoint, "Raw Dev Gray Point")
        _tagNameMap.add(TagRawDevSaturationEmphasis, "Raw Dev Saturation Emphasis")
        _tagNameMap.add(TagRawDevMemoryColorEmphasis, "Raw Dev Memory Color Emphasis")
        _tagNameMap.add(TagRawDevContrastValue, "Raw Dev Contrast Value")
        _tagNameMap.add(TagRawDevSharpnessValue, "Raw Dev Sharpness Value")
        _tagNameMap.add(TagRawDevColorSpace, "Raw Dev Color Space")
        _tagNameMap.add(TagRawDevEngine, "Raw Dev Engine")
        _tagNameMap.add(TagRawDevNoiseReduction, "Raw Dev Noise Reduction")
        _tagNameMap.add(TagRawDevEditStatus, "Raw Dev Edit Status")
        _tagNameMap.add(TagRawDevSettings, "Raw Dev Settings")
    }

    public init() {
        super()
        this.setDescriptor(OlympusRawDevelopmentMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Olympus Raw Development"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
