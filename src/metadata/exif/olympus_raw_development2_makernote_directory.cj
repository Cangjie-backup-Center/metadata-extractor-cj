/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusRawDevelopment2MakernoteDirectory <: Directory {
    
    private static let _class_Name = "OlympusRawDevelopment2MakernoteDirectory"

    public func getClassName():String {
        return _class_Name
    }
    
    public static let TagRawDevVersion : Int32 = 0x0000

    public static let TagRawDevExposureBiasValue : Int32 = 0x0100

    public static let TagRawDevWhiteBalance : Int32 = 0x0101

    public static let TagRawDevWhiteBalanceValue : Int32 = 0x0102

    public static let TagRawDevWbFineAdjustment : Int32 = 0x0103

    public static let TagRawDevGrayPoint : Int32 = 0x0104

    public static let TagRawDevContrastValue : Int32 = 0x0105

    public static let TagRawDevSharpnessValue : Int32 = 0x0106

    public static let TagRawDevSaturationEmphasis : Int32 = 0x0107

    public static let TagRawDevMemoryColorEmphasis : Int32 = 0x0108

    public static let TagRawDevColorSpace : Int32 = 0x0109

    public static let TagRawDevNoiseReduction : Int32 = 0x010a

    public static let TagRawDevEngine : Int32 = 0x010b

    public static let TagRawDevPictureMode : Int32 = 0x010c

    public static let TagRawDevPmSaturation : Int32 = 0x010d

    public static let TagRawDevPmContrast : Int32 = 0x010e

    public static let TagRawDevPmSharpness : Int32 = 0x010f

    public static let TagRawDevPmBwFilter : Int32 = 0x0110

    public static let TagRawDevPmPictureTone : Int32 = 0x0111

    public static let TagRawDevGradation : Int32 = 0x0112

    public static let TagRawDevSaturation3 : Int32 = 0x0113

    public static let TagRawDevAutoGradation : Int32 = 0x0119

    public static let TagRawDevPmNoiseFilter : Int32 = 0x0120

    public static let TagRawDevArtFilter : Int32 = 0x0121

    private static let _tagNameMap: HashMap<Int32, String> = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TagRawDevVersion, "Raw Dev Version")
        _tagNameMap.add(TagRawDevExposureBiasValue, "Raw Dev Exposure Bias Value")
        _tagNameMap.add(TagRawDevWhiteBalance, "Raw Dev White Balance")
        _tagNameMap.add(TagRawDevWhiteBalanceValue, "Raw Dev White Balance Value")
        _tagNameMap.add(TagRawDevWbFineAdjustment, "Raw Dev WB Fine Adjustment")
        _tagNameMap.add(TagRawDevGrayPoint, "Raw Dev Gray Point")
        _tagNameMap.add(TagRawDevContrastValue, "Raw Dev Contrast Value")
        _tagNameMap.add(TagRawDevSharpnessValue, "Raw Dev Sharpness Value")
        _tagNameMap.add(TagRawDevSaturationEmphasis, "Raw Dev Saturation Emphasis")
        _tagNameMap.add(TagRawDevMemoryColorEmphasis, "Raw Dev Memory Color Emphasis")
        _tagNameMap.add(TagRawDevColorSpace, "Raw Dev Color Space")
        _tagNameMap.add(TagRawDevNoiseReduction, "Raw Dev Noise Reduction")
        _tagNameMap.add(TagRawDevEngine, "Raw Dev Engine")
        _tagNameMap.add(TagRawDevPictureMode, "Raw Dev Picture Mode")
        _tagNameMap.add(TagRawDevPmSaturation, "Raw Dev PM Saturation")
        _tagNameMap.add(TagRawDevPmContrast, "Raw Dev PM Contrast")
        _tagNameMap.add(TagRawDevPmSharpness, "Raw Dev PM Sharpness")
        _tagNameMap.add(TagRawDevPmBwFilter, "Raw Dev PM BW Filter")
        _tagNameMap.add(TagRawDevPmPictureTone, "Raw Dev PM Picture Tone")
        _tagNameMap.add(TagRawDevGradation, "Raw Dev Gradation")
        _tagNameMap.add(TagRawDevSaturation3, "Raw Dev Saturation 3")
        _tagNameMap.add(TagRawDevAutoGradation, "Raw Dev Auto Gradation")
        _tagNameMap.add(TagRawDevPmNoiseFilter, "Raw Dev PM Noise Filter")
        _tagNameMap.add(TagRawDevArtFilter, "Raw Dev Art Filter")
    }

    public init() {
        super()
        this.setDescriptor(OlympusRawDevelopment2MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Olympus Raw Development 2"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
