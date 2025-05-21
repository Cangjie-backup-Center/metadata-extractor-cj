/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class FujifilmMakernoteDirectory <: Directory {

    private static let _class_Name = "FujifilmMakernoteDirectory"

    public static let TAG_MAKERNOTE_VERSION: Int32 = 0x0000
    public static let TAG_SERIAL_NUMBER: Int32 = 0x0010

    public static let TAG_QUALITY: Int32 = 0x1000
    public static let TAG_SHARPNESS: Int32 = 0x1001
    public static let TAG_WHITE_BALANCE: Int32 = 0x1002
    public static let TAG_COLOR_SATURATION: Int32 = 0x1003
    public static let TAG_TONE: Int32 = 0x1004
    public static let TAG_COLOR_TEMPERATURE: Int32 = 0x1005
    public static let TAG_CONTRAST: Int32 = 0x1006

    public static let TAG_WHITE_BALANCE_FINE_TUNE: Int32 = 0x100a
    public static let TAG_NOISE_REDUCTION: Int32 = 0x100b
    public static let TAG_HIGH_ISO_NOISE_REDUCTION: Int32 = 0x100e

    public static let TAG_FLASH_MODE: Int32 = 0x1010
    public static let TAG_FLASH_EV: Int32 = 0x1011

    public static let TAG_MACRO: Int32 = 0x1020
    public static let TAG_FOCUS_MODE: Int32 = 0x1021
    public static let TAG_FOCUS_PIXEL: Int32 = 0x1023

    public static let TAG_SLOW_SYNC: Int32 = 0x1030
    public static let TAG_PICTURE_MODE: Int32 = 0x1031
    public static let TAG_EXR_AUTO: Int32 = 0x1033
    public static let TAG_EXR_MODE: Int32 = 0x1034

    public static let TAG_AUTO_BRACKETING: Int32 = 0x1100
    public static let TAG_SEQUENCE_NUMBER: Int32 = 0x1101

    public static let TAG_FINE_PIX_COLOR: Int32 = 0x1210

    public static let TAG_BLUR_WARNING: Int32 = 0x1300
    public static let TAG_FOCUS_WARNING: Int32 = 0x1301
    public static let TAG_AUTO_EXPOSURE_WARNING: Int32 = 0x1302
    public static let TAG_GE_IMAGE_SIZE: Int32 = 0x1304

    public static let TAG_DYNAMIC_RANGE: Int32 = 0x1400
    public static let TAG_FILM_MODE: Int32 = 0x1401
    public static let TAG_DYNAMIC_RANGE_SETTING: Int32 = 0x1402
    public static let TAG_DEVELOPMENT_DYNAMIC_RANGE: Int32 = 0x1403
    public static let TAG_MIN_FOCAL_LENGTH: Int32 = 0x1404
    public static let TAG_MAX_FOCAL_LENGTH: Int32 = 0x1405
    public static let TAG_MAX_APERTURE_AT_MIN_FOCAL: Int32 = 0x1406
    public static let TAG_MAX_APERTURE_AT_MAX_FOCAL: Int32 = 0x1407

    public static let TAG_AUTO_DYNAMIC_RANGE: Int32 = 0x140b

    public static let TAG_FACES_DETECTED: Int32 = 0x4100

    public static let TAG_FACE_POSITIONS: Int32 = 0x4103
    public static let TAG_FACE_REC_INFO: Int32 = 0x4282

    public static let TAG_FILE_SOURCE: Int32 = 0x8000
    public static let TAG_ORDER_NUMBER: Int32 = 0x8002
    public static let TAG_FRAME_NUMBER: Int32 = 0x8003

    public static let TAG_PARALLAX: Int32 = 0xb211
    public static let TAG_IMAGE_NUMBER: Int32 = 0x1438
    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_MAKERNOTE_VERSION, "Makernote Version")
        _tagNameMap.add(TAG_SERIAL_NUMBER, "Serial Number")
        _tagNameMap.add(TAG_QUALITY, "Quality")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(TAG_COLOR_SATURATION, "Color Saturation")
        _tagNameMap.add(TAG_TONE, "Tone (Contrast)")
        _tagNameMap.add(TAG_COLOR_TEMPERATURE, "Color Temperature")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_WHITE_BALANCE_FINE_TUNE, "White Balance Fine Tune")
        _tagNameMap.add(TAG_NOISE_REDUCTION, "Noise Reduction")
        _tagNameMap.add(TAG_HIGH_ISO_NOISE_REDUCTION, "High ISO Noise Reduction")
        _tagNameMap.add(TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(TAG_FLASH_EV, "Flash Strength")
        _tagNameMap.add(TAG_MACRO, "Macro")
        _tagNameMap.add(TAG_FOCUS_MODE, "Focus Mode")
        _tagNameMap.add(TAG_FOCUS_PIXEL, "Focus Pixel")
        _tagNameMap.add(TAG_SLOW_SYNC, "Slow Sync")
        _tagNameMap.add(TAG_PICTURE_MODE, "Picture Mode")
        _tagNameMap.add(TAG_EXR_AUTO, "EXR Auto")
        _tagNameMap.add(TAG_EXR_MODE, "EXR Mode")
        _tagNameMap.add(TAG_AUTO_BRACKETING, "Auto Bracketing")
        _tagNameMap.add(TAG_SEQUENCE_NUMBER, "Sequence Number")
        _tagNameMap.add(TAG_FINE_PIX_COLOR, "FinePix Color Setting")
        _tagNameMap.add(TAG_BLUR_WARNING, "Blur Warning")
        _tagNameMap.add(TAG_FOCUS_WARNING, "Focus Warning")
        _tagNameMap.add(TAG_AUTO_EXPOSURE_WARNING, "AE Warning")
        _tagNameMap.add(TAG_GE_IMAGE_SIZE, "GE Image Size")
        _tagNameMap.add(TAG_DYNAMIC_RANGE, "Dynamic Range")
        _tagNameMap.add(TAG_FILM_MODE, "Film Mode")
        _tagNameMap.add(TAG_DYNAMIC_RANGE_SETTING, "Dynamic Range Setting")
        _tagNameMap.add(TAG_DEVELOPMENT_DYNAMIC_RANGE, "Development Dynamic Range")
        _tagNameMap.add(TAG_MIN_FOCAL_LENGTH, "Minimum Focal Length")
        _tagNameMap.add(TAG_MAX_FOCAL_LENGTH, "Maximum Focal Length")
        _tagNameMap.add(TAG_MAX_APERTURE_AT_MIN_FOCAL, "Maximum Aperture at Minimum Focal Length")
        _tagNameMap.add(TAG_MAX_APERTURE_AT_MAX_FOCAL, "Maximum Aperture at Maximum Focal Length")
        _tagNameMap.add(TAG_AUTO_DYNAMIC_RANGE, "Auto Dynamic Range")
        _tagNameMap.add(TAG_FACES_DETECTED, "Faces Detected")
        _tagNameMap.add(TAG_FACE_POSITIONS, "Face Positions")
        _tagNameMap.add(TAG_FACE_REC_INFO, "Face Detection Data")
        _tagNameMap.add(TAG_FILE_SOURCE, "File Source")
        _tagNameMap.add(TAG_ORDER_NUMBER, "Order Number")
        _tagNameMap.add(TAG_FRAME_NUMBER, "Frame Number")
        _tagNameMap.add(TAG_PARALLAX, "Parallax")
        _tagNameMap.add(TAG_IMAGE_NUMBER, "Image Number")
    }

    public init() {
        super()
        this.setDescriptor(FujifilmMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Fujifilm Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
