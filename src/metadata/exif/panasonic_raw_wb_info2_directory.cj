/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicRawWbInfo2Directory <: Directory {

    private static let _class_Name = "PanasonicRawWbInfo2Directory"

    public static let TagNumWbEntries: Int32 = 0

    public static let TagWbType1: Int32 = 1

    public static let TagWbRgbLevels1: Int32 = 2

    public static let TagWbType2: Int32 = 5

    public static let TagWbRgbLevels2: Int32 = 6

    public static let TagWbType3: Int32 = 9

    public static let TagWbRgbLevels3: Int32 = 10

    public static let TagWbType4: Int32 = 13

    public static let TagWbRgbLevels4: Int32 = 14

    public static let TagWbType5: Int32 = 17

    public static let TagWbRgbLevels5: Int32 = 18

    public static let TagWbType6: Int32 = 21

    public static let TagWbRgbLevels6: Int32 = 22

    public static let TagWbType7: Int32 = 25

    public static let TagWbRgbLevels7: Int32 = 26

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TagNumWbEntries, "Num WB Entries")
        _tagNameMap.add(TagWbType1, "WB Type 1")
        _tagNameMap.add(TagWbRgbLevels1, "WB RGB Levels 1")
        _tagNameMap.add(TagWbType2, "WB Type 2")
        _tagNameMap.add(TagWbRgbLevels2, "WB RGB Levels 2")
        _tagNameMap.add(TagWbType3, "WB Type 3")
        _tagNameMap.add(TagWbRgbLevels3, "WB RGB Levels 3")
        _tagNameMap.add(TagWbType4, "WB Type 4")
        _tagNameMap.add(TagWbRgbLevels4, "WB RGB Levels 4")
        _tagNameMap.add(TagWbType5, "WB Type 5")
        _tagNameMap.add(TagWbRgbLevels5, "WB RGB Levels 5")
        _tagNameMap.add(TagWbType6, "WB Type 6")
        _tagNameMap.add(TagWbRgbLevels6, "WB RGB Levels 6")
        _tagNameMap.add(TagWbType7, "WB Type 7")
        _tagNameMap.add(TagWbRgbLevels7, "WB RGB Levels 7")
    }

    public init() {
        super()
        this.setDescriptor(PanasonicRawWbInfo2Descriptor(this))
    }

    public override func getName(): String {
        return "PanasonicRaw WbInfo2"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
