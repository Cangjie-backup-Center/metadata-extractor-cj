/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public class OlympusCameraSettings {
    public static let OFFSET : Int32  = 0xF000

    public static let TAG_EXPOSURE_MODE : Int32 = OFFSET + 2

    public static let TAG_FLASH_MODE : Int32 = OFFSET + 3

    public static let TAG_WHITE_BALANCE : Int32 = OFFSET + 4

    public static let TAG_IMAGE_SIZE : Int32 = OFFSET + 5

    public static let TAG_IMAGE_QUALITY : Int32 = OFFSET + 6

    public static let TAG_SHOOTING_MODE : Int32 = OFFSET + 7

    public static let TAG_METERING_MODE : Int32 = OFFSET + 8

    public static let TAG_APEX_FILM_SPEED_VALUE : Int32 = OFFSET + 9

    public static let TAG_APEX_SHUTTER_SPEED_TIME_VALUE : Int32 = OFFSET + 10

    public static let TAG_APEX_APERTURE_VALUE : Int32 = OFFSET + 11

    public static let TAG_MACRO_MODE : Int32 = OFFSET + 12

    public static let TAG_DIGITAL_ZOOM : Int32 = OFFSET + 13

    public static let TAG_EXPOSURE_COMPENSATION : Int32 = OFFSET + 14

    public static let TAG_BRACKET_STEP : Int32 = OFFSET + 15

    public static let TAG_INTERVAL_LENGTH : Int32 = OFFSET + 17

    public static let TAG_INTERVAL_NUMBER : Int32 = OFFSET + 18

    public static let TAG_FOCAL_LENGTH : Int32 = OFFSET + 19

    public static let TAG_FOCUS_DISTANCE : Int32 = OFFSET + 20

    public static let TAG_FLASH_FIRED : Int32 = OFFSET + 21

    public static let TAG_DATE : Int32 = OFFSET + 22

    public static let TAG_TIME : Int32 = OFFSET + 23

    public static let TAG_MAX_APERTURE_AT_FOCAL_LENGTH : Int32 = OFFSET + 24

    // 25, 26 missing
    public static let TAG_FILE_NUMBER_MEMORY : Int32  = OFFSET + 27;

    public static let TAG_LAST_FILE_NUMBER : Int32  = OFFSET + 28;

    public static let TAG_WHITE_BALANCE_RED : Int32 = OFFSET + 29

    public static let TAG_WHITE_BALANCE_GREEN : Int32 = OFFSET + 30

    public static let TAG_WHITE_BALANCE_BLUE : Int32 = OFFSET + 31

    public static let TAG_SATURATION : Int32 = OFFSET + 32

    public static let TAG_CONTRAST : Int32 = OFFSET + 33

    public static let TAG_SHARPNESS : Int32 = OFFSET + 34

    public static let TAG_SUBJECT_PROGRAM : Int32 = OFFSET + 35

    public static let TAG_FLASH_COMPENSATION : Int32 = OFFSET + 36

    public static let TAG_ISO_SETTING : Int32 = OFFSET + 37

    public static let TAG_CAMERA_MODEL : Int32 = OFFSET + 38

    public static let TAG_INTERVAL_MODE : Int32 = OFFSET + 39

    public static let TAG_FOLDER_NAME : Int32 = OFFSET + 40

    public static let TAG_COLOR_MODE : Int32 = OFFSET + 41

    public static let TAG_COLOR_FILTER : Int32 = OFFSET + 42

    public static let TAG_BLACK_AND_WHITE_FILTER : Int32 = OFFSET + 43

    public static let TAG_INTERNAL_FLASH : Int32 = OFFSET + 44

    public static let TAG_APEX_BRIGHTNESS_VALUE : Int32 = OFFSET + 45

    public static let TAG_SPOT_FOCUS_POINT_X_COORDINATE : Int32 = OFFSET + 46

    public static let TAG_SPOT_FOCUS_POINT_Y_COORDINATE : Int32 = OFFSET + 47

    public static let TAG_WIDE_FOCUS_ZONE : Int32 = OFFSET + 48

    public static let TAG_FOCUS_MODE : Int32 = OFFSET + 49

    public static let TAG_FOCUS_AREA : Int32 = OFFSET + 50

    public static let TAG_DEC_SWITCH_POSITION : Int32 = OFFSET + 51
}