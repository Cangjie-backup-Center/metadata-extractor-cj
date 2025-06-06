/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class SonyType1MakernoteDirectory <: Directory {

    private static let _class_Name = "SonyType1MakernoteDirectory"

    public static let TAG_CAMERA_INFO: Int32 = 0x0010
    public static let TAG_FOCUS_INFO: Int32 = 0x0020

    public static let TAG_9050A: Int32 = 0x0030
    public static let TAG_9050B: Int32 = 0x9050
    public static let TAG_9050C: Int32 = 0x0040

    public static let TAG_IMAGE_QUALITY: Int32 = 0x0102
    public static let TAG_FLASH_EXPOSURE_COMP: Int32 = 0x0104
    public static let TAG_TELECONVERTER: Int32 = 0x0105

    public static let TAG_WHITE_BALANCE_FINE_TUNE: Int32 = 0x0112
    public static let TAG_CAMERA_SETTINGS: Int32 = 0x0114
    public static let TAG_WHITE_BALANCE: Int32 = 0x0115
    public static let TAG_EXTRA_INFO: Int32 = 0x0116

    public static let TAG_PRINT_IMAGE_MATCHING_INFO: Int32 = 0x0E00

    public static let TAG_MULTI_BURST_MODE: Int32 = 0x1000
    public static let TAG_MULTI_BURST_IMAGE_WIDTH: Int32 = 0x1001
    public static let TAG_MULTI_BURST_IMAGE_HEIGHT: Int32 = 0x1002
    public static let TAG_PANORAMA: Int32 = 0x1003

    public static let TAG_PREVIEW_IMAGE: Int32 = 0x2001
    public static let TAG_RATING: Int32 = 0x2002
    public static let TAG_CONTRAST: Int32 = 0x2004
    public static let TAG_SATURATION: Int32 = 0x2005
    public static let TAG_SHARPNESS: Int32 = 0x2006
    public static let TAG_BRIGHTNESS: Int32 = 0x2007
    public static let TAG_LONG_EXPOSURE_NOISE_REDUCTION: Int32 = 0x2008
    public static let TAG_HIGH_ISO_NOISE_REDUCTION: Int32 = 0x2009

    public static let TAG_HDR: Int32 = 0x200a
    public static let TAG_MULTI_FRAME_NOISE_REDUCTION: Int32 = 0x200b
    public static let TAG_PICTURE_EFFECT: Int32 = 0x200e
    public static let TAG_SOFT_SKIN_EFFECT: Int32 = 0x200f

    public static let TAG_VIGNETTING_CORRECTION: Int32 = 0x2011
    public static let TAG_LATERAL_CHROMATIC_ABERRATION: Int32 = 0x2012
    public static let TAG_DISTORTION_CORRECTION: Int32 = 0x2013
    public static let TAG_WB_SHIFT_AMBER_MAGENTA: Int32 = 0x2014
    public static let TAG_AUTO_PORTRAIT_FRAMED: Int32 = 0x2016
    public static let TAG_FOCUS_MODE: Int32 = 0x201b
    public static let TAG_AF_POINT_SELECTED: Int32 = 0x201e

    public static let TAG_SHOT_INFO: Int32 = 0x3000

    public static let TAG_FILE_FORMAT: Int32 = 0xb000
    public static let TAG_SONY_MODEL_ID: Int32 = 0xb001

    public static let TAG_COLOR_MODE_SETTING: Int32 = 0xb020
    public static let TAG_COLOR_TEMPERATURE: Int32 = 0xb021
    public static let TAG_COLOR_COMPENSATION_FILTER: Int32 = 0xb022
    public static let TAG_SCENE_MODE: Int32 = 0xb023
    public static let TAG_ZONE_MATCHING: Int32 = 0xb024
    public static let TAG_DYNAMIC_RANGE_OPTIMISER: Int32 = 0xb025
    public static let TAG_IMAGE_STABILISATION: Int32 = 0xb026
    public static let TAG_LENS_ID: Int32 = 0xb027
    public static let TAG_MINOLTA_MAKERNOTE: Int32 = 0xb028
    public static let TAG_COLOR_MODE: Int32 = 0xb029
    public static let TAG_LENS_SPEC: Int32 = 0xb02a
    public static let TAG_FULL_IMAGE_SIZE: Int32 = 0xb02b
    public static let TAG_PREVIEW_IMAGE_SIZE: Int32 = 0xb02c

    public static let TAG_MACRO: Int32 = 0xb040
    public static let TAG_EXPOSURE_MODE: Int32 = 0xb041
    public static let TAG_FOCUS_MODE_2: Int32 = 0xb042
    public static let TAG_AF_MODE: Int32 = 0xb043
    public static let TAG_AF_ILLUMINATOR: Int32 = 0xb044
    public static let TAG_JPEG_QUALITY: Int32 = 0xb047
    public static let TAG_FLASH_LEVEL: Int32 = 0xb048
    public static let TAG_RELEASE_MODE: Int32 = 0xb049
    public static let TAG_SEQUENCE_NUMBER: Int32 = 0xb04a
    public static let TAG_ANTI_BLUR: Int32 = 0xb04b

    public static let TAG_LONG_EXPOSURE_NOISE_REDUCTION_OR_FOCUS_MODE: Int32 = 0xb04e
    public static let TAG_DYNAMIC_RANGE_OPTIMIZER: Int32 = 0xb04f

    public static let TAG_HIGH_ISO_NOISE_REDUCTION_2: Int32 = 0xb050
    public static let TAG_INTELLIGENT_AUTO: Int32 = 0xb052
    public static let TAG_WHITE_BALANCE_2: Int32 = 0xb054

    public static let TAG_NO_PRINT: Int32 = 0xFFFF

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_CAMERA_INFO, "Camera Info")
        _tagNameMap.add(TAG_FOCUS_INFO, "Focus Info")
        _tagNameMap.add(TAG_IMAGE_QUALITY, "Image Quality")
        _tagNameMap.add(TAG_FLASH_EXPOSURE_COMP, "Flash Exposure Compensation")
        _tagNameMap.add(TAG_TELECONVERTER, "Teleconverter Model")
        _tagNameMap.add(TAG_WHITE_BALANCE_FINE_TUNE, "White Balance Fine Tune Value")
        _tagNameMap.add(TAG_CAMERA_SETTINGS, "Camera Settings")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(TAG_EXTRA_INFO, "Extra Info")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print Image Matching (PIM) Info")
        _tagNameMap.add(TAG_MULTI_BURST_MODE, "Multi Burst Mode")
        _tagNameMap.add(TAG_MULTI_BURST_IMAGE_WIDTH, "Multi Burst Image Width")
        _tagNameMap.add(TAG_MULTI_BURST_IMAGE_HEIGHT, "Multi Burst Image Height")
        _tagNameMap.add(TAG_PANORAMA, "Panorama")
        _tagNameMap.add(TAG_PREVIEW_IMAGE, "Preview Image")
        _tagNameMap.add(TAG_RATING, "Rating")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_BRIGHTNESS, "Brightness")
        _tagNameMap.add(TAG_LONG_EXPOSURE_NOISE_REDUCTION, "Long Exposure Noise Reduction")
        _tagNameMap.add(TAG_HIGH_ISO_NOISE_REDUCTION, "High ISO Noise Reduction")
        _tagNameMap.add(TAG_HDR, "HDR")
        _tagNameMap.add(TAG_MULTI_FRAME_NOISE_REDUCTION, "Multi Frame Noise Reduction")
        _tagNameMap.add(TAG_PICTURE_EFFECT, "Picture Effect")
        _tagNameMap.add(TAG_SOFT_SKIN_EFFECT, "Soft Skin Effect")
        _tagNameMap.add(TAG_VIGNETTING_CORRECTION, "Vignetting Correction")
        _tagNameMap.add(TAG_LATERAL_CHROMATIC_ABERRATION, "Lateral Chromatic Aberration")
        _tagNameMap.add(TAG_DISTORTION_CORRECTION, "Distortion Correction")
        _tagNameMap.add(TAG_WB_SHIFT_AMBER_MAGENTA, "WB Shift Amber/Magenta")
        _tagNameMap.add(TAG_AUTO_PORTRAIT_FRAMED, "Auto Portrait Framing")
        _tagNameMap.add(TAG_FOCUS_MODE, "Focus Mode")
        _tagNameMap.add(TAG_AF_POINT_SELECTED, "AF Point Selected")
        _tagNameMap.add(TAG_SHOT_INFO, "Shot Info")
        _tagNameMap.add(TAG_FILE_FORMAT, "File Format")
        _tagNameMap.add(TAG_SONY_MODEL_ID, "Sony Model ID")
        _tagNameMap.add(TAG_COLOR_MODE_SETTING, "Color Mode Setting")
        _tagNameMap.add(TAG_COLOR_TEMPERATURE, "Color Temperature")
        _tagNameMap.add(TAG_COLOR_COMPENSATION_FILTER, "Color Compensation Filter")
        _tagNameMap.add(TAG_SCENE_MODE, "Scene Mode")
        _tagNameMap.add(TAG_ZONE_MATCHING, "Zone Matching")
        _tagNameMap.add(TAG_DYNAMIC_RANGE_OPTIMISER, "Dynamic Range Optimizer")
        _tagNameMap.add(TAG_IMAGE_STABILISATION, "Image Stabilisation")
        _tagNameMap.add(TAG_LENS_ID, "Lens ID")
        _tagNameMap.add(TAG_MINOLTA_MAKERNOTE, "Minolta Makernote")
        _tagNameMap.add(TAG_COLOR_MODE, "Color Mode")
        _tagNameMap.add(TAG_LENS_SPEC, "Lens Spec")
        _tagNameMap.add(TAG_FULL_IMAGE_SIZE, "Full Image Size")
        _tagNameMap.add(TAG_PREVIEW_IMAGE_SIZE, "Preview Image Size")
        _tagNameMap.add(TAG_MACRO, "Macro")
        _tagNameMap.add(TAG_EXPOSURE_MODE, "Exposure Mode")
        _tagNameMap.add(TAG_FOCUS_MODE_2, "Focus Mode")
        _tagNameMap.add(TAG_AF_MODE, "AF Mode")
        _tagNameMap.add(TAG_AF_ILLUMINATOR, "AF Illuminator")
        _tagNameMap.add(TAG_JPEG_QUALITY, "Quality")
        _tagNameMap.add(TAG_FLASH_LEVEL, "Flash Level")
        _tagNameMap.add(TAG_RELEASE_MODE, "Release Mode")
        _tagNameMap.add(TAG_SEQUENCE_NUMBER, "Sequence Number")
        _tagNameMap.add(TAG_ANTI_BLUR, "Anti Blur")
        _tagNameMap.add(TAG_LONG_EXPOSURE_NOISE_REDUCTION_OR_FOCUS_MODE, "Long Exposure Noise Reduction")
        _tagNameMap.add(TAG_DYNAMIC_RANGE_OPTIMIZER, "Dynamic Range Optimizer")
        _tagNameMap.add(TAG_HIGH_ISO_NOISE_REDUCTION_2, "High ISO Noise Reduction")
        _tagNameMap.add(TAG_INTELLIGENT_AUTO, "Intelligent Auto")
        _tagNameMap.add(TAG_WHITE_BALANCE_2, "White Balance 2")
        _tagNameMap.add(TAG_NO_PRINT, "No Print")
    }

    public init() {
        super()
        this.setDescriptor(SonyType1MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Sony Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
