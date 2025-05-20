/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class NikonPictureControl1Directory <: Directory {

    private static let _class_Name = "NikonPictureControl1Directory"

    public static let TAG_PICTURE_CONTROL_VERSION: Int32 = 0

    public static let TAG_PICTURE_CONTROL_NAME: Int32 = 4

    public static let TAG_PICTURE_CONTROL_BASE: Int32 = 24

    public static let TAG_PICTURE_CONTROL_ADJUST: Int32 = 48

    public static let TAG_PICTURE_CONTROL_QUICK_ADJUST: Int32 = 49

    public static let TAG_SHARPNESS: Int32 = 50

    public static let TAG_CONTRAST: Int32 = 51

    public static let TAG_BRIGHTNESS: Int32 = 52

    public static let TAG_SATURATION: Int32 = 53

    public static let TAG_HUE_ADJUSTMENT: Int32 = 54

    public static let TAG_FILTER_EFFECT: Int32 = 55

    public static let TAG_TONING_EFFECT: Int32 = 56

    public static let TAG_TONING_SATURATION: Int32 = 57

    private static let TAG_NAME_MAP = HashMap<Int32, String>()

    static init() {
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_VERSION, "Picture Control Version")
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_NAME, "Picture Control Name")
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_BASE, "Picture Control Base")
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_ADJUST, "Picture Control Adjust")
        TAG_NAME_MAP.add(TAG_PICTURE_CONTROL_QUICK_ADJUST, "Picture Control Quick Adjust")
        TAG_NAME_MAP.add(TAG_SHARPNESS, "Sharpness")
        TAG_NAME_MAP.add(TAG_CONTRAST, "Contrast")
        TAG_NAME_MAP.add(TAG_BRIGHTNESS, "Brightness")
        TAG_NAME_MAP.add(TAG_SATURATION, "Saturation")
        TAG_NAME_MAP.add(TAG_HUE_ADJUSTMENT, "Hue Adjustment")
        TAG_NAME_MAP.add(TAG_FILTER_EFFECT, "Filter Effect")
        TAG_NAME_MAP.add(TAG_TONING_EFFECT, "Toning Effect")
        TAG_NAME_MAP.add(TAG_TONING_SATURATION, "Toning Saturation")
    }

    public init() {
        super()
        setDescriptor(NikonPictureControl1Descriptor(this))
    }

    public override func getName(): String {
        return "Nikon PictureControl 1"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return TAG_NAME_MAP
    }

    public static func read(bytes: Array<UInt8>): NikonPictureControl1Directory {
        let EXPECTED_LENGTH = 58
        if (bytes.size != Int64(EXPECTED_LENGTH)) {
            throw IllegalArgumentException("Must have " + "${EXPECTED_LENGTH}" + " bytes.")
        }
        let reader = SequentialByteArrayReader(bytes)
        let directory = NikonPictureControl1Directory()
        directory.setObject(TAG_PICTURE_CONTROL_VERSION, reader.getStringValue(4, Charsets.UTF8))
        directory.setObject(TAG_PICTURE_CONTROL_NAME, reader.getStringValue(20, Charsets.UTF8))
        directory.setObject(TAG_PICTURE_CONTROL_BASE, reader.getStringValue(20, Charsets.UTF8))
        reader.skip(4)
        directory.setObject(TAG_PICTURE_CONTROL_ADJUST, reader.getUInt8())
        directory.setObject(TAG_PICTURE_CONTROL_QUICK_ADJUST, reader.getUInt8())
        directory.setObject(TAG_SHARPNESS, reader.getUInt8())
        directory.setObject(TAG_CONTRAST, reader.getUInt8())
        directory.setObject(TAG_BRIGHTNESS, reader.getUInt8())
        directory.setObject(TAG_SATURATION, reader.getUInt8())
        directory.setObject(TAG_HUE_ADJUSTMENT, reader.getUInt8())
        directory.setObject(TAG_FILTER_EFFECT, reader.getUInt8())
        directory.setObject(TAG_TONING_EFFECT, reader.getUInt8())
        directory.setObject(TAG_TONING_SATURATION, reader.getUInt8())
        if (reader.getPosition() != EXPECTED_LENGTH) {
            throw MetadataException("Failed to read NikonPictureControl1Directory")
        }
        return directory
    }

    public override func getClassName():String {
        return _class_Name
    }
}
