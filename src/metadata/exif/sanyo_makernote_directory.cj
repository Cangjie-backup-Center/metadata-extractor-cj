/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public class SanyoMakernoteDirectory <: Directory {
    private static let _class_Name = "SanyoMakernoteDirectory"

    public static let TAG_MAKERNOTE_OFFSET: Int32 = 0x00ff

    public static let TAG_SANYO_THUMBNAIL: Int32 = 0x0100

    public static let TAG_SPECIAL_MODE: Int32 = 0x0200

    public static let TAG_SANYO_QUALITY: Int32 = 0x0201

    public static let TAG_MACRO: Int32 = 0x0202

    public static let TAG_DIGITAL_ZOOM: Int32 = 0x0204

    public static let TAG_SOFTWARE_VERSION: Int32 = 0x0207

    public static let TAG_PICT_INFO: Int32 = 0x0208

    public static let TAG_CAMERA_ID: Int32 = 0x0209

    public static let TAG_SEQUENTIAL_SHOT: Int32 = 0x020e

    public static let TAG_WIDE_RANGE: Int32 = 0x020f

    public static let TAG_COLOR_ADJUSTMENT_MODE: Int32 = 0x0210

    public static let TAG_QUICK_SHOT: Int32 = 0x0213

    public static let TAG_SELF_TIMER: Int32 = 0x0214

    public static let TAG_VOICE_MEMO: Int32 = 0x0216

    public static let TAG_RECORD_SHUTTER_RELEASE: Int32 = 0x0217

    public static let TAG_FLICKER_REDUCE: Int32 = 0x0218

    public static let TAG_OPTICAL_ZOOM_ON: Int32 = 0x0219

    public static let TAG_DIGITAL_ZOOM_ON: Int32 = 0x021b

    public static let TAG_LIGHT_SOURCE_SPECIAL: Int32 = 0x021d

    public static let TAG_RESAVED: Int32 = 0x021e

    public static let TAG_SCENE_SELECT: Int32 = 0x021f

    public static let TAG_MANUAL_FOCUS_DISTANCE_OR_FACE_INFO: Int32 = 0x0223

    public static let TAG_SEQUENCE_SHOT_INTERVAL: Int32 = 0x0224

    public static let TAG_FLASH_MODE: Int32 = 0x0225

    public static let TAG_PRINT_IMAGE_MATCHING_INFO: Int32 = 0x0E00

    public static let TAG_DATA_DUMP: Int32 = 0x0f00

    private static let _tagNameMap: HashMap<Int32, String> = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_MAKERNOTE_OFFSET, "Makernote Offset")
        _tagNameMap.add(TAG_SANYO_THUMBNAIL, "Sanyo Thumbnail")
        _tagNameMap.add(TAG_SPECIAL_MODE, "Special Mode")
        _tagNameMap.add(TAG_SANYO_QUALITY, "Sanyo Quality")
        _tagNameMap.add(TAG_MACRO, "Macro")
        _tagNameMap.add(TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(TAG_SOFTWARE_VERSION, "Software Version")
        _tagNameMap.add(TAG_PICT_INFO, "Pict Info")
        _tagNameMap.add(TAG_CAMERA_ID, "Camera ID")
        _tagNameMap.add(TAG_SEQUENTIAL_SHOT, "Sequential Shot")
        _tagNameMap.add(TAG_WIDE_RANGE, "Wide Range")
        _tagNameMap.add(TAG_COLOR_ADJUSTMENT_MODE, "Color Adjustment Node")
        _tagNameMap.add(TAG_QUICK_SHOT, "Quick Shot")
        _tagNameMap.add(TAG_SELF_TIMER, "Self Timer")
        _tagNameMap.add(TAG_VOICE_MEMO, "Voice Memo")
        _tagNameMap.add(TAG_RECORD_SHUTTER_RELEASE, "Record Shutter Release")
        _tagNameMap.add(TAG_FLICKER_REDUCE, "Flicker Reduce")
        _tagNameMap.add(TAG_OPTICAL_ZOOM_ON, "Optical Zoom On")
        _tagNameMap.add(TAG_DIGITAL_ZOOM_ON, "Digital Zoom On")
        _tagNameMap.add(TAG_LIGHT_SOURCE_SPECIAL, "Light Source Special")
        _tagNameMap.add(TAG_RESAVED, "Resaved")
        _tagNameMap.add(TAG_SCENE_SELECT, "Scene Select")
        _tagNameMap.add(TAG_MANUAL_FOCUS_DISTANCE_OR_FACE_INFO, "Manual Focus Distance or Face Info")
        _tagNameMap.add(TAG_SEQUENCE_SHOT_INTERVAL, "Sequence Shot Interval")
        _tagNameMap.add(TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print IM")
        _tagNameMap.add(TAG_DATA_DUMP, "Data Dump")
    }

    public init() {
        super()
        this.setDescriptor(SanyoMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Sanyo Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName(): String {
        return _class_Name
    }
}
