/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class NikonType2MakernoteDirectory <: Directory {

    private static let _class_Name = "NikonType2MakernoteDirectory"

    public static let TAG_FIRMWARE_VERSION: Int32 = 0x0001

    public static let TAG_ISO_1: Int32 = 0x0002

    public static let TAG_COLOR_MODE: Int32 = 0x0003

    public static let TAG_QUALITY_AND_FILE_FORMAT: Int32 = 0x0004

    public static let TAG_CAMERA_WHITE_BALANCE: Int32  = 0x0005

    public static let TAG_CAMERA_SHARPENING: Int32 = 0x0006

    public static let TAG_AF_TYPE: Int32 = 0x0007

    public static let TAG_FLASH_SYNC_MODE: Int32 = 0x0008

    public static let TAG_AUTO_FLASH_MODE: Int32 = 0x0009

    public static let TAG_UNKNOWN_34: Int32 = 0x000A

    public static let TAG_CAMERA_WHITE_BALANCE_FINE: Int32 = 0x000B

    public static let TAG_CAMERA_WHITE_BALANCE_RB_COEFF: Int32 = 0x000C

    public static let TAG_PROGRAM_SHIFT: Int32 = 0x000D

    public static let TAG_EXPOSURE_DIFFERENCE: Int32 = 0x000E

    public static let TAG_ISO_MODE: Int32 = 0x000F

    public static let TAG_DATA_DUMP: Int32 = 0x0010

    public static let TAG_PREVIEW_IFD: Int32 = 0x0011

    public static let TAG_AUTO_FLASH_COMPENSATION: Int32 = 0x0012

    public static let TAG_ISO_REQUESTED: Int32 = 0x0013

    public static let TAG_IMAGE_BOUNDARY: Int32 = 0x0016

    public static let TAG_FLASH_EXPOSURE_COMPENSATION: Int32 = 0x0017

    public static let TAG_FLASH_BRACKET_COMPENSATION: Int32 = 0x0018

    public static let TAG_AE_BRACKET_COMPENSATION: Int32 = 0x0019

    public static let TAG_FLASH_MODE: Int32 = 0x001a

    public static let TAG_CROP_HIGH_SPEED: Int32 = 0x001b

    public static let TAG_EXPOSURE_TUNING: Int32 = 0x001c

    public static let TAG_CAMERA_SERIAL_NUMBER: Int32 = 0x001d

    public static let TAG_COLOR_SPACE: Int32 = 0x001e
    public static let TAG_VR_INFO: Int32 = 0x001f
    public static let TAG_IMAGE_AUTHENTICATION: Int32 = 0x0020
    public static let TAG_FACE_DETECT: Int32 = 0x0021

    public static let TAG_ACTIVE_D_LIGHTING: Int32 = 0x0022
    public static let TAG_PICTURE_CONTROL: Int32 = 0x0023
    public static let TAG_WORLD_TIME: Int32 = 0x0024
    public static let TAG_ISO_INFO: Int32 = 0x0025
    public static let TAG_UNKNOWN_36: Int32 = 0x0026
    public static let TAG_UNKNOWN_37: Int32 = 0x0027
    public static let TAG_UNKNOWN_38: Int32 = 0x0028
    public static let TAG_UNKNOWN_39: Int32 = 0x0029

    public static let TAG_VIGNETTE_CONTROL: Int32 = 0x002a
    public static let TAG_DISTORT_INFO: Int32 = 0x002b
    public static let TAG_UNKNOWN_41: Int32 = 0x002c
    public static let TAG_UNKNOWN_42: Int32 = 0x002d
    public static let TAG_UNKNOWN_43: Int32 = 0x002e
    public static let TAG_UNKNOWN_44: Int32 = 0x002f
    public static let TAG_UNKNOWN_45: Int32 = 0x0030
    public static let TAG_UNKNOWN_46: Int32 = 0x0031

    public static let TAG_IMAGE_ADJUSTMENT: Int32 = 0x0080

    public static let TAG_CAMERA_TONE_COMPENSATION: Int32 = 0x0081

    public static let TAG_ADAPTER: Int32 = 0x0082

    public static let TAG_LENS_TYPE: Int32 = 0x0083

    public static let TAG_LENS: Int32 = 0x0084

    public static let TAG_MANUAL_FOCUS_DISTANCE: Int32 = 0x0085

    public static let TAG_DIGITAL_ZOOM: Int32 = 0x0086

    public static let TAG_FLASH_USED: Int32 = 0x0087

    public static let TAG_AF_FOCUS_POSITION: Int32 = 0x0088

    public static let TAG_SHOOTING_MODE: Int32 = 0x0089

    public static let TAG_UNKNOWN_20: Int32 = 0x008A

    public static let TAG_LENS_STOPS: Int32 = 0x008B

    public static let TAG_CONTRAST_CURVE: Int32 = 0x008C

    public static let TAG_CAMERA_COLOR_MODE: Int32 = 0x008D
    public static let TAG_UNKNOWN_47: Int32 = 0x008E

    public static let TAG_SCENE_MODE: Int32 = 0x008F

    public static let TAG_LIGHT_SOURCE: Int32 = 0x0090

    public static let TAG_SHOT_INFO: Int32 = 0x0091

    public static let TAG_CAMERA_HUE_ADJUSTMENT: Int32 = 0x0092

    public static let TAG_NEF_COMPRESSION: Int32 = 0x0093

    public static let TAG_SATURATION: Int32 = 0x0094

    public static let TAG_NOISE_REDUCTION: Int32 = 0x0095
    public static let TAG_LINEARIZATION_TABLE: Int32 = 0x0096
    public static let TAG_COLOR_BALANCE: Int32 = 0x0097
    public static let TAG_LENS_DATA: Int32 = 0x0098

    /** The NEF (RAW) thumbnail size, as an integer array with two items representing [width,height]. */
    public static let TAG_NEF_THUMBNAIL_SIZE: Int32 = 0x0099

    /** The sensor pixel size, as a pair of rational numbers. */
    public static let TAG_SENSOR_PIXEL_SIZE: Int32 = 0x009A
    public static let TAG_UNKNOWN_10: Int32 = 0x009B
    public static let TAG_SCENE_ASSIST: Int32 = 0x009C
    public static let TAG_DATE_STAMP_MODE: Int32 = 0x009D
    public static let TAG_RETOUCH_HISTORY: Int32 = 0x009E
    public static let TAG_UNKNOWN_12: Int32 = 0x009F
    public static let TAG_CAMERA_SERIAL_NUMBER_2: Int32 = 0x00A0

    public static let TAG_IMAGE_DATA_SIZE: Int32 = 0x00A2

    public static let TAG_UNKNOWN_27: Int32 = 0x00A3
    public static let TAG_UNKNOWN_28: Int32 = 0x00A4
    public static let TAG_IMAGE_COUNT: Int32 = 0x00A5
    public static let TAG_DELETED_IMAGE_COUNT: Int32 = 0x00A6

    /** The number of total shutter releases.  This value increments for each exposure (observed on D70). */
    public static let TAG_EXPOSURE_SEQUENCE_NUMBER: Int32 = 0x00A7

    public static let TAG_FLASH_INFO: Int32 = 0x00A8
    public static let TAG_IMAGE_OPTIMISATION: Int32 = 0x00A9
    public static let TAG_SATURATION_2: Int32 = 0x00AA

    public static let TAG_DIGITAL_VARI_PROGRAM: Int32 = 0x00AB

    public static let TAG_IMAGE_STABILISATION: Int32 = 0x00AC

    public static let TAG_AF_RESPONSE: Int32 = 0x00AD
    public static let TAG_UNKNOWN_29: Int32 = 0x00AE
    public static let TAG_UNKNOWN_30: Int32 = 0x00AF
    public static let TAG_MULTI_EXPOSURE: Int32 = 0x00B0

    public static let TAG_HIGH_ISO_NOISE_REDUCTION: Int32 = 0x00B1
    public static let TAG_UNKNOWN_31: Int32 = 0x00B2
    public static let TAG_TONING_EFFECT: Int32 = 0x00B3
    public static let TAG_UNKNOWN_33: Int32 = 0x00B4
    public static let TAG_UNKNOWN_48: Int32 = 0x00B5
    public static let TAG_POWER_UP_TIME: Int32 = 0x00B6
    public static let TAG_AF_INFO_2: Int32 = 0x00B7
    public static let TAG_FILE_INFO: Int32 = 0x00B8
    public static let TAG_AF_TUNE: Int32 = 0x00B9
    public static let TAG_RETOUCH_INFO: Int32 = 0x00BB
    public static let TAG_PICTURE_CONTROL_2: Int32 = 0x00BD
    public static let TAG_UNKNOWN_51: Int32 = 0x0103
    public static let TAG_PRINT_IMAGE_MATCHING_INFO: Int32 = 0x0E00

    public static let TAG_NIKON_CAPTURE_DATA: Int32 = 0x0E01
    public static let TAG_UNKNOWN_52: Int32 = 0x0E05
    public static let TAG_UNKNOWN_53: Int32 = 0x0E08
    public static let TAG_NIKON_CAPTURE_VERSION: Int32 = 0x0E09
    public static let TAG_NIKON_CAPTURE_OFFSETS: Int32 = 0x0E0E
    public static let TAG_NIKON_SCAN: Int32 = 0x0E10
    public static let TAG_UNKNOWN_54: Int32 = 0x0E19
    public static let TAG_NEF_BIT_DEPTH: Int32 = 0x0E22
    public static let TAG_UNKNOWN_55: Int32 = 0x0E23

    private static let _tagNameMap: HashMap<Int32, String> = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_FIRMWARE_VERSION, "Firmware Version")
        _tagNameMap.add(TAG_ISO_1, "ISO")
        _tagNameMap.add(TAG_QUALITY_AND_FILE_FORMAT, "Quality & File Format")
        _tagNameMap.add(TAG_CAMERA_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(TAG_CAMERA_SHARPENING, "Sharpening")
        _tagNameMap.add(TAG_AF_TYPE, "AF Type")
        _tagNameMap.add(TAG_CAMERA_WHITE_BALANCE_FINE, "White Balance Fine")
        _tagNameMap.add(TAG_CAMERA_WHITE_BALANCE_RB_COEFF, "White Balance RB Coefficients")
        _tagNameMap.add(TAG_ISO_REQUESTED, "ISO")
        _tagNameMap.add(TAG_ISO_MODE, "ISO Mode")
        _tagNameMap.add(TAG_DATA_DUMP, "Data Dump")

        _tagNameMap.add(TAG_PROGRAM_SHIFT, "Program Shift")
        _tagNameMap.add(TAG_EXPOSURE_DIFFERENCE, "Exposure Difference")
        _tagNameMap.add(TAG_PREVIEW_IFD, "Preview IFD")
        _tagNameMap.add(TAG_LENS_TYPE, "Lens Type")
        _tagNameMap.add(TAG_FLASH_USED, "Flash Used")
        _tagNameMap.add(TAG_AF_FOCUS_POSITION, "AF Focus Position")
        _tagNameMap.add(TAG_SHOOTING_MODE, "Shooting Mode")
        _tagNameMap.add(TAG_LENS_STOPS, "Lens Stops")
        _tagNameMap.add(TAG_CONTRAST_CURVE, "Contrast Curve")
        _tagNameMap.add(TAG_LIGHT_SOURCE, "Light source")
        _tagNameMap.add(TAG_SHOT_INFO, "Shot Info")
        _tagNameMap.add(TAG_COLOR_BALANCE, "Color Balance")
        _tagNameMap.add(TAG_LENS_DATA, "Lens Data")
        _tagNameMap.add(TAG_NEF_THUMBNAIL_SIZE, "NEF Thumbnail Size")
        _tagNameMap.add(TAG_SENSOR_PIXEL_SIZE, "Sensor Pixel Size")
        _tagNameMap.add(TAG_UNKNOWN_10, "Unknown 10")
        _tagNameMap.add(TAG_SCENE_ASSIST, "Scene Assist")
        _tagNameMap.add(TAG_DATE_STAMP_MODE, "Date Stamp Mode")
        _tagNameMap.add(TAG_RETOUCH_HISTORY, "Retouch History")
        _tagNameMap.add(TAG_UNKNOWN_12, "Unknown 12")
        _tagNameMap.add(TAG_FLASH_SYNC_MODE, "Flash Sync Mode")
        _tagNameMap.add(TAG_AUTO_FLASH_MODE, "Auto Flash Mode")
        _tagNameMap.add(TAG_AUTO_FLASH_COMPENSATION, "Auto Flash Compensation")
        _tagNameMap.add(TAG_EXPOSURE_SEQUENCE_NUMBER, "Exposure Sequence Number")
        _tagNameMap.add(TAG_COLOR_MODE, "Color Mode")

        _tagNameMap.add(TAG_UNKNOWN_20, "Unknown 20")
        _tagNameMap.add(TAG_IMAGE_BOUNDARY, "Image Boundary")
        _tagNameMap.add(TAG_FLASH_EXPOSURE_COMPENSATION, "Flash Exposure Compensation")
        _tagNameMap.add(TAG_FLASH_BRACKET_COMPENSATION, "Flash Bracket Compensation")
        _tagNameMap.add(TAG_AE_BRACKET_COMPENSATION, "AE Bracket Compensation")
        _tagNameMap.add(TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(TAG_CROP_HIGH_SPEED, "Crop High Speed")
        _tagNameMap.add(TAG_EXPOSURE_TUNING, "Exposure Tuning")
        _tagNameMap.add(TAG_CAMERA_SERIAL_NUMBER, "Camera Serial Number")
        _tagNameMap.add(TAG_COLOR_SPACE, "Color Space")
        _tagNameMap.add(TAG_VR_INFO, "VR Info")
        _tagNameMap.add(TAG_IMAGE_AUTHENTICATION, "Image Authentication")
        _tagNameMap.add(TAG_FACE_DETECT, "Face Detect")
        _tagNameMap.add(TAG_ACTIVE_D_LIGHTING, "Active D-Lighting")
        _tagNameMap.add(TAG_PICTURE_CONTROL, "Picture Control")
        _tagNameMap.add(TAG_WORLD_TIME, "World Time")
        _tagNameMap.add(TAG_ISO_INFO, "ISO Info")
        _tagNameMap.add(TAG_UNKNOWN_36, "Unknown 36")
        _tagNameMap.add(TAG_UNKNOWN_37, "Unknown 37")
        _tagNameMap.add(TAG_UNKNOWN_38, "Unknown 38")
        _tagNameMap.add(TAG_UNKNOWN_39, "Unknown 39")
        _tagNameMap.add(TAG_VIGNETTE_CONTROL, "Vignette Control")
        _tagNameMap.add(TAG_DISTORT_INFO, "Distort Info")
        _tagNameMap.add(TAG_UNKNOWN_41, "Unknown 41")
        _tagNameMap.add(TAG_UNKNOWN_42, "Unknown 42")
        _tagNameMap.add(TAG_UNKNOWN_43, "Unknown 43")
        _tagNameMap.add(TAG_UNKNOWN_44, "Unknown 44")
        _tagNameMap.add(TAG_UNKNOWN_45, "Unknown 45")
        _tagNameMap.add(TAG_UNKNOWN_46, "Unknown 46")
        _tagNameMap.add(TAG_UNKNOWN_47, "Unknown 47")
        _tagNameMap.add(TAG_SCENE_MODE, "Scene Mode")

        _tagNameMap.add(TAG_CAMERA_SERIAL_NUMBER_2, "Camera Serial Number")
        _tagNameMap.add(TAG_IMAGE_DATA_SIZE, "Image Data Size")
        _tagNameMap.add(TAG_UNKNOWN_27, "Unknown 27")
        _tagNameMap.add(TAG_UNKNOWN_28, "Unknown 28")
        _tagNameMap.add(TAG_IMAGE_COUNT, "Image Count")
        _tagNameMap.add(TAG_DELETED_IMAGE_COUNT, "Deleted Image Count")
        _tagNameMap.add(TAG_SATURATION_2, "Saturation")
        _tagNameMap.add(TAG_DIGITAL_VARI_PROGRAM, "Digital Vari Program")
        _tagNameMap.add(TAG_IMAGE_STABILISATION, "Image Stabilisation")
        _tagNameMap.add(TAG_AF_RESPONSE, "AF Response")
        _tagNameMap.add(TAG_UNKNOWN_29, "Unknown 29")
        _tagNameMap.add(TAG_UNKNOWN_30, "Unknown 30")
        _tagNameMap.add(TAG_MULTI_EXPOSURE, "Multi Exposure")
        _tagNameMap.add(TAG_HIGH_ISO_NOISE_REDUCTION, "High ISO Noise Reduction")
        _tagNameMap.add(TAG_UNKNOWN_31, "Unknown 31")
        _tagNameMap.add(TAG_TONING_EFFECT, "Toning Effect")
        _tagNameMap.add(TAG_UNKNOWN_33, "Unknown 33")
        _tagNameMap.add(TAG_UNKNOWN_48, "Unknown 48")
        _tagNameMap.add(TAG_POWER_UP_TIME, "Power Up Time")
        _tagNameMap.add(TAG_AF_INFO_2, "AF Info 2")
        _tagNameMap.add(TAG_FILE_INFO, "File Info")
        _tagNameMap.add(TAG_AF_TUNE, "AF Tune")
        _tagNameMap.add(TAG_FLASH_INFO, "Flash Info")
        _tagNameMap.add(TAG_IMAGE_OPTIMISATION, "Image Optimisation")

        _tagNameMap.add(TAG_IMAGE_ADJUSTMENT, "Image Adjustment")
        _tagNameMap.add(TAG_CAMERA_TONE_COMPENSATION, "Tone Compensation")
        _tagNameMap.add(TAG_ADAPTER, "Adapter")
        _tagNameMap.add(TAG_LENS, "Lens")
        _tagNameMap.add(TAG_MANUAL_FOCUS_DISTANCE, "Manual Focus Distance")
        _tagNameMap.add(TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(TAG_CAMERA_COLOR_MODE, "Colour Mode")
        _tagNameMap.add(TAG_CAMERA_HUE_ADJUSTMENT, "Camera Hue Adjustment")
        _tagNameMap.add(TAG_NEF_COMPRESSION, "NEF Compression")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_NOISE_REDUCTION, "Noise Reduction")
        _tagNameMap.add(TAG_LINEARIZATION_TABLE, "Linearization Table")
        _tagNameMap.add(TAG_NIKON_CAPTURE_DATA, "Nikon Capture Data")
        _tagNameMap.add(TAG_RETOUCH_INFO, "Retouch Info")
        _tagNameMap.add(TAG_PICTURE_CONTROL_2, "Picture Control 2")
        _tagNameMap.add(TAG_UNKNOWN_51, "Unknown 51")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print IM")
        _tagNameMap.add(TAG_UNKNOWN_52, "Unknown 52")
        _tagNameMap.add(TAG_UNKNOWN_53, "Unknown 53")
        _tagNameMap.add(TAG_NIKON_CAPTURE_VERSION, "Nikon Capture Version")
        _tagNameMap.add(TAG_NIKON_CAPTURE_OFFSETS, "Nikon Capture Offsets")
        _tagNameMap.add(TAG_NIKON_SCAN, "Nikon Scan")
        _tagNameMap.add(TAG_UNKNOWN_54, "Unknown 54")
        _tagNameMap.add(TAG_NEF_BIT_DEPTH, "NEF Bit Depth")
        _tagNameMap.add(TAG_UNKNOWN_55, "Unknown 55")
    }

    public init() {
        super()
        this.setDescriptor(NikonType2MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Nikon Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }

    private static let _decTable1: Array<Int32> = [0xc1,0xbf,0x6d,0x0d,0x59,0xc5,0x13,0x9d,0x83,0x61,0x6b,0x4f,0xc7,0x7f,0x3d,0x3d,
                                            0x53,0x59,0xe3,0xc7,0xe9,0x2f,0x95,0xa7,0x95,0x1f,0xdf,0x7f,0x2b,0x29,0xc7,0x0d,
                                            0xdf,0x07,0xef,0x71,0x89,0x3d,0x13,0x3d,0x3b,0x13,0xfb,0x0d,0x89,0xc1,0x65,0x1f,
                                            0xb3,0x0d,0x6b,0x29,0xe3,0xfb,0xef,0xa3,0x6b,0x47,0x7f,0x95,0x35,0xa7,0x47,0x4f,
                                            0xc7,0xf1,0x59,0x95,0x35,0x11,0x29,0x61,0xf1,0x3d,0xb3,0x2b,0x0d,0x43,0x89,0xc1,
                                            0x9d,0x9d,0x89,0x65,0xf1,0xe9,0xdf,0xbf,0x3d,0x7f,0x53,0x97,0xe5,0xe9,0x95,0x17,
                                            0x1d,0x3d,0x8b,0xfb,0xc7,0xe3,0x67,0xa7,0x07,0xf1,0x71,0xa7,0x53,0xb5,0x29,0x89,
                                            0xe5,0x2b,0xa7,0x17,0x29,0xe9,0x4f,0xc5,0x65,0x6d,0x6b,0xef,0x0d,0x89,0x49,0x2f,
                                            0xb3,0x43,0x53,0x65,0x1d,0x49,0xa3,0x13,0x89,0x59,0xef,0x6b,0xef,0x65,0x1d,0x0b,
                                            0x59,0x13,0xe3,0x4f,0x9d,0xb3,0x29,0x43,0x2b,0x07,0x1d,0x95,0x59,0x59,0x47,0xfb,
                                            0xe5,0xe9,0x61,0x47,0x2f,0x35,0x7f,0x17,0x7f,0xef,0x7f,0x95,0x95,0x71,0xd3,0xa3,
                                            0x0b,0x71,0xa3,0xad,0x0b,0x3b,0xb5,0xfb,0xa3,0xbf,0x4f,0x83,0x1d,0xad,0xe9,0x2f,
                                            0x71,0x65,0xa3,0xe5,0x07,0x35,0x3d,0x0d,0xb5,0xe9,0xe5,0x47,0x3b,0x9d,0xef,0x35,
                                            0xa3,0xbf,0xb3,0xdf,0x53,0xd3,0x97,0x53,0x49,0x71,0x07,0x35,0x61,0x71,0x2f,0x43,
                                            0x2f,0x11,0xdf,0x17,0x97,0xfb,0x95,0x3b,0x7f,0x6b,0xd3,0x25,0xbf,0xad,0xc7,0xc5,
                                            0xc5,0xb5,0x8b,0xef,0x2f,0xd3,0x07,0x6b,0x25,0x49,0x95,0x25,0x49,0x6d,0x71,0xc7]
    private static let _decTable2: Array<Int32> = [0xa7,0xbc,0xc9,0xad,0x91,0xdf,0x85,0xe5,0xd4,0x78,0xd5,0x17,0x46,0x7c,0x29,0x4c,
                                               0x4d,0x03,0xe9,0x25,0x68,0x11,0x86,0xb3,0xbd,0xf7,0x6f,0x61,0x22,0xa2,0x26,0x34,
                                               0x2a,0xbe,0x1e,0x46,0x14,0x68,0x9d,0x44,0x18,0xc2,0x40,0xf4,0x7e,0x5f,0x1b,0xad,
                                               0x0b,0x94,0xb6,0x67,0xb4,0x0b,0xe1,0xea,0x95,0x9c,0x66,0xdc,0xe7,0x5d,0x6c,0x05,
                                               0xda,0xd5,0xdf,0x7a,0xef,0xf6,0xdb,0x1f,0x82,0x4c,0xc0,0x68,0x47,0xa1,0xbd,0xee,
                                               0x39,0x50,0x56,0x4a,0xdd,0xdf,0xa5,0xf8,0xc6,0xda,0xca,0x90,0xca,0x01,0x42,0x9d,
                                               0x8b,0x0c,0x73,0x43,0x75,0x05,0x94,0xde,0x24,0xb3,0x80,0x34,0xe5,0x2c,0xdc,0x9b,
                                               0x3f,0xca,0x33,0x45,0xd0,0xdb,0x5f,0xf5,0x52,0xc3,0x21,0xda,0xe2,0x22,0x72,0x6b,
                                               0x3e,0xd0,0x5b,0xa8,0x87,0x8c,0x06,0x5d,0x0f,0xdd,0x09,0x19,0x93,0xd0,0xb9,0xfc,
                                               0x8b,0x0f,0x84,0x60,0x33,0x1c,0x9b,0x45,0xf1,0xf0,0xa3,0x94,0x3a,0x12,0x77,0x33,
                                               0x4d,0x44,0x78,0x28,0x3c,0x9e,0xfd,0x65,0x57,0x16,0x94,0x6b,0xfb,0x59,0xd0,0xc8,
                                               0x22,0x36,0xdb,0xd2,0x63,0x98,0x43,0xa1,0x04,0x87,0x86,0xf7,0xa6,0x26,0xbb,0xd6,
                                               0x59,0x4d,0xbf,0x6a,0x2e,0xaa,0x2b,0xef,0xe6,0x78,0xb6,0x4e,0xe0,0x2f,0xdc,0x7c,
                                               0xbe,0x57,0x19,0x32,0x7e,0x2a,0xd0,0xb8,0xba,0x29,0x00,0x3c,0x52,0x7d,0xa8,0x49,
                                               0x3b,0x2d,0xeb,0x25,0x49,0xfa,0xa3,0xaa,0x39,0xa7,0xc5,0xa7,0x50,0x11,0x36,0xfb,
                                               0xc6,0x67,0x4a,0xf5,0xa5,0x12,0x65,0x7e,0xb0,0xdf,0xaf,0x4e,0xb3,0x61,0x7f,0x2f]
    public func getDecryptedIntArray(tagType: Int32): ?Array<Int32> {
        var datas = getIntArray(tagType)
        var serials = getInteger(TAG_CAMERA_SERIAL_NUMBER)
        var counts = getInteger(TAG_EXPOSURE_SEQUENCE_NUMBER)
        
        if (datas.isNone() || serials.isNone() || counts.isNone()) {
            return None
        }
        var data = datas.getOrThrow()
        var serial = serials.getOrThrow()
        var count = counts.getOrThrow()
        var key: Int32 = 0
        for (i in 0..4) {
            key ^= (count >> (i * 8)) & 0xff
        }
        var ci: Int32 = _decTable1[Int64(serial & 0xff)]
        var cj: Int32 = _decTable2[Int64(key)]
        var ck: Int32 = 0x60
        for (i in 4..data.size){
            cj = (cj + ci * ck) & 0xff
            ck = (ck + 1) & 0xff
            data[i] ^= cj
        }

        return data
    }
}

