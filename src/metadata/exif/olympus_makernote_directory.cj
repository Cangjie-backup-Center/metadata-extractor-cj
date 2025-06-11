/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusMakernoteDirectory <: Directory {

    private static let _class_Name = "OlympusMakernoteDirectory"

    public func getClassName():String {
        return _class_Name
    }

    public init() {
        this.setDescriptor(OlympusMakernoteDescriptor(this))
    }

    public static let TAG_MAKERNOTE_VERSION : Int32 = 0x0000

    public static let TAG_CAMERA_SETTINGS_1 : Int32 = 0x0001

    public static let TAG_CAMERA_SETTINGS_2 : Int32 = 0x0003

    public static let TAG_COMPRESSED_IMAGE_SIZE : Int32 = 0x0040

    public static let TAG_MINOLTA_THUMBNAIL_OFFSET_1 : Int32 = 0x0081

    public static let TAG_MINOLTA_THUMBNAIL_OFFSET_2 : Int32 = 0x0088

    public static let TAG_MINOLTA_THUMBNAIL_LENGTH : Int32 = 0x0089

    public static let TAG_THUMBNAIL_IMAGE : Int32 = 0x0100

    public static let TAG_COLOUR_MODE : Int32 = 0x0101

    public static let TAG_IMAGE_QUALITY_1 : Int32 = 0x0102

    public static let TAG_IMAGE_QUALITY_2 : Int32 = 0x0103

    public static let TAG_BODY_FIRMWARE_VERSION : Int32 = 0x0104

    public static let TAG_SPECIAL_MODE : Int32 = 0x0200

    public static let TAG_JPEG_QUALITY : Int32 = 0x0201

    public static let TAG_MACRO_MODE : Int32 = 0x0202

    public static let TAG_BW_MODE : Int32 = 0x0203

    public static let TAG_DIGITAL_ZOOM : Int32 = 0x0204

    public static let TAG_FOCAL_PLANE_DIAGONAL : Int32 = 0x0205

    public static let TAG_LENS_DISTORTION_PARAMETERS : Int32 = 0x0206

    public static let TAG_CAMERA_TYPE : Int32 = 0x0207

    public static let TAG_PICT_INFO : Int32 = 0x0208

    public static let TAG_CAMERA_ID : Int32 = 0x0209

    public static let TAG_IMAGE_WIDTH : Int32 = 0x020B

    public static let TAG_IMAGE_HEIGHT : Int32 = 0x020C

    public static let TAG_ORIGINAL_MANUFACTURER_MODEL : Int32 = 0x020D

    public static let TAG_PREVIEW_IMAGE : Int32 = 0x0280

    public static let TAG_PRE_CAPTURE_FRAMES : Int32 = 0x0300

    public static let TAG_WHITE_BOARD : Int32 = 0x0301

    public static let TAG_ONE_TOUCH_WB : Int32 = 0x0302

    public static let TAG_WHITE_BALANCE_BRACKET : Int32 = 0x0303

    public static let TAG_WHITE_BALANCE_BIAS : Int32 = 0x0304

    public static let TAG_SCENE_MODE : Int32 = 0x0403

    public static let TAG_SERIAL_NUMBER_1 : Int32 = 0x0404

    public static let TAG_FIRMWARE : Int32 = 0x0405

    public static let TAG_PRINT_IMAGE_MATCHING_INFO : Int32 = 0x0E00

    public static let TAG_DATA_DUMP_1 : Int32 = 0x0F00

    public static let TAG_DATA_DUMP_2 : Int32 = 0x0F01

    public static let TAG_SHUTTER_SPEED_VALUE : Int32 = 0x1000

    public static let TAG_ISO_VALUE : Int32 = 0x1001

    public static let TAG_APERTURE_VALUE : Int32 = 0x1002

    public static let TAG_BRIGHTNESS_VALUE : Int32 = 0x1003

    public static let TAG_FLASH_MODE : Int32 = 0x1004

    public static let TAG_FLASH_DEVICE : Int32 = 0x1005

    public static let TAG_BRACKET : Int32 = 0x1006

    public static let TAG_SENSOR_TEMPERATURE : Int32 = 0x1007

    public static let TAG_LENS_TEMPERATURE : Int32 = 0x1008

    public static let TAG_LIGHT_CONDITION : Int32 = 0x1009

    public static let TAG_FOCUS_RANGE : Int32 = 0x100A

    public static let TAG_FOCUS_MODE : Int32 = 0x100B

    public static let TAG_FOCUS_DISTANCE : Int32 = 0x100C

    public static let TAG_ZOOM : Int32 = 0x100D

    public static let TAG_MACRO_FOCUS : Int32 = 0x100E

    public static let TAG_SHARPNESS : Int32 = 0x100F

    public static let TAG_FLASH_CHARGE_LEVEL : Int32 = 0x1010

    public static let TAG_COLOUR_MATRIX : Int32 = 0x1011

    public static let TAG_BLACK_LEVEL : Int32 = 0x1012

    public static let TAG_COLOR_TEMPERATURE_BG : Int32 = 0x1013

    public static let TAG_COLOR_TEMPERATURE_RG : Int32 = 0x1014

    public static let TAG_WB_MODE : Int32 = 0x1015

    public static let TAG_RED_BALANCE : Int32 = 0x1017

    public static let TAG_BLUE_BALANCE : Int32 = 0x1018

    public static let TAG_COLOR_MATRIX_NUMBER : Int32 = 0x1019

    public static let TAG_SERIAL_NUMBER_2 : Int32 = 0x101A

    public static let TAG_EXTERNAL_FLASH_AE1_0 : Int32 = 0x101B

    public static let TAG_EXTERNAL_FLASH_AE2_0 : Int32 = 0x101C

    public static let TAG_INTERNAL_FLASH_AE1_0 : Int32 = 0x101D

    public static let TAG_INTERNAL_FLASH_AE2_0 : Int32 = 0x101E

    public static let TAG_EXTERNAL_FLASH_AE1 : Int32 = 0x101F

    public static let TAG_EXTERNAL_FLASH_AE2 : Int32 = 0x1020

    public static let TAG_INTERNAL_FLASH_AE1 : Int32 = 0x1021

    public static let TAG_INTERNAL_FLASH_AE2 : Int32 = 0x1022

    public static let TAG_FLASH_BIAS : Int32 = 0x1023

    public static let TAG_INTERNAL_FLASH_TABLE : Int32 = 0x1024

    public static let TAG_EXTERNAL_FLASH_G_VALUE : Int32 = 0x1025

    public static let TAG_EXTERNAL_FLASH_BOUNCE : Int32 = 0x1026

    public static let TAG_EXTERNAL_FLASH_ZOOM : Int32 = 0x1027

    public static let TAG_EXTERNAL_FLASH_MODE : Int32 = 0x1028

    public static let TAG_CONTRAST : Int32 = 0x1029

    public static let TAG_SHARPNESS_FACTOR : Int32 = 0x102A

    public static let TAG_COLOUR_CONTROL : Int32 = 0x102B

    public static let TAG_VALID_BITS : Int32 = 0x102C

    public static let TAG_CORING_FILTER : Int32 = 0x102D

    public static let TAG_OLYMPUS_IMAGE_WIDTH : Int32 = 0x102E

    public static let TAG_OLYMPUS_IMAGE_HEIGHT : Int32 = 0x102F

    public static let TAG_SCENE_DETECT : Int32 = 0x1030

    public static let TAG_SCENE_AREA : Int32 = 0x1031

    public static let TAG_SCENE_DETECT_DATA : Int32 = 0x1033

    public static let TAG_COMPRESSION_RATIO : Int32 = 0x1034

    public static let TAG_PREVIEW_IMAGE_VALID : Int32 = 0x1035

    public static let TAG_PREVIEW_IMAGE_START : Int32 = 0x1036

    public static let TAG_PREVIEW_IMAGE_LENGTH : Int32 = 0x1037

    public static let TAG_AF_RESULT : Int32 = 0x1038

    public static let TAG_CCD_SCAN_MODE : Int32 = 0x1039

    public static let TAG_NOISE_REDUCTION : Int32 = 0x103A

    public static let TAG_INFINITY_LENS_STEP : Int32 = 0x103B

    public static let TAG_NEAR_LENS_STEP : Int32 = 0x103C

    public static let TAG_LIGHT_VALUE_CENTER : Int32 = 0x103D

    public static let TAG_LIGHT_VALUE_PERIPHERY : Int32 = 0x103E

    public static let TAG_FIELD_COUNT : Int32 = 0x103F

    public static let TAG_EQUIPMENT : Int32 = 0x2010

    public static let TAG_CAMERA_SETTINGS : Int32 = 0x2020

    public static let TAG_RAW_DEVELOPMENT : Int32 = 0x2030

    public static let TAG_RAW_DEVELOPMENT_2 : Int32 = 0x2031

    public static let TAG_IMAGE_PROCESSING : Int32 = 0x2040

    public static let TAG_FOCUS_INFO : Int32 = 0x2050

    public static let TAG_RAW_INFO : Int32 = 0x3000

    public static let TAG_MAIN_INFO : Int32 = 0x4000

    private static let _tagNameMap = HashMap<Int32, String>()
    /**
     * These values are currently decoded only for Olympus models.  Models with
     * Olympus-style maker notes from other brands such as Acer, BenQ, Hitachi, HP,
     * Premier, Konica-Minolta, Maginon, Ricoh, Rollei, SeaLife, Sony, Supra,
     * Vivitar are not listed.
     *
     *
     * Converted from Exiftool version 10.33 created by Phil Harvey
     * http://www.sno.phy.queensu.ca/~phil/exiftool/
     * lib\Image\ExifTool\Olympus.pm
     */
    static let OlympusCameraTypes = HashMap<String, String>()

    static init(){
        initTagNameMap()
        initOlympusCameraTypes()
    }

    static func initTagNameMap() {
        _tagNameMap.add(TAG_MAKERNOTE_VERSION, "Makernote Version")
        _tagNameMap.add(TAG_CAMERA_SETTINGS_1, "Camera Settings")
        _tagNameMap.add(TAG_CAMERA_SETTINGS_2, "Camera Settings")
        _tagNameMap.add(TAG_COMPRESSED_IMAGE_SIZE, "Compressed Image Size")
        _tagNameMap.add(TAG_MINOLTA_THUMBNAIL_OFFSET_1, "Thumbnail Offset")
        _tagNameMap.add(TAG_MINOLTA_THUMBNAIL_OFFSET_2, "Thumbnail Offset")
        _tagNameMap.add(TAG_MINOLTA_THUMBNAIL_LENGTH, "Thumbnail Length")
        _tagNameMap.add(TAG_THUMBNAIL_IMAGE, "Thumbnail Image")
        _tagNameMap.add(TAG_COLOUR_MODE, "Colour Mode")
        _tagNameMap.add(TAG_IMAGE_QUALITY_1, "Image Quality")
        _tagNameMap.add(TAG_IMAGE_QUALITY_2, "Image Quality")
        _tagNameMap.add(TAG_BODY_FIRMWARE_VERSION, "Body Firmware Version")
        _tagNameMap.add(TAG_SPECIAL_MODE, "Special Mode")
        _tagNameMap.add(TAG_JPEG_QUALITY, "JPEG Quality")
        _tagNameMap.add(TAG_MACRO_MODE, "Macro")
        _tagNameMap.add(TAG_BW_MODE, "BW Mode")
        _tagNameMap.add(TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(TAG_FOCAL_PLANE_DIAGONAL, "Focal Plane Diagonal")
        _tagNameMap.add(TAG_LENS_DISTORTION_PARAMETERS, "Lens Distortion Parameters")
        _tagNameMap.add(TAG_CAMERA_TYPE, "Camera Type")
        _tagNameMap.add(TAG_PICT_INFO, "Pict Info")
        _tagNameMap.add(TAG_CAMERA_ID, "Camera Id")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_ORIGINAL_MANUFACTURER_MODEL, "Original Manufacturer Model")
        _tagNameMap.add(TAG_PREVIEW_IMAGE, "Preview Image")
        _tagNameMap.add(TAG_PRE_CAPTURE_FRAMES, "Pre Capture Frames")
        _tagNameMap.add(TAG_WHITE_BOARD, "White Board")
        _tagNameMap.add(TAG_ONE_TOUCH_WB, "One Touch WB")
        _tagNameMap.add(TAG_WHITE_BALANCE_BRACKET, "White Balance Bracket")
        _tagNameMap.add(TAG_WHITE_BALANCE_BIAS, "White Balance Bias")
        _tagNameMap.add(TAG_SCENE_MODE, "Scene Mode")
        _tagNameMap.add(TAG_SERIAL_NUMBER_1, "Serial Number")
        _tagNameMap.add(TAG_FIRMWARE, "Firmware")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print Image Matching (PIM) Info")
        _tagNameMap.add(TAG_DATA_DUMP_1, "Data Dump")
        _tagNameMap.add(TAG_DATA_DUMP_2, "Data Dump 2")
        _tagNameMap.add(TAG_SHUTTER_SPEED_VALUE, "Shutter Speed Value")
        _tagNameMap.add(TAG_ISO_VALUE, "ISO Value")
        _tagNameMap.add(TAG_APERTURE_VALUE, "Aperture Value")
        _tagNameMap.add(TAG_BRIGHTNESS_VALUE, "Brightness Value")
        _tagNameMap.add(TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(TAG_FLASH_DEVICE, "Flash Device")
        _tagNameMap.add(TAG_BRACKET, "Bracket")
        _tagNameMap.add(TAG_SENSOR_TEMPERATURE, "Sensor Temperature")
        _tagNameMap.add(TAG_LENS_TEMPERATURE, "Lens Temperature")
        _tagNameMap.add(TAG_LIGHT_CONDITION, "Light Condition")
        _tagNameMap.add(TAG_FOCUS_RANGE, "Focus Range")
        _tagNameMap.add(TAG_FOCUS_MODE, "Focus Mode")
        _tagNameMap.add(TAG_FOCUS_DISTANCE, "Focus Distance")
        _tagNameMap.add(TAG_ZOOM, "Zoom")
        _tagNameMap.add(TAG_MACRO_FOCUS, "Macro Focus")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_FLASH_CHARGE_LEVEL, "Flash Charge Level")
        _tagNameMap.add(TAG_COLOUR_MATRIX, "Colour Matrix")
        _tagNameMap.add(TAG_BLACK_LEVEL, "Black Level")
        _tagNameMap.add(TAG_COLOR_TEMPERATURE_BG, "Color Temperature BG")
        _tagNameMap.add(TAG_COLOR_TEMPERATURE_RG, "Color Temperature RG")
        _tagNameMap.add(TAG_WB_MODE, "White Balance Mode")
        _tagNameMap.add(TAG_RED_BALANCE, "Red Balance")
        _tagNameMap.add(TAG_BLUE_BALANCE, "Blue Balance")
        _tagNameMap.add(TAG_COLOR_MATRIX_NUMBER, "Color Matrix Number")
        _tagNameMap.add(TAG_SERIAL_NUMBER_2, "Serial Number")
        _tagNameMap.add(TAG_EXTERNAL_FLASH_AE1_0, "External Flash AE1 0")
        _tagNameMap.add(TAG_EXTERNAL_FLASH_AE2_0, "External Flash AE2 0")
        _tagNameMap.add(TAG_INTERNAL_FLASH_AE1_0, "Internal Flash AE1 0")
        _tagNameMap.add(TAG_INTERNAL_FLASH_AE2_0, "Internal Flash AE2 0")
        _tagNameMap.add(TAG_EXTERNAL_FLASH_AE1, "External Flash AE1")
        _tagNameMap.add(TAG_EXTERNAL_FLASH_AE2, "External Flash AE2")
        _tagNameMap.add(TAG_INTERNAL_FLASH_AE1, "Internal Flash AE1")
        _tagNameMap.add(TAG_INTERNAL_FLASH_AE2, "Internal Flash AE2")
        _tagNameMap.add(TAG_FLASH_BIAS, "Flash Bias")
        _tagNameMap.add(TAG_INTERNAL_FLASH_TABLE, "Internal Flash Table")
        _tagNameMap.add(TAG_EXTERNAL_FLASH_G_VALUE, "External Flash G Value")
        _tagNameMap.add(TAG_EXTERNAL_FLASH_BOUNCE, "External Flash Bounce")
        _tagNameMap.add(TAG_EXTERNAL_FLASH_ZOOM, "External Flash Zoom")
        _tagNameMap.add(TAG_EXTERNAL_FLASH_MODE, "External Flash Mode")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_SHARPNESS_FACTOR, "Sharpness Factor")
        _tagNameMap.add(TAG_COLOUR_CONTROL, "Colour Control")
        _tagNameMap.add(TAG_VALID_BITS, "Valid Bits")
        _tagNameMap.add(TAG_CORING_FILTER, "Coring Filter")
        _tagNameMap.add(TAG_OLYMPUS_IMAGE_WIDTH, "Olympus Image Width")
        _tagNameMap.add(TAG_OLYMPUS_IMAGE_HEIGHT, "Olympus Image Height")
        _tagNameMap.add(TAG_SCENE_DETECT, "Scene Detect")
        _tagNameMap.add(TAG_SCENE_AREA, "Scene Area")
        _tagNameMap.add(TAG_SCENE_DETECT_DATA, "Scene Detect Data")
        _tagNameMap.add(TAG_COMPRESSION_RATIO, "Compression Ratio")
        _tagNameMap.add(TAG_PREVIEW_IMAGE_VALID, "Preview Image Valid")
        _tagNameMap.add(TAG_PREVIEW_IMAGE_START, "Preview Image Start")
        _tagNameMap.add(TAG_PREVIEW_IMAGE_LENGTH, "Preview Image Length")
        _tagNameMap.add(TAG_AF_RESULT, "AF Result")
        _tagNameMap.add(TAG_CCD_SCAN_MODE, "CCD Scan Mode")
        _tagNameMap.add(TAG_NOISE_REDUCTION, "Noise Reduction")
        _tagNameMap.add(TAG_INFINITY_LENS_STEP, "Infinity Lens Step")
        _tagNameMap.add(TAG_NEAR_LENS_STEP, "Near Lens Step")
        _tagNameMap.add(TAG_LIGHT_VALUE_CENTER, "Light Value Center")
        _tagNameMap.add(TAG_LIGHT_VALUE_PERIPHERY, "Light Value Periphery")
        _tagNameMap.add(TAG_FIELD_COUNT, "Field Count")
        _tagNameMap.add(TAG_EQUIPMENT, "Equipment")
        _tagNameMap.add(OlympusCameraSettings.TAG_EXPOSURE_MODE, "Exposure Mode")
        _tagNameMap.add(OlympusCameraSettings.TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(OlympusCameraSettings.TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(OlympusCameraSettings.TAG_IMAGE_SIZE, "Image Size")
        _tagNameMap.add(OlympusCameraSettings.TAG_IMAGE_QUALITY, "Image Quality")
        _tagNameMap.add(OlympusCameraSettings.TAG_SHOOTING_MODE, "Shooting Mode")
        _tagNameMap.add(OlympusCameraSettings.TAG_METERING_MODE, "Metering Mode")
        _tagNameMap.add(OlympusCameraSettings.TAG_APEX_FILM_SPEED_VALUE, "Apex Film Speed Value")
        _tagNameMap.add(OlympusCameraSettings.TAG_APEX_SHUTTER_SPEED_TIME_VALUE, "Apex Shutter Speed Time Value")
        _tagNameMap.add(OlympusCameraSettings.TAG_APEX_APERTURE_VALUE, "Apex Aperture Value")
        _tagNameMap.add(OlympusCameraSettings.TAG_MACRO_MODE, "Macro Mode")
        _tagNameMap.add(OlympusCameraSettings.TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(OlympusCameraSettings.TAG_EXPOSURE_COMPENSATION, "Exposure Compensation")
        _tagNameMap.add(OlympusCameraSettings.TAG_BRACKET_STEP, "Bracket Step")
        _tagNameMap.add(OlympusCameraSettings.TAG_INTERVAL_LENGTH, "Interval Length")
        _tagNameMap.add(OlympusCameraSettings.TAG_INTERVAL_NUMBER, "Interval Number")
        _tagNameMap.add(OlympusCameraSettings.TAG_FOCAL_LENGTH, "Focal Length")
        _tagNameMap.add(OlympusCameraSettings.TAG_FOCUS_DISTANCE, "Focus Distance")
        _tagNameMap.add(OlympusCameraSettings.TAG_FLASH_FIRED, "Flash Fired")
        _tagNameMap.add(OlympusCameraSettings.TAG_DATE, "Date")
        _tagNameMap.add(OlympusCameraSettings.TAG_TIME, "Time")
        _tagNameMap.add(OlympusCameraSettings.TAG_MAX_APERTURE_AT_FOCAL_LENGTH, "Max Aperture at Focal Length")
        _tagNameMap.add(OlympusCameraSettings.TAG_FILE_NUMBER_MEMORY, "File Number Memory")
        _tagNameMap.add(OlympusCameraSettings.TAG_LAST_FILE_NUMBER, "Last File Number")
        _tagNameMap.add(OlympusCameraSettings.TAG_WHITE_BALANCE_RED, "White Balance Red")
        _tagNameMap.add(OlympusCameraSettings.TAG_WHITE_BALANCE_GREEN, "White Balance Green")
        _tagNameMap.add(OlympusCameraSettings.TAG_WHITE_BALANCE_BLUE, "White Balance Blue")
        _tagNameMap.add(OlympusCameraSettings.TAG_SATURATION, "Saturation")
        _tagNameMap.add(OlympusCameraSettings.TAG_CONTRAST, "Contrast")
        _tagNameMap.add(OlympusCameraSettings.TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(OlympusCameraSettings.TAG_SUBJECT_PROGRAM, "Subject Program")
        _tagNameMap.add(OlympusCameraSettings.TAG_FLASH_COMPENSATION, "Flash Compensation")
        _tagNameMap.add(OlympusCameraSettings.TAG_ISO_SETTING, "ISO Setting")
        _tagNameMap.add(OlympusCameraSettings.TAG_CAMERA_MODEL, "Camera Model")
        _tagNameMap.add(OlympusCameraSettings.TAG_INTERVAL_MODE, "Interval Mode")
        _tagNameMap.add(OlympusCameraSettings.TAG_FOLDER_NAME, "Folder Name")
        _tagNameMap.add(OlympusCameraSettings.TAG_COLOR_MODE, "Color Mode")
        _tagNameMap.add(OlympusCameraSettings.TAG_COLOR_FILTER, "Color Filter")
        _tagNameMap.add(OlympusCameraSettings.TAG_BLACK_AND_WHITE_FILTER, "Black and White Filter")
        _tagNameMap.add(OlympusCameraSettings.TAG_INTERNAL_FLASH, "Internal Flash")
        _tagNameMap.add(OlympusCameraSettings.TAG_APEX_BRIGHTNESS_VALUE, "Apex Brightness Value")
        _tagNameMap.add(OlympusCameraSettings.TAG_SPOT_FOCUS_POINT_X_COORDINATE, "Spot Focus Point X Coordinate")
        _tagNameMap.add(OlympusCameraSettings.TAG_SPOT_FOCUS_POINT_Y_COORDINATE, "Spot Focus Point Y Coordinate")
        _tagNameMap.add(OlympusCameraSettings.TAG_WIDE_FOCUS_ZONE, "Wide Focus Zone")
        _tagNameMap.add(OlympusCameraSettings.TAG_FOCUS_MODE, "Focus Mode")
        _tagNameMap.add(OlympusCameraSettings.TAG_FOCUS_AREA, "Focus Area")
        _tagNameMap.add(OlympusCameraSettings.TAG_DEC_SWITCH_POSITION, "DEC Switch Position")
    }
    static func initOlympusCameraTypes(){
        OlympusCameraTypes.add("D4028", "X-2,C-50Z")
        OlympusCameraTypes.add("D4029", "E-20,E-20N,E-20P")
        OlympusCameraTypes.add("D4034", "C720UZ")
        OlympusCameraTypes.add("D4040", "E-1")
        OlympusCameraTypes.add("D4041", "E-300")
        OlympusCameraTypes.add("D4083", "C2Z,D520Z,C220Z")
        OlympusCameraTypes.add("D4106", "u20D,S400D,u400D")
        OlympusCameraTypes.add("D4120", "X-1")
        OlympusCameraTypes.add("D4122", "u10D,S300D,u300D")
        OlympusCameraTypes.add("D4125", "AZ-1")
        OlympusCameraTypes.add("D4141", "C150,D390Z,C370Z")
        OlympusCameraTypes.add("D4193", "C-5000Z")
        OlympusCameraTypes.add("D4194", "X-3,C-60Z")
        OlympusCameraTypes.add("D4199", "u30D,S410D,u410D")
        OlympusCameraTypes.add("D4205", "X450,D535Z,C370Z")
        OlympusCameraTypes.add("D4210", "C160,D395")
        OlympusCameraTypes.add("D4211", "C725UZ")
        OlympusCameraTypes.add("D4213", "FerrariMODEL2003")
        OlympusCameraTypes.add("D4216", "u15D")
        OlympusCameraTypes.add("D4217", "u25D")
        OlympusCameraTypes.add("D4220", "u-miniD,Stylus V")
        OlympusCameraTypes.add("D4221", "u40D,S500,uD500")
        OlympusCameraTypes.add("D4231", "FerrariMODEL2004")
        OlympusCameraTypes.add("D4240", "X500,D590Z,C470Z")
        OlympusCameraTypes.add("D4244", "uD800,S800")
        OlympusCameraTypes.add("D4256", "u720SW,S720SW")
        OlympusCameraTypes.add("D4261", "X600,D630,FE5500")
        OlympusCameraTypes.add("D4262", "uD600,S600")
        OlympusCameraTypes.add("D4301", "u810/S810")
        OlympusCameraTypes.add("D4302", "u710,S710")
        OlympusCameraTypes.add("D4303", "u700,S700")
        OlympusCameraTypes.add("D4304", "FE100,X710")
        OlympusCameraTypes.add("D4305", "FE110,X705")
        OlympusCameraTypes.add("D4310", "FE-130,X-720")
        OlympusCameraTypes.add("D4311", "FE-140,X-725")
        OlympusCameraTypes.add("D4312", "FE150,X730")
        OlympusCameraTypes.add("D4313", "FE160,X735")
        OlympusCameraTypes.add("D4314", "u740,S740")
        OlympusCameraTypes.add("D4315", "u750,S750")
        OlympusCameraTypes.add("D4316", "u730/S730")
        OlympusCameraTypes.add("D4317", "FE115,X715")
        OlympusCameraTypes.add("D4321", "SP550UZ")
        OlympusCameraTypes.add("D4322", "SP510UZ")
        OlympusCameraTypes.add("D4324", "FE170,X760")
        OlympusCameraTypes.add("D4326", "FE200")
        OlympusCameraTypes.add("D4327", "FE190/X750")
        OlympusCameraTypes.add("D4328", "u760,S760")
        OlympusCameraTypes.add("D4330", "FE180/X745")
        OlympusCameraTypes.add("D4331", "u1000/S1000")
        OlympusCameraTypes.add("D4332", "u770SW,S770SW")
        OlympusCameraTypes.add("D4333", "FE240/X795")
        OlympusCameraTypes.add("D4334", "FE210,X775")
        OlympusCameraTypes.add("D4336", "FE230/X790")
        OlympusCameraTypes.add("D4337", "FE220,X785")
        OlympusCameraTypes.add("D4338", "u725SW,S725SW")
        OlympusCameraTypes.add("D4339", "FE250/X800")
        OlympusCameraTypes.add("D4341", "u780,S780")
        OlympusCameraTypes.add("D4343", "u790SW,S790SW")
        OlympusCameraTypes.add("D4344", "u1020,S1020")
        OlympusCameraTypes.add("D4346", "FE15,X10")
        OlympusCameraTypes.add("D4348", "FE280,X820,C520")
        OlympusCameraTypes.add("D4349", "FE300,X830")
        OlympusCameraTypes.add("D4350", "u820,S820")
        OlympusCameraTypes.add("D4351", "u1200,S1200")
        OlympusCameraTypes.add("D4352", "FE270,X815,C510")
        OlympusCameraTypes.add("D4353", "u795SW,S795SW")
        OlympusCameraTypes.add("D4354", "u1030SW,S1030SW")
        OlympusCameraTypes.add("D4355", "SP560UZ")
        OlympusCameraTypes.add("D4356", "u1010,S1010")
        OlympusCameraTypes.add("D4357", "u830,S830")
        OlympusCameraTypes.add("D4359", "u840,S840")
        OlympusCameraTypes.add("D4360", "FE350WIDE,X865")
        OlympusCameraTypes.add("D4361", "u850SW,S850SW")
        OlympusCameraTypes.add("D4362", "FE340,X855,C560")
        OlympusCameraTypes.add("D4363", "FE320,X835,C540")
        OlympusCameraTypes.add("D4364", "SP570UZ")
        OlympusCameraTypes.add("D4366", "FE330,X845,C550")
        OlympusCameraTypes.add("D4368", "FE310,X840,C530")
        OlympusCameraTypes.add("D4370", "u1050SW,S1050SW")
        OlympusCameraTypes.add("D4371", "u1060,S1060")
        OlympusCameraTypes.add("D4372", "FE370,X880,C575")
        OlympusCameraTypes.add("D4374", "SP565UZ")
        OlympusCameraTypes.add("D4377", "u1040,S1040")
        OlympusCameraTypes.add("D4378", "FE360,X875,C570")
        OlympusCameraTypes.add("D4379", "FE20,X15,C25")
        OlympusCameraTypes.add("D4380", "uT6000,ST6000")
        OlympusCameraTypes.add("D4381", "uT8000,ST8000")
        OlympusCameraTypes.add("D4382", "u9000,S9000")
        OlympusCameraTypes.add("D4384", "SP590UZ")
        OlympusCameraTypes.add("D4385", "FE3010,X895")
        OlympusCameraTypes.add("D4386", "FE3000,X890")
        OlympusCameraTypes.add("D4387", "FE35,X30")
        OlympusCameraTypes.add("D4388", "u550WP,S550WP")
        OlympusCameraTypes.add("D4390", "FE5000,X905")
        OlympusCameraTypes.add("D4391", "u5000")
        OlympusCameraTypes.add("D4392", "u7000,S7000")
        OlympusCameraTypes.add("D4396", "FE5010,X915")
        OlympusCameraTypes.add("D4397", "FE25,X20")
        OlympusCameraTypes.add("D4398", "FE45,X40")
        OlympusCameraTypes.add("D4401", "XZ-1")
        OlympusCameraTypes.add("D4402", "uT6010,ST6010")
        OlympusCameraTypes.add("D4406", "u7010,S7010 / u7020,S7020")
        OlympusCameraTypes.add("D4407", "FE4010,X930")
        OlympusCameraTypes.add("D4408", "X560WP")
        OlympusCameraTypes.add("D4409", "FE26,X21")
        OlympusCameraTypes.add("D4410", "FE4000,X920,X925")
        OlympusCameraTypes.add("D4411", "FE46,X41,X42")
        OlympusCameraTypes.add("D4412", "FE5020,X935")
        OlympusCameraTypes.add("D4413", "uTough-3000")
        OlympusCameraTypes.add("D4414", "StylusTough-6020")
        OlympusCameraTypes.add("D4415", "StylusTough-8010")
        OlympusCameraTypes.add("D4417", "u5010,S5010")
        OlympusCameraTypes.add("D4418", "u7040,S7040")
        OlympusCameraTypes.add("D4419", "u9010,S9010")
        OlympusCameraTypes.add("D4423", "FE4040")
        OlympusCameraTypes.add("D4424", "FE47,X43")
        OlympusCameraTypes.add("D4426", "FE4030,X950")
        OlympusCameraTypes.add("D4428", "FE5030,X965,X960")
        OlympusCameraTypes.add("D4430", "u7030,S7030")
        OlympusCameraTypes.add("D4432", "SP600UZ")
        OlympusCameraTypes.add("D4434", "SP800UZ")
        OlympusCameraTypes.add("D4439", "FE4020,X940")
        OlympusCameraTypes.add("D4442", "FE5035")
        OlympusCameraTypes.add("D4448", "FE4050,X970")
        OlympusCameraTypes.add("D4450", "FE5050,X985")
        OlympusCameraTypes.add("D4454", "u-7050")
        OlympusCameraTypes.add("D4464", "T10,X27")
        OlympusCameraTypes.add("D4470", "FE5040,X980")
        OlympusCameraTypes.add("D4472", "TG-310")
        OlympusCameraTypes.add("D4474", "TG-610")
        OlympusCameraTypes.add("D4476", "TG-810")
        OlympusCameraTypes.add("D4478", "VG145,VG140,D715")
        OlympusCameraTypes.add("D4479", "VG130,D710")
        OlympusCameraTypes.add("D4480", "VG120,D705")
        OlympusCameraTypes.add("D4482", "VR310,D720")
        OlympusCameraTypes.add("D4484", "VR320,D725")
        OlympusCameraTypes.add("D4486", "VR330,D730")
        OlympusCameraTypes.add("D4488", "VG110,D700")
        OlympusCameraTypes.add("D4490", "SP-610UZ")
        OlympusCameraTypes.add("D4492", "SZ-10")
        OlympusCameraTypes.add("D4494", "SZ-20")
        OlympusCameraTypes.add("D4496", "SZ-30MR")
        OlympusCameraTypes.add("D4498", "SP-810UZ")
        OlympusCameraTypes.add("D4500", "SZ-11")
        OlympusCameraTypes.add("D4504", "TG-615")
        OlympusCameraTypes.add("D4508", "TG-620")
        OlympusCameraTypes.add("D4510", "TG-820")
        OlympusCameraTypes.add("D4512", "TG-1")
        OlympusCameraTypes.add("D4516", "SH-21")
        OlympusCameraTypes.add("D4519", "SZ-14")
        OlympusCameraTypes.add("D4520", "SZ-31MR")
        OlympusCameraTypes.add("D4521", "SH-25MR")
        OlympusCameraTypes.add("D4523", "SP-720UZ")
        OlympusCameraTypes.add("D4529", "VG170")
        OlympusCameraTypes.add("D4531", "XZ-2")
        OlympusCameraTypes.add("D4535", "SP-620UZ")
        OlympusCameraTypes.add("D4536", "TG-320")
        OlympusCameraTypes.add("D4537", "VR340,D750")
        OlympusCameraTypes.add("D4538", "VG160,X990,D745")
        OlympusCameraTypes.add("D4541", "SZ-12")
        OlympusCameraTypes.add("D4545", "VH410")
        OlympusCameraTypes.add("D4546", "XZ-10")
        OlympusCameraTypes.add("D4547", "TG-2")
        OlympusCameraTypes.add("D4548", "TG-830")
        OlympusCameraTypes.add("D4549", "TG-630")
        OlympusCameraTypes.add("D4550", "SH-50")
        OlympusCameraTypes.add("D4553", "SZ-16,DZ-105")
        OlympusCameraTypes.add("D4562", "SP-820UZ")
        OlympusCameraTypes.add("D4566", "SZ-15")
        OlympusCameraTypes.add("D4572", "STYLUS1")
        OlympusCameraTypes.add("D4574", "TG-3")
        OlympusCameraTypes.add("D4575", "TG-850")
        OlympusCameraTypes.add("D4579", "SP-100EE")
        OlympusCameraTypes.add("D4580", "SH-60")
        OlympusCameraTypes.add("D4581", "SH-1")
        OlympusCameraTypes.add("D4582", "TG-835")
        OlympusCameraTypes.add("D4585", "SH-2 / SH-3")
        OlympusCameraTypes.add("D4586", "TG-4")
        OlympusCameraTypes.add("D4587", "TG-860")
        OlympusCameraTypes.add("D4591", "TG-870")
        OlympusCameraTypes.add("D4593", "TG-5")
        OlympusCameraTypes.add("D4809", "C2500L")
        OlympusCameraTypes.add("D4842", "E-10")
        OlympusCameraTypes.add("D4856", "C-1")
        OlympusCameraTypes.add("D4857", "C-1Z,D-150Z")
        OlympusCameraTypes.add("DCHC", "D500L")
        OlympusCameraTypes.add("DCHT", "D600L / D620L")
        OlympusCameraTypes.add("K0055", "AIR-A01")
        OlympusCameraTypes.add("S0003", "E-330")
        OlympusCameraTypes.add("S0004", "E-500")
        OlympusCameraTypes.add("S0009", "E-400")
        OlympusCameraTypes.add("S0010", "E-510")
        OlympusCameraTypes.add("S0011", "E-3")
        OlympusCameraTypes.add("S0013", "E-410")
        OlympusCameraTypes.add("S0016", "E-420")
        OlympusCameraTypes.add("S0017", "E-30")
        OlympusCameraTypes.add("S0018", "E-520")
        OlympusCameraTypes.add("S0019", "E-P1")
        OlympusCameraTypes.add("S0023", "E-620")
        OlympusCameraTypes.add("S0026", "E-P2")
        OlympusCameraTypes.add("S0027", "E-PL1")
        OlympusCameraTypes.add("S0029", "E-450")
        OlympusCameraTypes.add("S0030", "E-600")
        OlympusCameraTypes.add("S0032", "E-P3")
        OlympusCameraTypes.add("S0033", "E-5")
        OlympusCameraTypes.add("S0034", "E-PL2")
        OlympusCameraTypes.add("S0036", "E-M5")
        OlympusCameraTypes.add("S0038", "E-PL3")
        OlympusCameraTypes.add("S0039", "E-PM1")
        OlympusCameraTypes.add("S0040", "E-PL1s")
        OlympusCameraTypes.add("S0042", "E-PL5")
        OlympusCameraTypes.add("S0043", "E-PM2")
        OlympusCameraTypes.add("S0044", "E-P5")
        OlympusCameraTypes.add("S0045", "E-PL6")
        OlympusCameraTypes.add("S0046", "E-PL7")
        OlympusCameraTypes.add("S0047", "E-M1")
        OlympusCameraTypes.add("S0051", "E-M10")
        OlympusCameraTypes.add("S0052", "E-M5MarkII")
        OlympusCameraTypes.add("S0059", "E-M10MarkII")
        OlympusCameraTypes.add("S0061", "PEN-F")
        OlympusCameraTypes.add("S0065", "E-PL8")
        OlympusCameraTypes.add("S0067", "E-M1MarkII")
        OlympusCameraTypes.add("SR45", "D220")
        OlympusCameraTypes.add("SR55", "D320L")
        OlympusCameraTypes.add("SR83", "D340L")
        OlympusCameraTypes.add("SR85", "C830L,D340R")
        OlympusCameraTypes.add("SR852", "C860L,D360L")
        OlympusCameraTypes.add("SR872", "C900Z,D400Z")
        OlympusCameraTypes.add("SR874", "C960Z,D460Z")
        OlympusCameraTypes.add("SR951", "C2000Z")
        OlympusCameraTypes.add("SR952", "C21")
        OlympusCameraTypes.add("SR953", "C21T.commu")
        OlympusCameraTypes.add("SR954", "C2020Z")
        OlympusCameraTypes.add("SR955", "C990Z,D490Z")
        OlympusCameraTypes.add("SR956", "C211Z")
        OlympusCameraTypes.add("SR959", "C990ZS,D490Z")
        OlympusCameraTypes.add("SR95A", "C2100UZ")
        OlympusCameraTypes.add("SR971", "C100,D370")
        OlympusCameraTypes.add("SR973", "C2,D230")
        OlympusCameraTypes.add("SX151", "E100RS")
        OlympusCameraTypes.add("SX351", "C3000Z / C3030Z")
        OlympusCameraTypes.add("SX354", "C3040Z")
        OlympusCameraTypes.add("SX355", "C2040Z")
        OlympusCameraTypes.add("SX357", "C700UZ")
        OlympusCameraTypes.add("SX358", "C200Z,D40Z")
        OlympusCameraTypes.add("SX374", "C3100Z,C3020Z")
        OlympusCameraTypes.add("SX552", "C4040Z")
        OlympusCameraTypes.add("SX553", "C40Z,D40Z")
        OlympusCameraTypes.add("SX556", "C730UZ")
        OlympusCameraTypes.add("SX558", "C5050Z")
        OlympusCameraTypes.add("SX571", "C100,D380")
        OlympusCameraTypes.add("SX574", "C300Z,D550Z")
        OlympusCameraTypes.add("SX575", "C4100Z,C4000Z")
        OlympusCameraTypes.add("SX751", "X200,D560Z,C350Z")
        OlympusCameraTypes.add("SX752", "X300,D565Z,C450Z")
        OlympusCameraTypes.add("SX753", "C700UZ")
        OlympusCameraTypes.add("SX754", "C740UZ")
        OlympusCameraTypes.add("SX755", "C750UZ")
        OlympusCameraTypes.add("SX756", "C5060WZ")
        OlympusCameraTypes.add("SX757", "C8080WZ")
        OlympusCameraTypes.add("SX758", "X300,D575Z,C360Z")
        OlympusCameraTypes.add("SX759", "X500,D580Z,C460Z")
        OlympusCameraTypes.add("SX75A", "AZ-2ZOOM")
        OlympusCameraTypes.add("SX75B", "D595Z,C500Z")
        OlympusCameraTypes.add("SX75C", "X550,D545Z,C480Z")
        OlympusCameraTypes.add("SX75D", "IR-300")
        OlympusCameraTypes.add("SX75F", "C55Z,C5500Z")
        OlympusCameraTypes.add("SX75G", "C170,D425")
        OlympusCameraTypes.add("SX75J", "C180,D435")
        OlympusCameraTypes.add("SX771", "C760UZ")
        OlympusCameraTypes.add("SX772", "C770UZ")
        OlympusCameraTypes.add("SX773", "C745UZ")
        OlympusCameraTypes.add("SX774", "X250,D560Z,C350Z")
        OlympusCameraTypes.add("SX775", "X100,D540Z,C310Z")
        OlympusCameraTypes.add("SX776", "C460ZdelSol")
        OlympusCameraTypes.add("SX777", "C765UZ")
        OlympusCameraTypes.add("SX77A", "D555Z,C315Z")
        OlympusCameraTypes.add("SX851", "C7070WZ")
        OlympusCameraTypes.add("SX852", "C70Z,C7000Z")
        OlympusCameraTypes.add("SX853", "SP500UZ")
        OlympusCameraTypes.add("SX854", "SP310")
        OlympusCameraTypes.add("SX855", "SP350")
        OlympusCameraTypes.add("SX873", "SP320")
        OlympusCameraTypes.add("SX875", "FE180/X745")
        OlympusCameraTypes.add("SX876", "FE190/X750")
    }

    public override func getName(): String {
        return "Olympus Makernote"
    }

    public override func setByteArray(tagType: Int32, bytes: Array<UInt8>): Unit {
        if (tagType == TAG_CAMERA_SETTINGS_1 || tagType == TAG_CAMERA_SETTINGS_2) {
            processOlympusCameraSettings(bytes)
        } else {
            super.setByteArray(tagType, bytes)
        }
    }

    private func processOlympusCameraSettings(bytes: Array<UInt8>): Unit {
        let reader = SequentialByteArrayReader(bytes)
        reader.setMotorolaByteOrder(true)
        let count = Int64(bytes.size) / 4
        try {
            for (i in 0..count) {
                let value = reader.getInt32()
                setInt(OlympusCameraSettings.OFFSET + Int32(i), value)
            }
        } catch (e: IOException) { }
    }

    public func isIntervalMode(): Bool {
        let value = getLongObject(OlympusCameraSettings.TAG_SHOOTING_MODE)
        return value.isSome() && value == 5
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}

