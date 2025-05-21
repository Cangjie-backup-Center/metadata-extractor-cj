/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class NikonPictureControl2Directory <: Directory {

    private static let _class_Name = "NikonPictureControl2Directory"

    public static let TAG_PICTURE_CONTROL_VERSION: Int32 = 0

    public static let TAG_PICTURE_CONTROL_NAME: Int32 = 4

    public static let TAG_PICTURE_CONTROL_BASE: Int32 = 24

    public static let TAG_PICTURE_CONTROL_ADJUST: Int32 = 48

    public static let TAG_PICTURE_CONTROL_QUICK_ADJUST: Int32 = 49

    public static let TAG_SHARPNESS: Int32 = 51

    public static let TAG_CLARITY: Int32 = 53

    public static let TAG_CONTRAST: Int32 = 55

    public static let TAG_BRIGHTNESS: Int32 = 57

    public static let TAG_SATURATION: Int32 = 59

    public static let TAG_HUE: Int32 = 61

    public static let TAG_FILTER_EFFECT: Int32 = 63

    public static let TAG_TONING_EFFECT: Int32 = 64

    public static let TAG_TONING_SATURATION: Int32 = 65

    private static let TAG_NAME_MAP = HashMap<Int32, String>()

    static init() {
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_VERSION, "Picture Control Version")
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_NAME, "Picture Control Name")
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_BASE, "Picture Control Base")
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_ADJUST, "Picture Control Adjust")
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_QUICK_ADJUST, "Picture Control Quick Adjust")
        TAG_NAME_MAP.add(TAG_SHARPNESS, "Sharpness")
        TAG_NAME_MAP.add(TAG_CLARITY, "Clarity")
        TAG_NAME_MAP.add(TAG_CONTRAST, "Contrast")
        TAG_NAME_MAP.add(TAG_BRIGHTNESS, "Brightness")
        TAG_NAME_MAP.add(TAG_SATURATION, "Saturation")
        TAG_NAME_MAP.add(TAG_HUE, "Hue")
        TAG_NAME_MAP.add(TAG_FILTER_EFFECT, "Filter Effect")
        TAG_NAME_MAP.add(TAG_TONING_EFFECT, "Toning Effect")
        TAG_NAME_MAP.add(TAG_TONING_SATURATION, "Toning Saturation")
    }

    public init() {
        super()
        setDescriptor(NikonPictureControl2Descriptor(this))
    }

    public override func getName(): String {
        return "Nikon PictureControl 2"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return TAG_NAME_MAP
    }

    public static func read(bytes: Array<UInt8>): NikonPictureControl2Directory {
        let EXPECTED_LENGTH = 68
        if (bytes.size != EXPECTED_LENGTH) {
            throw IllegalArgumentException("Must have " + "${EXPECTED_LENGTH}" + " bytes.")
        }
        let reader = SequentialByteArrayReader(bytes)
        let directory = NikonPictureControl2Directory()
        directory.setString(TAG_PICTURE_CONTROL_VERSION, reader.getStringValue(4, Charsets.UTF8).toString())
        directory.setString(TAG_PICTURE_CONTROL_NAME, reader.getStringValue(20, Charsets.UTF8).toString())
        directory.setString(TAG_PICTURE_CONTROL_BASE, reader.getStringValue(20, Charsets.UTF8).toString())
        reader.skip(4)
        directory.setObject(TAG_PICTURE_CONTROL_ADJUST, reader.getUInt8())
        directory.setObject(TAG_PICTURE_CONTROL_QUICK_ADJUST, reader.getUInt8())
        reader.skip(1)
        directory.setObject(TAG_SHARPNESS, reader.getUInt8())
        reader.skip(1)
        directory.setObject(TAG_CLARITY, reader.getUInt8())
        reader.skip(1)
        directory.setObject(TAG_CONTRAST, reader.getUInt8())
        reader.skip(1)
        directory.setObject(TAG_BRIGHTNESS, reader.getUInt8())
        reader.skip(1)
        directory.setObject(TAG_SATURATION, reader.getUInt8())
        reader.skip(1)
        directory.setObject(TAG_HUE, reader.getUInt8())
        reader.skip(1)
        directory.setObject(TAG_FILTER_EFFECT, reader.getUInt8())
        directory.setObject(TAG_TONING_EFFECT, reader.getUInt8())
        directory.setObject(TAG_TONING_SATURATION, reader.getUInt8())
        reader.skip(2)
        if (!(reader.getPosition() == EXPECTED_LENGTH)) {
            throw MetadataException("Failed to read NikonPictureControl2Directory")
        }
        return directory
    }

    public override func getClassName():String {
        return _class_Name
    }

}
