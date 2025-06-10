/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicMakernoteDirectory <: Directory {

    private static let _class_Name = "PanasonicMakernoteDirectory"

    public static let TAG_QUALITY_MODE: Int32 = 0x0001

    public static let TAG_FIRMWARE_VERSION: Int32 = 0x0002

    public static let TAG_WHITE_BALANCE: Int32 = 0x0003

    public static let TAG_FOCUS_MODE: Int32 = 0x0007

    public static let TAG_AF_AREA_MODE: Int32 = 0x000f

    public static let TAG_IMAGE_STABILIZATION: Int32 = 0x001a

    public static let TAG_MACRO_MODE: Int32 = 0x001C

    public static let TAG_RECORD_MODE: Int32 = 0x001F

    public static let TAG_AUDIO: Int32 = 0x0020

    public static let TAG_UNKNOWN_DATA_DUMP: Int32 = 0x0021

    public static let TAG_EASY_MODE: Int32 = 0x0022

    public static let TAG_WHITE_BALANCE_BIAS: Int32 = 0x0023

    public static let TAG_FLASH_BIAS: Int32 = 0x0024

    public static let TAG_INTERNAL_SERIAL_NUMBER: Int32 = 0x0025

    public static let TAG_EXIF_VERSION: Int32 = 0x0026

    public static let TAG_COLOR_EFFECT: Int32 = 0x0028

    public static let TAG_UPTIME: Int32 = 0x0029

    public static let TAG_BURST_MODE: Int32 = 0x002a

    public static let TAG_SEQUENCE_NUMBER: Int32 = 0x002b

    public static let TAG_CONTRAST_MODE: Int32 = 0x002c

    public static let TAG_NOISE_REDUCTION: Int32 = 0x002d

    public static let TAG_SELF_TIMER: Int32 = 0x002e

    public static let TAG_ROTATION: Int32 = 0x0030

    public static let TAG_AF_ASSIST_LAMP: Int32 = 0x0031

    public static let TAG_COLOR_MODE: Int32 = 0x0032

    public static let TAG_BABY_AGE: Int32 = 0x0033

    public static let TAG_OPTICAL_ZOOM_MODE: Int32 = 0x0034

    public static let TAG_CONVERSION_LENS: Int32 = 0x0035

    public static let TAG_TRAVEL_DAY: Int32 = 0x0036

    public static let TAG_CONTRAST: Int32 = 0x0039

    public static let TAG_WORLD_TIME_LOCATION: Int32 = 0x003a

    public static let TAG_TEXT_STAMP: Int32 = 0x003b

    public static let TAG_PROGRAM_ISO: Int32 = 0x003c

    public static let TAG_ADVANCED_SCENE_MODE: Int32 = 0x003d

    public static let TAG_TEXT_STAMP_1: Int32 = 0x003e

    public static let TAG_FACES_DETECTED: Int32 = 0x003f

    public static let TAG_SATURATION: Int32 = 0x0040

    public static let TAG_SHARPNESS: Int32 = 0x0041

    public static let TAG_FILM_MODE: Int32 = 0x0042

    public static let TAG_COLOR_TEMP_KELVIN: Int32 = 0x0044

    public static let TAG_BRACKET_SETTINGS: Int32 = 0x0045

    public static let TAG_WB_ADJUST_AB: Int32 = 0x0046

    public static let TAG_WB_ADJUST_GM: Int32 = 0x0047

    public static let TAG_FLASH_CURTAIN: Int32 = 0x0048

    public static let TAG_LONG_EXPOSURE_NOISE_REDUCTION: Int32 = 0x0049

    public static let TAG_PANASONIC_IMAGE_WIDTH: Int32 = 0x004b

    public static let TAG_PANASONIC_IMAGE_HEIGHT: Int32 = 0x004c

    public static let TAG_AF_POINT_POSITION: Int32 = 0x004d

    public static let TAG_FACE_DETECTION_INFO: Int32 = 0x004e

    public static let TAG_LENS_TYPE: Int32 = 0x0051

    public static let TAG_LENS_SERIAL_NUMBER: Int32 = 0x0052

    public static let TAG_ACCESSORY_TYPE: Int32 = 0x0053

    public static let TAG_ACCESSORY_SERIAL_NUMBER: Int32 = 0x0054

    public static let TAG_TRANSFORM: Int32 = 0x0059

    public static let TAG_INTELLIGENT_EXPOSURE: Int32 = 0x005d

    public static let TAG_LENS_FIRMWARE_VERSION: Int32 = 0x0060

    public static let TAG_BURST_SPEED: Int32 = 0x0077

    public static let TAG_INTELLIGENT_D_RANGE: Int32 = 0x0079

    public static let TAG_CLEAR_RETOUCH: Int32 = 0x007c

    public static let TAG_CITY2: Int32 = 0x0080

    public static let TAG_PHOTO_STYLE: Int32 = 0x0089

    public static let TAG_SHADING_COMPENSATION: Int32 = 0x008a

    public static let TAG_ACCELEROMETER_Z: Int32 = 0x008c

    public static let TAG_ACCELEROMETER_X: Int32 = 0x008d

    public static let TAG_ACCELEROMETER_Y: Int32 = 0x008e

    public static let TAG_CAMERA_ORIENTATION: Int32 = 0x008f

    public static let TAG_ROLL_ANGLE: Int32 = 0x0090

    public static let TAG_PITCH_ANGLE: Int32 = 0x0091

    public static let TAG_SWEEP_PANORAMA_DIRECTION: Int32 = 0x0093

    public static let TAG_SWEEP_PANORAMA_FIELD_OF_VIEW: Int32 = 0x0094

    public static let TAG_TIMER_RECORDING: Int32 = 0x0096

    public static let TAG_INTERNAL_ND_FILTER: Int32 = 0x009d

    public static let TAG_HDR: Int32 = 0x009e

    public static let TAG_SHUTTER_TYPE: Int32 = 0x009f

    public static let TAG_CLEAR_RETOUCH_VALUE: Int32 = 0x00a3

    public static let TAG_TOUCH_AE: Int32 = 0x00ab

    public static let TAG_PRINT_IMAGE_MATCHING_INFO: Int32 = 0x0E00

    public static let TAG_FACE_RECOGNITION_INFO: Int32 = 0x0061

    public static let TAG_FLASH_WARNING: Int32 = 0x0062

    public static let TAG_RECOGNIZED_FACE_FLAGS: Int32 = 0x0063

    public static let TAG_TITLE: Int32 = 0x0065

    public static let TAG_BABY_NAME: Int32 = 0x0066

    public static let TAG_LOCATION: Int32 = 0x0067

    public static let TAG_COUNTRY: Int32 = 0x0069

    public static let TAG_STATE: Int32 = 0x006b

    public static let TAG_CITY: Int32 = 0x006d

    public static let TAG_LANDMARK: Int32 = 0x006f

    public static let TAG_INTELLIGENT_RESOLUTION: Int32 = 0x0070

    public static let TAG_MAKERNOTE_VERSION: Int32 = 0x8000

    public static let TAG_SCENE_MODE: Int32 = 0x8001

    public static let TAG_WB_RED_LEVEL: Int32 = 0x8004

    public static let TAG_WB_GREEN_LEVEL: Int32 = 0x8005

    public static let TAG_WB_BLUE_LEVEL: Int32 = 0x8006

    public static let TAG_FLASH_FIRED: Int32 = 0x8007

    public static let TAG_TEXT_STAMP_2: Int32 = 0x8008

    public static let TAG_TEXT_STAMP_3: Int32 = 0x8009

    public static let TAG_BABY_AGE_1: Int32 = 0x8010

    public static let TAG_TRANSFORM_1: Int32 = 0x8012

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_QUALITY_MODE, "Quality Mode")
        _tagNameMap.add(TAG_FIRMWARE_VERSION, "Version")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(TAG_FOCUS_MODE, "Focus Mode")
        _tagNameMap.add(TAG_AF_AREA_MODE, "AF Area Mode")
        _tagNameMap.add(TAG_IMAGE_STABILIZATION, "Image Stabilization")
        _tagNameMap.add(TAG_MACRO_MODE, "Macro Mode")
        _tagNameMap.add(TAG_RECORD_MODE, "Record Mode")
        _tagNameMap.add(TAG_AUDIO, "Audio")
        _tagNameMap.add(TAG_INTERNAL_SERIAL_NUMBER, "Internal Serial Number")
        _tagNameMap.add(TAG_UNKNOWN_DATA_DUMP, "Unknown Data Dump")
        _tagNameMap.add(TAG_EASY_MODE, "Easy Mode")
        _tagNameMap.add(TAG_WHITE_BALANCE_BIAS, "White Balance Bias")
        _tagNameMap.add(TAG_FLASH_BIAS, "Flash Bias")
        _tagNameMap.add(TAG_EXIF_VERSION, "Exif Version")
        _tagNameMap.add(TAG_COLOR_EFFECT, "Color Effect")
        _tagNameMap.add(TAG_UPTIME, "Camera Uptime")
        _tagNameMap.add(TAG_BURST_MODE, "Burst Mode")
        _tagNameMap.add(TAG_SEQUENCE_NUMBER, "Sequence Number")
        _tagNameMap.add(TAG_CONTRAST_MODE, "Contrast Mode")
        _tagNameMap.add(TAG_NOISE_REDUCTION, "Noise Reduction")
        _tagNameMap.add(TAG_SELF_TIMER, "Self Timer")
        _tagNameMap.add(TAG_ROTATION, "Rotation")
        _tagNameMap.add(TAG_AF_ASSIST_LAMP, "AF Assist Lamp")
        _tagNameMap.add(TAG_COLOR_MODE, "Color Mode")
        _tagNameMap.add(TAG_BABY_AGE, "Baby Age")
        _tagNameMap.add(TAG_OPTICAL_ZOOM_MODE, "Optical Zoom Mode")
        _tagNameMap.add(TAG_CONVERSION_LENS, "Conversion Lens")
        _tagNameMap.add(TAG_TRAVEL_DAY, "Travel Day")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_WORLD_TIME_LOCATION, "World Time Location")
        _tagNameMap.add(TAG_TEXT_STAMP, "Text Stamp")
        _tagNameMap.add(TAG_PROGRAM_ISO, "Program ISO")
        _tagNameMap.add(TAG_ADVANCED_SCENE_MODE, "Advanced Scene Mode")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print Image Matching (PIM) Info")
        _tagNameMap.add(TAG_FACES_DETECTED, "Number of Detected Faces")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_FILM_MODE, "Film Mode")
        _tagNameMap.add(TAG_COLOR_TEMP_KELVIN, "Color Temp Kelvin")
        _tagNameMap.add(TAG_BRACKET_SETTINGS, "Bracket Settings")
        _tagNameMap.add(TAG_WB_ADJUST_AB, "White Balance Adjust (AB)")
        _tagNameMap.add(TAG_WB_ADJUST_GM, "White Balance Adjust (GM)")
        _tagNameMap.add(TAG_FLASH_CURTAIN, "Flash Curtain")
        _tagNameMap.add(TAG_LONG_EXPOSURE_NOISE_REDUCTION, "Long Exposure Noise Reduction")
        _tagNameMap.add(TAG_PANASONIC_IMAGE_WIDTH, "Panasonic Image Width")
        _tagNameMap.add(TAG_PANASONIC_IMAGE_HEIGHT, "Panasonic Image Height")
        _tagNameMap.add(TAG_AF_POINT_POSITION, "Af Point Position")
        _tagNameMap.add(TAG_FACE_DETECTION_INFO, "Face Detection Info")
        _tagNameMap.add(TAG_LENS_TYPE, "Lens Type")
        _tagNameMap.add(TAG_LENS_SERIAL_NUMBER, "Lens Serial Number")
        _tagNameMap.add(TAG_ACCESSORY_TYPE, "Accessory Type")
        _tagNameMap.add(TAG_ACCESSORY_SERIAL_NUMBER, "Accessory Serial Number")
        _tagNameMap.add(TAG_TRANSFORM, "Transform")
        _tagNameMap.add(TAG_INTELLIGENT_EXPOSURE, "Intelligent Exposure")
        _tagNameMap.add(TAG_LENS_FIRMWARE_VERSION, "Lens Firmware Version")
        _tagNameMap.add(TAG_FACE_RECOGNITION_INFO, "Face Recognition Info")
        _tagNameMap.add(TAG_FLASH_WARNING, "Flash Warning")
        _tagNameMap.add(TAG_RECOGNIZED_FACE_FLAGS, "Recognized Face Flags")
        _tagNameMap.add(TAG_TITLE, "Title")
        _tagNameMap.add(TAG_BABY_NAME, "Baby Name")
        _tagNameMap.add(TAG_LOCATION, "Location")
        _tagNameMap.add(TAG_COUNTRY, "Country")
        _tagNameMap.add(TAG_STATE, "State")
        _tagNameMap.add(TAG_CITY, "City")
        _tagNameMap.add(TAG_LANDMARK, "Landmark")
        _tagNameMap.add(TAG_INTELLIGENT_RESOLUTION, "Intelligent Resolution")
        _tagNameMap.add(TAG_BURST_SPEED, "Burst Speed")
        _tagNameMap.add(TAG_INTELLIGENT_D_RANGE, "Intelligent D-Range")
        _tagNameMap.add(TAG_CLEAR_RETOUCH, "Clear Retouch")
        _tagNameMap.add(TAG_CITY2, "City 2")
        _tagNameMap.add(TAG_PHOTO_STYLE, "Photo Style")
        _tagNameMap.add(TAG_SHADING_COMPENSATION, "Shading Compensation")
        _tagNameMap.add(TAG_ACCELEROMETER_Z, "Accelerometer Z")
        _tagNameMap.add(TAG_ACCELEROMETER_X, "Accelerometer X")
        _tagNameMap.add(TAG_ACCELEROMETER_Y, "Accelerometer Y")
        _tagNameMap.add(TAG_CAMERA_ORIENTATION, "Camera Orientation")
        _tagNameMap.add(TAG_ROLL_ANGLE, "Roll Angle")
        _tagNameMap.add(TAG_PITCH_ANGLE, "Pitch Angle")
        _tagNameMap.add(TAG_SWEEP_PANORAMA_DIRECTION, "Sweep Panorama Direction")
        _tagNameMap.add(TAG_SWEEP_PANORAMA_FIELD_OF_VIEW, "Sweep Panorama Field Of View")
        _tagNameMap.add(TAG_TIMER_RECORDING, "Timer Recording")
        _tagNameMap.add(TAG_INTERNAL_ND_FILTER, "Internal ND Filter")
        _tagNameMap.add(TAG_HDR, "HDR")
        _tagNameMap.add(TAG_SHUTTER_TYPE, "Shutter Type")
        _tagNameMap.add(TAG_CLEAR_RETOUCH_VALUE, "Clear Retouch Value")
        _tagNameMap.add(TAG_TOUCH_AE, "Touch AE")
        _tagNameMap.add(TAG_MAKERNOTE_VERSION, "Makernote Version")
        _tagNameMap.add(TAG_SCENE_MODE, "Scene Mode")
        _tagNameMap.add(TAG_WB_RED_LEVEL, "White Balance (Red)")
        _tagNameMap.add(TAG_WB_GREEN_LEVEL, "White Balance (Green)")
        _tagNameMap.add(TAG_WB_BLUE_LEVEL, "White Balance (Blue)")
        _tagNameMap.add(TAG_FLASH_FIRED, "Flash Fired")
        _tagNameMap.add(TAG_TEXT_STAMP_1, "Text Stamp 1")
        _tagNameMap.add(TAG_TEXT_STAMP_2, "Text Stamp 2")
        _tagNameMap.add(TAG_TEXT_STAMP_3, "Text Stamp 3")
        _tagNameMap.add(TAG_BABY_AGE_1, "Baby Age 1")
        _tagNameMap.add(TAG_TRANSFORM_1, "Transform 1")
    }

    public init() {
        super()
        this.setDescriptor(PanasonicMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Panasonic Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }

    public func getDetectedFaces(): ?Array<Face> {
        let bytes = getByteArray(TAG_FACE_DETECTION_INFO)
        if (bytes.isNone()) {
            return None
        }
        let reader = ByteArrayReader(bytes.getOrThrow())
        reader.setMotorolaByteOrder(false)
        try {
            let faceCount = reader.getUInt16(0)
            if (faceCount == 0) {
                return None
            }
            var faces = Array<Face>(Int64(faceCount),repeat:unsafe{zeroValue<Face>()})
            for (i in 0..faceCount) {
                let offset = 2 + i * 8
                faces[Int64(i)] = Face(reader.getUInt16(offset), reader.getUInt16(offset + 2), reader.getUInt16(offset + 4), reader.getUInt16(offset + 6), None, None)
            }
            return faces
        } catch (e: Exception) {
            return None
        }
    }

    public func getRecognizedFaces(): ?Array<Face> {
        let bytes = getByteArray(TAG_FACE_RECOGNITION_INFO)
        if (bytes.isNone()) {
            return None
        }
        let reader = ByteArrayReader(bytes.getOrThrow())
        reader.setMotorolaByteOrder(false)
        try {
            let faceCount = reader.getUInt16(0)
            if (faceCount == 0) {
                return None
            }
            var faces = Array<Face>(Int64(faceCount),repeat:unsafe{zeroValue<Face>()})
            for (i in 0..faceCount) {
                let offset = 4 + i * 44
                let name = reader.getString(offset, 20, Charsets.UTF8).trimAscii()
                let age = reader.getString(offset + 28, 20, Charsets.UTF8).trimAscii()
                faces[Int64(i)] = Face(reader.getUInt16(offset + 20), reader.getUInt16(offset + 22), reader.getUInt16(offset + 24), reader.getUInt16(offset + 26), name, Age.fromPanasonicString(age))
            }
            return faces
        } catch (e: Exception) {
            return None
        }
    }

    public func getAge(tag: Int32): ?Age {
        let ageString = getString(tag)
        if (ageString.isNone()) {
            return None
        }
        return Age.fromPanasonicString(ageString.getOrThrow())
    }

}
