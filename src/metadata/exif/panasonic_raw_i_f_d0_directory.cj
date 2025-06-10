/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicRawIFD0Directory <: Directory {

    private static let _class_Name = "PanasonicRawIFD0Directory"

    public static let TagPanasonicRawVersion: Int32 = 0x0001

    public static let TagSensorWidth: Int32 = 0x0002

    public static let TagSensorHeight: Int32 = 0x0003

    public static let TagSensorTopBorder: Int32 = 0x0004

    public static let TagSensorLeftBorder: Int32 = 0x0005

    public static let TagSensorBottomBorder: Int32 = 0x0006

    public static let TagSensorRightBorder: Int32 = 0x0007

    public static let TagBlackLevel1: Int32 = 0x0008

    public static let TagBlackLevel2: Int32 = 0x0009

    public static let TagBlackLevel3: Int32 = 0x000a

    public static let TagLinearityLimitRed: Int32 = 0x000e

    public static let TagLinearityLimitGreen: Int32 = 0x000f

    public static let TagLinearityLimitBlue: Int32 = 0x0010

    public static let TagRedBalance: Int32 = 0x0011

    public static let TagBlueBalance: Int32 = 0x0012

    public static let TagWbInfo: Int32 = 0x0013

    public static let TagIso: Int32 = 0x0017

    public static let TagHighIsoMultiplierRed: Int32 = 0x0018

    public static let TagHighIsoMultiplierGreen: Int32 = 0x0019

    public static let TagHighIsoMultiplierBlue: Int32 = 0x001a

    public static let TagBlackLevelRed: Int32 = 0x001c

    public static let TagBlackLevelGreen: Int32 = 0x001d

    public static let TagBlackLevelBlue: Int32 = 0x001e

    public static let TagWbRedLevel: Int32 = 0x0024

    public static let TagWbGreenLevel: Int32 = 0x0025

    public static let TagWbBlueLevel: Int32 = 0x0026

    public static let TagWbInfo2: Int32 = 0x0027

    public static let TagJpgFromRaw: Int32 = 0x002e

    public static let TagCropTop: Int32 = 0x002f

    public static let TagCropLeft: Int32 = 0x0030

    public static let TagCropBottom: Int32 = 0x0031

    public static let TagCropRight: Int32 = 0x0032

    public static let TagMake: Int32 = 0x010f

    public static let TagModel: Int32 = 0x0110

    public static let TagStripOffsets: Int32 = 0x0111

    public static let TagOrientation: Int32 = 0x0112

    public static let TagRowsPerStrip: Int32 = 0x0116

    public static let TagStripByteCounts: Int32 = 0x0117

    public static let TagRawDataOffset: Int32 = 0x0118

    public static let TagDistortionInfo: Int32 = 0x0119

    public init() {
        super()
        this.setDescriptor(PanasonicRawIFD0Descriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TagPanasonicRawVersion, "Panasonic Raw Version");
        _tagNameMap.add(TagSensorWidth, "Sensor Width");
        _tagNameMap.add(TagSensorHeight, "Sensor Height");
        _tagNameMap.add(TagSensorTopBorder, "Sensor Top Border");
        _tagNameMap.add(TagSensorLeftBorder, "Sensor Left Border");
        _tagNameMap.add(TagSensorBottomBorder, "Sensor Bottom Border");
        _tagNameMap.add(TagSensorRightBorder, "Sensor Right Border");

        _tagNameMap.add(TagBlackLevel1, "Black Level 1");
        _tagNameMap.add(TagBlackLevel2, "Black Level 2");
        _tagNameMap.add(TagBlackLevel3, "Black Level 3");
        _tagNameMap.add(TagLinearityLimitRed, "Linearity Limit Red");
        _tagNameMap.add(TagLinearityLimitGreen, "Linearity Limit Green");
        _tagNameMap.add(TagLinearityLimitBlue, "Linearity Limit Blue");
        _tagNameMap.add(TagRedBalance, "Red Balance");
        _tagNameMap.add(TagBlueBalance, "Blue Balance");

        _tagNameMap.add(TagIso, "ISO");
        _tagNameMap.add(TagHighIsoMultiplierRed, "High ISO Multiplier Red");
        _tagNameMap.add(TagHighIsoMultiplierGreen, "High ISO Multiplier Green");
        _tagNameMap.add(TagHighIsoMultiplierBlue, "High ISO Multiplier Blue");
        _tagNameMap.add(TagBlackLevelRed, "Black Level Red");
        _tagNameMap.add(TagBlackLevelGreen, "Black Level Green");
        _tagNameMap.add(TagBlackLevelBlue, "Black Level Blue");
        _tagNameMap.add(TagWbRedLevel, "WB Red Level");
        _tagNameMap.add(TagWbGreenLevel, "WB Green Level");
        _tagNameMap.add(TagWbBlueLevel, "WB Blue Level");

        _tagNameMap.add(TagJpgFromRaw, "Jpg From Raw");

        _tagNameMap.add(TagCropTop, "Crop Top");
        _tagNameMap.add(TagCropLeft, "Crop Left");
        _tagNameMap.add(TagCropBottom, "Crop Bottom");
        _tagNameMap.add(TagCropRight, "Crop Right");

        _tagNameMap.add(TagMake, "Make");
        _tagNameMap.add(TagModel, "Model");
        _tagNameMap.add(TagStripOffsets, "Strip Offsets");
        _tagNameMap.add(TagOrientation, "Orientation");
        _tagNameMap.add(TagRowsPerStrip, "Rows Per Strip");
        _tagNameMap.add(TagStripByteCounts, "Strip Byte Counts");
        _tagNameMap.add(TagRawDataOffset, "Raw Data Offset");
    }

    public override func getName(): String {
        return "PanasonicRaw Exif IFD0"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
