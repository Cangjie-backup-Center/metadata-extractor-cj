/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class CanonMakernoteDirectory <: Directory {

    private static let _class_Name = "CanonMakernoteDirectory"

    private static let TAG_CAMERA_SETTINGS_ARRAY: Int32 = 0x0001

    private static let TAG_FOCAL_LENGTH_ARRAY: Int32 = 0x0002

    private static let TAG_SHOT_INFO_ARRAY: Int32 = 0x0004

    private static let TAG_PANORAMA_ARRAY: Int32 = 0x0005

    public static let TAG_CANON_IMAGE_TYPE: Int32 = 0x0006

    public static let TAG_CANON_FIRMWARE_VERSION: Int32 = 0x0007

    public static let TAG_CANON_IMAGE_NUMBER: Int32 = 0x0008

    public static let TAG_CANON_OWNER_NAME: Int32 = 0x0009

    public static let TAG_CANON_SERIAL_NUMBER: Int32 = 0x000C

    public static let TAG_CAMERA_INFO_ARRAY: Int32 = 0x000D

    public static let TAG_CANON_FILE_LENGTH: Int32 = 0x000E

    public static let TAG_CANON_CUSTOM_FUNCTIONS_ARRAY: Int32 = 0x000F

    public static let TAG_MODEL_ID: Int32 = 0x0010

    public static let TAG_MOVIE_INFO_ARRAY: Int32 = 0x0011

    private static let TAG_AF_INFO_ARRAY: Int32 = 0x0012

    public static let TAG_THUMBNAIL_IMAGE_VALID_AREA: Int32 = 0x0013

    public static let TAG_SERIAL_NUMBER_FORMAT: Int32 = 0x0015

    public static let TAG_SUPER_MACRO: Int32 = 0x001A

    public static let TAG_DATE_STAMP_MODE: Int32 = 0x001C

    public static let TAG_MY_COLORS: Int32 = 0x001D

    public static let TAG_FIRMWARE_REVISION: Int32 = 0x001E

    public static let TAG_CATEGORIES: Int32 = 0x0023

    public static let TAG_FACE_DETECT_ARRAY_1: Int32 = 0x0024

    public static let TAG_FACE_DETECT_ARRAY_2: Int32 = 0x0025

    public static let TAG_AF_INFO_ARRAY_2: Int32 = 0x0026

    public static let TAG_IMAGE_UNIQUE_ID: Int32 = 0x0028

    public static let TAG_RAW_DATA_OFFSET: Int32 = 0x0081

    public static let TAG_ORIGINAL_DECISION_DATA_OFFSET: Int32 = 0x0083

    public static let TAG_CUSTOM_FUNCTIONS_1D_ARRAY: Int32 = 0x0090

    public static let TAG_PERSONAL_FUNCTIONS_ARRAY: Int32 = 0x0091

    public static let TAG_PERSONAL_FUNCTION_VALUES_ARRAY: Int32 = 0x0092

    public static let TAG_FILE_INFO_ARRAY: Int32 = 0x0093

    public static let TAG_AF_POINTS_IN_FOCUS_1D: Int32 = 0x0094

    public static let TAG_LENS_MODEL: Int32 = 0x0095

    public static let TAG_SERIAL_INFO_ARRAY: Int32 = 0x0096

    public static let TAG_DUST_REMOVAL_DATA: Int32 = 0x0097

    public static let TAG_CROP_INFO: Int32 = 0x0098

    public static let TAG_CUSTOM_FUNCTIONS_ARRAY_2: Int32 = 0x0099

    public static let TAG_ASPECT_INFO_ARRAY: Int32 = 0x009A

    public static let TAG_PROCESSING_INFO_ARRAY: Int32 = 0x00A0

    public static let TAG_TONE_CURVE_TABLE: Int32 = 0x00A1

    public static let TAG_SHARPNESS_TABLE: Int32 = 0x00A2

    public static let TAG_SHARPNESS_FREQ_TABLE: Int32 = 0x00A3

    public static let TAG_WHITE_BALANCE_TABLE: Int32 = 0x00A4

    public static let TAG_COLOR_BALANCE_ARRAY: Int32 = 0x00A9

    public static let TAG_MEASURED_COLOR_ARRAY: Int32 = 0x00AA

    public static let TAG_COLOR_TEMPERATURE: Int32 = 0x00AE

    public static let TAG_CANON_FLAGS_ARRAY: Int32 = 0x00B0

    public static let TAG_MODIFIED_INFO_ARRAY: Int32 = 0x00B1

    public static let TAG_TONE_CURVE_MATCHING: Int32 = 0x00B2

    public static let TAG_WHITE_BALANCE_MATCHING: Int32 = 0x00B3

    public static let TAG_COLOR_SPACE: Int32 = 0x00B4

    public static let TAG_PREVIEW_IMAGE_INFO_ARRAY: Int32 = 0x00B6

    public static let TAG_VRD_OFFSET: Int32 = 0x00D0

    public static let TAG_SENSOR_INFO_ARRAY: Int32 = 0x00E0

    public static let TAG_COLOR_DATA_ARRAY_2: Int32 = 0x4001

    public static let TAG_CRW_PARAM: Int32 = 0x4002

    public static let TAG_COLOR_INFO_ARRAY_2: Int32 = 0x4003

    public static let TAG_BLACK_LEVEL: Int32 = 0x4008

    public static let TAG_CUSTOM_PICTURE_STYLE_FILE_NAME: Int32 = 0x4010

    public static let TAG_COLOR_INFO_ARRAY: Int32 = 0x4013

    public static let TAG_VIGNETTING_CORRECTION_ARRAY_1: Int32 = 0x4015

    public static let TAG_VIGNETTING_CORRECTION_ARRAY_2: Int32 = 0x4016

    public static let TAG_LIGHTING_OPTIMIZER_ARRAY: Int32 = 0x4018

    public static let TAG_LENS_INFO_ARRAY: Int32 = 0x4019

    public static let TAG_AMBIANCE_INFO_ARRAY: Int32 = 0x4020

    public static let TAG_FILTER_INFO_ARRAY: Int32 = 0x4024

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_CANON_FIRMWARE_VERSION, "Firmware Version")
        _tagNameMap.add(TAG_CANON_IMAGE_NUMBER, "Image Number")
        _tagNameMap.add(TAG_CANON_IMAGE_TYPE, "Image Type")
        _tagNameMap.add(TAG_CANON_OWNER_NAME, "Owner Name")
        _tagNameMap.add(TAG_CANON_SERIAL_NUMBER, "Camera Serial Number")
        _tagNameMap.add(TAG_CAMERA_INFO_ARRAY, "Camera Info Array")
        _tagNameMap.add(TAG_CANON_FILE_LENGTH, "File Length")
        _tagNameMap.add(TAG_CANON_CUSTOM_FUNCTIONS_ARRAY, "Custom Functions")
        _tagNameMap.add(TAG_MODEL_ID, "Canon Model ID")
        _tagNameMap.add(TAG_MOVIE_INFO_ARRAY, "Movie Info Array")
        _tagNameMap.add(CameraSettings.TAG_AF_POINT_SELECTED, "AF Point Selected")
        _tagNameMap.add(CameraSettings.TAG_CONTINUOUS_DRIVE_MODE, "Continuous Drive Mode")
        _tagNameMap.add(CameraSettings.TAG_CONTRAST, "Contrast")
        _tagNameMap.add(CameraSettings.TAG_EASY_SHOOTING_MODE, "Easy Shooting Mode")
        _tagNameMap.add(CameraSettings.TAG_EXPOSURE_MODE, "Exposure Mode")
        _tagNameMap.add(CameraSettings.TAG_FLASH_DETAILS, "Flash Details")
        _tagNameMap.add(CameraSettings.TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(CameraSettings.TAG_FOCAL_UNITS_PER_MM, "Focal Units per mm")
        _tagNameMap.add(CameraSettings.TAG_FOCUS_MODE_1, "Focus Mode")
        _tagNameMap.add(CameraSettings.TAG_FOCUS_MODE_2, "Focus Mode")
        _tagNameMap.add(CameraSettings.TAG_IMAGE_SIZE, "Image Size")
        _tagNameMap.add(CameraSettings.TAG_ISO, "Iso")
        _tagNameMap.add(CameraSettings.TAG_LONG_FOCAL_LENGTH, "Long Focal Length")
        _tagNameMap.add(CameraSettings.TAG_MACRO_MODE, "Macro Mode")
        _tagNameMap.add(CameraSettings.TAG_METERING_MODE, "Metering Mode")
        _tagNameMap.add(CameraSettings.TAG_SATURATION, "Saturation")
        _tagNameMap.add(CameraSettings.TAG_SELF_TIMER_DELAY, "Self Timer Delay")
        _tagNameMap.add(CameraSettings.TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(CameraSettings.TAG_SHORT_FOCAL_LENGTH, "Short Focal Length")
        _tagNameMap.add(CameraSettings.TAG_QUALITY, "Quality")
        _tagNameMap.add(CameraSettings.TAG_UNKNOWN_2, "Unknown Camera Setting 2")
        _tagNameMap.add(CameraSettings.TAG_UNKNOWN_3, "Unknown Camera Setting 3")
        _tagNameMap.add(CameraSettings.TAG_RECORD_MODE, "Record Mode")
        _tagNameMap.add(CameraSettings.TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(CameraSettings.TAG_FOCUS_TYPE, "Focus Type")
        _tagNameMap.add(CameraSettings.TAG_UNKNOWN_7, "Unknown Camera Setting 7")
        _tagNameMap.add(CameraSettings.TAG_LENS_TYPE, "Lens Type")
        _tagNameMap.add(CameraSettings.TAG_MAX_APERTURE, "Max Aperture")
        _tagNameMap.add(CameraSettings.TAG_MIN_APERTURE, "Min Aperture")
        _tagNameMap.add(CameraSettings.TAG_FLASH_ACTIVITY, "Flash Activity")
        _tagNameMap.add(CameraSettings.TAG_FOCUS_CONTINUOUS, "Focus Continuous")
        _tagNameMap.add(CameraSettings.TAG_AE_SETTING, "AE Setting")
        _tagNameMap.add(CameraSettings.TAG_DISPLAY_APERTURE, "Display Aperture")
        _tagNameMap.add(CameraSettings.TAG_ZOOM_SOURCE_WIDTH, "Zoom Source Width")
        _tagNameMap.add(CameraSettings.TAG_ZOOM_TARGET_WIDTH, "Zoom Target Width")
        _tagNameMap.add(CameraSettings.TAG_SPOT_METERING_MODE, "Spot Metering Mode")
        _tagNameMap.add(CameraSettings.TAG_PHOTO_EFFECT, "Photo Effect")
        _tagNameMap.add(CameraSettings.TAG_MANUAL_FLASH_OUTPUT, "Manual Flash Output")
        _tagNameMap.add(CameraSettings.TAG_COLOR_TONE, "Color Tone")
        _tagNameMap.add(CameraSettings.TAG_SRAW_QUALITY, "SRAW Quality")
        _tagNameMap.add(FocalLength.TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(FocalLength.TAG_SEQUENCE_NUMBER, "Sequence Number")
        _tagNameMap.add(FocalLength.TAG_AF_POINT_USED, "AF Point Used")
        _tagNameMap.add(FocalLength.TAG_FLASH_BIAS, "Flash Bias")
        _tagNameMap.add(FocalLength.TAG_AUTO_EXPOSURE_BRACKETING, "Auto Exposure Bracketing")
        _tagNameMap.add(FocalLength.TAG_AEB_BRACKET_VALUE, "AEB Bracket Value")
        _tagNameMap.add(FocalLength.TAG_SUBJECT_DISTANCE, "Subject Distance")
        _tagNameMap.add(ShotInfo.TAG_AUTO_ISO, "Auto ISO")
        _tagNameMap.add(ShotInfo.TAG_BASE_ISO, "Base ISO")
        _tagNameMap.add(ShotInfo.TAG_MEASURED_EV, "Measured EV")
        _tagNameMap.add(ShotInfo.TAG_TARGET_APERTURE, "Target Aperture")
        _tagNameMap.add(ShotInfo.TAG_TARGET_EXPOSURE_TIME, "Target Exposure Time")
        _tagNameMap.add(ShotInfo.TAG_EXPOSURE_COMPENSATION, "Exposure Compensation")
        _tagNameMap.add(ShotInfo.TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(ShotInfo.TAG_SLOW_SHUTTER, "Slow Shutter")
        _tagNameMap.add(ShotInfo.TAG_SEQUENCE_NUMBER, "Sequence Number")
        _tagNameMap.add(ShotInfo.TAG_OPTICAL_ZOOM_CODE, "Optical Zoom Code")
        _tagNameMap.add(ShotInfo.TAG_CAMERA_TEMPERATURE, "Camera Temperature")
        _tagNameMap.add(ShotInfo.TAG_FLASH_GUIDE_NUMBER, "Flash Guide Number")
        _tagNameMap.add(ShotInfo.TAG_AF_POINTS_IN_FOCUS, "AF Points in Focus")
        _tagNameMap.add(ShotInfo.TAG_FLASH_EXPOSURE_BRACKETING, "Flash Exposure Compensation")
        _tagNameMap.add(ShotInfo.TAG_AUTO_EXPOSURE_BRACKETING, "Auto Exposure Bracketing")
        _tagNameMap.add(ShotInfo.TAG_AEB_BRACKET_VALUE, "AEB Bracket Value")
        _tagNameMap.add(ShotInfo.TAG_CONTROL_MODE, "Control Mode")
        _tagNameMap.add(ShotInfo.TAG_FOCUS_DISTANCE_UPPER, "Focus Distance Upper")
        _tagNameMap.add(ShotInfo.TAG_FOCUS_DISTANCE_LOWER, "Focus Distance Lower")
        _tagNameMap.add(ShotInfo.TAG_F_NUMBER, "F Number")
        _tagNameMap.add(ShotInfo.TAG_EXPOSURE_TIME, "Exposure Time")
        _tagNameMap.add(ShotInfo.TAG_MEASURED_EV_2, "Measured EV 2")
        _tagNameMap.add(ShotInfo.TAG_BULB_DURATION, "Bulb Duration")
        _tagNameMap.add(ShotInfo.TAG_CAMERA_TYPE, "Camera Type")
        _tagNameMap.add(ShotInfo.TAG_AUTO_ROTATE, "Auto Rotate")
        _tagNameMap.add(ShotInfo.TAG_ND_FILTER, "ND Filter")
        _tagNameMap.add(ShotInfo.TAG_SELF_TIMER_2, "Self Timer 2")
        _tagNameMap.add(ShotInfo.TAG_FLASH_OUTPUT, "Flash Output")
        _tagNameMap.add(Panorama.TAG_PANORAMA_FRAME_NUMBER, "Panorama Frame Number")
        _tagNameMap.add(Panorama.TAG_PANORAMA_DIRECTION, "Panorama Direction")
        _tagNameMap.add(AFInfo.TAG_NUM_AF_POINTS, "AF Point Count")
        _tagNameMap.add(AFInfo.TAG_VALID_AF_POINTS, "Valid AF Point Count")
        _tagNameMap.add(AFInfo.TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(AFInfo.TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(AFInfo.TAG_AF_IMAGE_WIDTH, "AF Image Width")
        _tagNameMap.add(AFInfo.TAG_AF_IMAGE_HEIGHT, "AF Image Height")
        _tagNameMap.add(AFInfo.TAG_AF_AREA_WIDTH, "AF Area Width")
        _tagNameMap.add(AFInfo.TAG_AF_AREA_HEIGHT, "AF Area Height")
        _tagNameMap.add(AFInfo.TAG_AF_AREA_X_POSITIONS, "AF Area X Positions")
        _tagNameMap.add(AFInfo.TAG_AF_AREA_Y_POSITIONS, "AF Area Y Positions")
        _tagNameMap.add(AFInfo.TAG_AF_POINTS_IN_FOCUS, "AF Points in Focus")
        _tagNameMap.add(AFInfo.TAG_PRIMARY_AF_POINT_1, "Primary AF Point 1")
        _tagNameMap.add(AFInfo.TAG_PRIMARY_AF_POINT_2, "Primary AF Point 2")
        _tagNameMap.add(TAG_THUMBNAIL_IMAGE_VALID_AREA, "Thumbnail Image Valid Area")
        _tagNameMap.add(TAG_SERIAL_NUMBER_FORMAT, "Serial Number Format")
        _tagNameMap.add(TAG_SUPER_MACRO, "Super Macro")
        _tagNameMap.add(TAG_DATE_STAMP_MODE, "Date Stamp Mode")
        _tagNameMap.add(TAG_MY_COLORS, "My Colors")
        _tagNameMap.add(TAG_FIRMWARE_REVISION, "Firmware Revision")
        _tagNameMap.add(TAG_CATEGORIES, "Categories")
        _tagNameMap.add(TAG_FACE_DETECT_ARRAY_1, "Face Detect Array 1")
        _tagNameMap.add(TAG_FACE_DETECT_ARRAY_2, "Face Detect Array 2")
        _tagNameMap.add(TAG_AF_INFO_ARRAY_2, "AF Info Array 2")
        _tagNameMap.add(TAG_IMAGE_UNIQUE_ID, "Image Unique ID")
        _tagNameMap.add(TAG_RAW_DATA_OFFSET, "Raw Data Offset")
        _tagNameMap.add(TAG_ORIGINAL_DECISION_DATA_OFFSET, "Original Decision Data Offset")
        _tagNameMap.add(TAG_CUSTOM_FUNCTIONS_1D_ARRAY, "Custom Functions (1D) Array")
        _tagNameMap.add(TAG_PERSONAL_FUNCTIONS_ARRAY, "Personal Functions Array")
        _tagNameMap.add(TAG_PERSONAL_FUNCTION_VALUES_ARRAY, "Personal Function Values Array")
        _tagNameMap.add(TAG_FILE_INFO_ARRAY, "File Info Array")
        _tagNameMap.add(TAG_AF_POINTS_IN_FOCUS_1D, "AF Points in Focus (1D)")
        _tagNameMap.add(TAG_LENS_MODEL, "Lens Model")
        _tagNameMap.add(TAG_SERIAL_INFO_ARRAY, "Serial Info Array")
        _tagNameMap.add(TAG_DUST_REMOVAL_DATA, "Dust Removal Data")
        _tagNameMap.add(TAG_CROP_INFO, "Crop Info")
        _tagNameMap.add(TAG_CUSTOM_FUNCTIONS_ARRAY_2, "Custom Functions Array 2")
        _tagNameMap.add(TAG_ASPECT_INFO_ARRAY, "Aspect Information Array")
        _tagNameMap.add(TAG_PROCESSING_INFO_ARRAY, "Processing Information Array")
        _tagNameMap.add(TAG_TONE_CURVE_TABLE, "Tone Curve Table")
        _tagNameMap.add(TAG_SHARPNESS_TABLE, "Sharpness Table")
        _tagNameMap.add(TAG_SHARPNESS_FREQ_TABLE, "Sharpness Frequency Table")
        _tagNameMap.add(TAG_WHITE_BALANCE_TABLE, "White Balance Table")
        _tagNameMap.add(TAG_COLOR_BALANCE_ARRAY, "Color Balance Array")
        _tagNameMap.add(TAG_MEASURED_COLOR_ARRAY, "Measured Color Array")
        _tagNameMap.add(TAG_COLOR_TEMPERATURE, "Color Temperature")
        _tagNameMap.add(TAG_CANON_FLAGS_ARRAY, "Canon Flags Array")
        _tagNameMap.add(TAG_MODIFIED_INFO_ARRAY, "Modified Information Array")
        _tagNameMap.add(TAG_TONE_CURVE_MATCHING, "Tone Curve Matching")
        _tagNameMap.add(TAG_WHITE_BALANCE_MATCHING, "White Balance Matching")
        _tagNameMap.add(TAG_COLOR_SPACE, "Color Space")
        _tagNameMap.add(TAG_PREVIEW_IMAGE_INFO_ARRAY, "Preview Image Info Array")
        _tagNameMap.add(TAG_VRD_OFFSET, "VRD Offset")
        _tagNameMap.add(TAG_SENSOR_INFO_ARRAY, "Sensor Information Array")
        _tagNameMap.add(TAG_COLOR_DATA_ARRAY_2, "Color Data Array 1")
        _tagNameMap.add(TAG_CRW_PARAM, "CRW Parameters")
        _tagNameMap.add(TAG_COLOR_INFO_ARRAY_2, "Color Data Array 2")
        _tagNameMap.add(TAG_BLACK_LEVEL, "Black Level")
        _tagNameMap.add(TAG_CUSTOM_PICTURE_STYLE_FILE_NAME, "Custom Picture Style File Name")
        _tagNameMap.add(TAG_COLOR_INFO_ARRAY, "Color Info Array")
        _tagNameMap.add(TAG_VIGNETTING_CORRECTION_ARRAY_1, "Vignetting Correction Array 1")
        _tagNameMap.add(TAG_VIGNETTING_CORRECTION_ARRAY_2, "Vignetting Correction Array 2")
        _tagNameMap.add(TAG_LIGHTING_OPTIMIZER_ARRAY, "Lighting Optimizer Array")
        _tagNameMap.add(TAG_LENS_INFO_ARRAY, "Lens Info Array")
        _tagNameMap.add(TAG_AMBIANCE_INFO_ARRAY, "Ambiance Info Array")
        _tagNameMap.add(TAG_FILTER_INFO_ARRAY, "Filter Info Array")
    }

    public init() {
        super()
        this.setDescriptor(CanonMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Canon Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func setObjectArray<T>(tagType:Int32, array:Array<T>): Unit {
        if (!(array is Array<Int32>)) {
            super.setObjectArray(tagType, array)
            return;
        }
        match (tagType) {
            case TAG_CAMERA_SETTINGS_ARRAY => 
                let ints = (array as Array<Int32>).getOrThrow()
                for (i in 0..ints.size) {
                    setInt(CameraSettings.OFFSET + Int32(i), ints[i])
                }
            case TAG_FOCAL_LENGTH_ARRAY =>
                let ints = (array as Array<Int32>).getOrThrow()
                for (i in 0..ints.size) {
                    setInt(FocalLength.OFFSET + Int32(i), ints[i])  
                }
            case TAG_SHOT_INFO_ARRAY =>  
                let ints = (array as Array<Int32>).getOrThrow()
                for (i in 0..ints.size) {
                    setInt(ShotInfo.OFFSET + Int32(i), ints[i])  
                }
            case TAG_PANORAMA_ARRAY => 
                let ints = (array as Array<Int32>).getOrThrow()
                for (i in 0..ints.size) {
                    setInt(Panorama.OFFSET + Int32(i), ints[i])  
                }
            case TAG_AF_INFO_ARRAY => 
                let values = (array as Array<Int32>).getOrThrow()
                let numafpoints = values[0];
                var tagnumber: Int32 = 0;
                var i = 0
                while (i < values.size) {
                    if (AFInfo.OFFSET + tagnumber == AFInfo.TAG_AF_AREA_X_POSITIONS ||
                        AFInfo.OFFSET + tagnumber == AFInfo.TAG_AF_AREA_Y_POSITIONS) {
                        // There could be incorrect data in the array, so boundary check
                        if (values.size - 1 >= (i + Int64(numafpoints))) {
                            var areaPositions = Array<Int32>(Int64(numafpoints),repeat: 0)
                            for (j in 0..areaPositions.size){
                                areaPositions[j] = values[i + j]
                            }
                            super.setIntArray(AFInfo.OFFSET + tagnumber, areaPositions)
                        }
                        i += Int64(numafpoints) - 1;   // assume these bytes are processed and skip
                    } else if (AFInfo.OFFSET + tagnumber == AFInfo.TAG_AF_POINTS_IN_FOCUS) {
                        var pointsInFocus = Array<Int32>(Int64((numafpoints + 15) / 16),repeat: 0)
                        // There could be incorrect data in the array, so boundary check
                        if (values.size - 1 >= (i + pointsInFocus.size)) {
                            for (j in 0..pointsInFocus.size) {
                                pointsInFocus[j] = values[i + j]
                            }
                            super.setIntArray(AFInfo.OFFSET + tagnumber, pointsInFocus);
                        }
                        i += pointsInFocus.size - 1;  // assume these bytes are processed and skip
                    } else {
                        super.setInt(AFInfo.OFFSET + tagnumber, values[i])
                    }
                    tagnumber++
                    i++
                }
            case _ => super.setObject(tagType, array)
        }
    }

    public override func getClassName():String {
        return _class_Name
    }
}


public class CameraSettings {

    // These 'sub'-tag values have been created for consistency -- they don't exist within the exif segment
    public static let OFFSET: Int32 = 0xC100

    /**
        * 1 = Macro
        * 2 = Normal
        */
    public static let TAG_MACRO_MODE: Int32 = OFFSET + 0x01
    public static let TAG_SELF_TIMER_DELAY: Int32 = OFFSET + 0x02
    /**
        * 2 = Normal
        * 3 = Fine
        * 5 = Superfine
        */
    public static let TAG_QUALITY: Int32 = OFFSET + 0x03
    /**
        * 0 = Flash Not Fired
        * 1 = Auto
        * 2 = On
        * 3 = Red Eye Reduction
        * 4 = Slow Synchro
        * 5 = Auto + Red Eye Reduction
        * 6 = On + Red Eye Reduction
        * 16 = External Flash
        */
    public static let TAG_FLASH_MODE: Int32 = OFFSET + 0x04
    /**
        * 0 = Single Frame or Timer Mode
        * 1 = Continuous
        */
    public static let TAG_CONTINUOUS_DRIVE_MODE: Int32 = OFFSET + 0x05
    public static let TAG_UNKNOWN_2: Int32 = OFFSET + 0x06
    /**
        * 0 = One-Shot
        * 1 = AI Servo
        * 2 = AI Focus
        * 3 = Manual Focus
        * 4 = Single
        * 5 = Continuous
        * 6 = Manual Focus
        */
    public static let TAG_FOCUS_MODE_1: Int32 = OFFSET + 0x07
    public static let TAG_UNKNOWN_3: Int32 = OFFSET + 0x08
    public static let TAG_RECORD_MODE: Int32 = OFFSET + 0x09
    /**
        * 0 = Large
        * 1 = Medium
        * 2 = Small
        */
    public static let TAG_IMAGE_SIZE: Int32 = OFFSET + 0x0A
    /**
        * 0 = Full Auto
        * 1 = Manual
        * 2 = Landscape
        * 3 = Fast Shutter
        * 4 = Slow Shutter
        * 5 = Night
        * 6 = Black &amp White
        * 7 = Sepia
        * 8 = Portrait
        * 9 = Sports
        * 10 = Macro / Close-Up
        * 11 = Pan Focus
        */
    public static let TAG_EASY_SHOOTING_MODE: Int32 = OFFSET + 0x0B
    /**
        * 0 = No Digital Zoom
        * 1 = 2x
        * 2 = 4x
        */
    public static let TAG_DIGITAL_ZOOM: Int32 = OFFSET + 0x0C
    /**
        * 0 = Normal
        * 1 = High
        * 65535 = Low
        */
    public static let TAG_CONTRAST: Int32 = OFFSET + 0x0D
    /**
        * 0 = Normal
        * 1 = High
        * 65535 = Low
        */
    public static let TAG_SATURATION: Int32 = OFFSET + 0x0E
    /**
        * 0 = Normal
        * 1 = High
        * 65535 = Low
        */
    public static let TAG_SHARPNESS: Int32 = OFFSET + 0x0F
    /**
        * 0 = Check ISOSpeedRatings EXIF tag for ISO Speed
        * 15 = Auto ISO
        * 16 = ISO 50
        * 17 = ISO 100
        * 18 = ISO 200
        * 19 = ISO 400
        */
    public static let TAG_ISO: Int32 = OFFSET + 0x10
    /**
        * 3 = Evaluative
        * 4 = Partial
        * 5 = Centre Weighted
        */
    public static let TAG_METERING_MODE: Int32 = OFFSET + 0x11
    /**
        * 0 = Manual
        * 1 = Auto
        * 3 = Close-up (Macro)
        * 8 = Locked (Pan Mode)
        */
    public static let TAG_FOCUS_TYPE: Int32 = OFFSET + 0x12
    /**
        * 12288 = None (Manual Focus)
        * 12289 = Auto Selected
        * 12290 = Right
        * 12291 = Centre
        * 12292 = Left
        */
    public static let TAG_AF_POINT_SELECTED: Int32 = OFFSET + 0x13
    /**
        * 0 = Easy Shooting (See Easy Shooting Mode)
        * 1 = Program
        * 2 = Tv-Priority
        * 3 = Av-Priority
        * 4 = Manual
        * 5 = A-DEP
        */
    public static let TAG_EXPOSURE_MODE: Int32 = OFFSET + 0x14
    public static let TAG_UNKNOWN_7: Int32 = OFFSET + 0x15
    public static let TAG_LENS_TYPE: Int32 = OFFSET + 0x16
    public static let TAG_LONG_FOCAL_LENGTH: Int32 = OFFSET + 0x17
    public static let TAG_SHORT_FOCAL_LENGTH: Int32 = OFFSET + 0x18
    public static let TAG_FOCAL_UNITS_PER_MM: Int32 = OFFSET + 0x19
    public static let TAG_MAX_APERTURE: Int32 = OFFSET + 0x1A
    public static let TAG_MIN_APERTURE: Int32 = OFFSET + 0x1B
    /**
        * 0 = Flash Did Not Fire
        * 1 = Flash Fired
        */
    public static let TAG_FLASH_ACTIVITY: Int32 = OFFSET + 0x1C
    public static let TAG_FLASH_DETAILS: Int32 = OFFSET + 0x1D
    public static let TAG_FOCUS_CONTINUOUS: Int32 = OFFSET + 0x1E
    public static let TAG_AE_SETTING: Int32 = OFFSET + 0x1F
    /**
        * 0 = Focus Mode: Single
        * 1 = Focus Mode: Continuous
        */
    public static let TAG_FOCUS_MODE_2: Int32 = OFFSET + 0x20

    public static let TAG_DISPLAY_APERTURE: Int32 = OFFSET + 0x21
    public static let TAG_ZOOM_SOURCE_WIDTH: Int32 = OFFSET + 0x22
    public static let TAG_ZOOM_TARGET_WIDTH: Int32 = OFFSET + 0x23

    public static let TAG_SPOT_METERING_MODE: Int32 = OFFSET + 0x25
    public static let TAG_PHOTO_EFFECT: Int32 = OFFSET + 0x26
    public static let TAG_MANUAL_FLASH_OUTPUT: Int32 = OFFSET + 0x27

    public static let TAG_COLOR_TONE: Int32 = OFFSET + 0x29
    public static let TAG_SRAW_QUALITY: Int32 = OFFSET + 0x2D
}
public class FocalLength {

    public static let OFFSET: Int32 = 0xC200

    /**
        * 0 = Auto
        * 1 = Sunny
        * 2 = Cloudy
        * 3 = Tungsten
        * 4 = Florescent
        * 5 = Flash
        * 6 = Custom
        */
    public static let TAG_WHITE_BALANCE: Int32 = OFFSET + 0x07
    public static let TAG_SEQUENCE_NUMBER: Int32 = OFFSET + 0x09
    public static let TAG_AF_POINT_USED: Int32 = OFFSET + 0x0E
    /**
        * The value of this tag may be translated into a flash bias value, in EV.
        *
        * 0xffc0 = -2 EV
        * 0xffcc = -1.67 EV
        * 0xffd0 = -1.5 EV
        * 0xffd4 = -1.33 EV
        * 0xffe0 = -1 EV
        * 0xffec = -0.67 EV
        * 0xfff0 = -0.5 EV
        * 0xfff4 = -0.33 EV
        * 0x0000 = 0 EV
        * 0x000c = 0.33 EV
        * 0x0010 = 0.5 EV
        * 0x0014 = 0.67 EV
        * 0x0020 = 1 EV
        * 0x002c = 1.33 EV
        * 0x0030 = 1.5 EV
        * 0x0034 = 1.67 EV
        * 0x0040 = 2 EV
        */
    public static let TAG_FLASH_BIAS: Int32 = OFFSET + 0x0F
    public static let TAG_AUTO_EXPOSURE_BRACKETING: Int32 = OFFSET + 0x10
    public static let TAG_AEB_BRACKET_VALUE: Int32 = OFFSET + 0x11
    public static let TAG_SUBJECT_DISTANCE: Int32 = OFFSET + 0x13
}
public class ShotInfo {
    // These 'sub'-tag values have been created for consistency -- they don't exist within the exif segment

    public static let OFFSET: Int32 = 0xC400

    public static let TAG_AUTO_ISO: Int32 = OFFSET + 1
    public static let TAG_BASE_ISO: Int32 = OFFSET + 2
    public static let TAG_MEASURED_EV: Int32 = OFFSET + 3
    public static let TAG_TARGET_APERTURE: Int32 = OFFSET + 4
    public static let TAG_TARGET_EXPOSURE_TIME: Int32 = OFFSET + 5
    public static let TAG_EXPOSURE_COMPENSATION: Int32 = OFFSET + 6
    public static let TAG_WHITE_BALANCE: Int32 = OFFSET + 7
    public static let TAG_SLOW_SHUTTER: Int32 = OFFSET + 8
    public static let TAG_SEQUENCE_NUMBER: Int32 = OFFSET + 9
    public static let TAG_OPTICAL_ZOOM_CODE: Int32 = OFFSET + 10
    public static let TAG_CAMERA_TEMPERATURE: Int32 = OFFSET + 12
    public static let TAG_FLASH_GUIDE_NUMBER: Int32 = OFFSET + 13
    public static let TAG_AF_POINTS_IN_FOCUS: Int32 = OFFSET + 14
    public static let TAG_FLASH_EXPOSURE_BRACKETING: Int32 = OFFSET + 15
    public static let TAG_AUTO_EXPOSURE_BRACKETING: Int32 = OFFSET + 16
    public static let TAG_AEB_BRACKET_VALUE: Int32 = OFFSET + 17
    public static let TAG_CONTROL_MODE: Int32 = OFFSET + 18
    public static let TAG_FOCUS_DISTANCE_UPPER: Int32 = OFFSET + 19
    public static let TAG_FOCUS_DISTANCE_LOWER: Int32 = OFFSET + 20
    public static let TAG_F_NUMBER: Int32 = OFFSET + 21
    public static let TAG_EXPOSURE_TIME: Int32 = OFFSET + 22
    public static let TAG_MEASURED_EV_2: Int32 = OFFSET + 23
    public static let TAG_BULB_DURATION: Int32 = OFFSET + 24
    public static let TAG_CAMERA_TYPE: Int32 = OFFSET + 26
    public static let TAG_AUTO_ROTATE: Int32 = OFFSET + 27
    public static let TAG_ND_FILTER: Int32 = OFFSET + 28
    public static let TAG_SELF_TIMER_2: Int32 = OFFSET + 29
    public static let TAG_FLASH_OUTPUT: Int32 = OFFSET + 33
}

public class Panorama{
    // These 'sub'-tag values have been created for consistency -- they don't exist within the exif segment

    public static let OFFSET: Int32 = 0xC500

    public static let TAG_PANORAMA_FRAME_NUMBER: Int32 = OFFSET + 2
    public static let TAG_PANORAMA_DIRECTION: Int32 = OFFSET + 5
}

public class AFInfo {
    // These 'sub'-tag values have been created for consistency -- they don't exist within the exif segment

    public static let OFFSET: Int32 = 0xD200

    public static let TAG_NUM_AF_POINTS: Int32 = OFFSET
    public static let TAG_VALID_AF_POINTS: Int32 = OFFSET + 1
    public static let TAG_IMAGE_WIDTH: Int32 = OFFSET + 2
    public static let TAG_IMAGE_HEIGHT: Int32 = OFFSET + 3
    public static let TAG_AF_IMAGE_WIDTH: Int32 = OFFSET + 4
    public static let TAG_AF_IMAGE_HEIGHT: Int32 = OFFSET + 5
    public static let TAG_AF_AREA_WIDTH: Int32 = OFFSET + 6
    public static let TAG_AF_AREA_HEIGHT: Int32 = OFFSET + 7
    public static let TAG_AF_AREA_X_POSITIONS: Int32 = OFFSET + 8
    public static let TAG_AF_AREA_Y_POSITIONS: Int32 = OFFSET + 9
    public static let TAG_AF_POINTS_IN_FOCUS: Int32 = OFFSET + 10
    public static let TAG_PRIMARY_AF_POINT_1: Int32 = OFFSET + 11
    public static let TAG_PRIMARY_AF_POINT_2: Int32 = OFFSET + 12 // not sure why there are two of these
}