/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicRawWbInfoDirectory <: Directory {

    private static let _class_Name = "PanasonicRawWbInfoDirectory"

    public static let TagNumWbEntries: Int32 = 0

    public static let TagWbType1: Int32 = 1

    public static let TagWbRbLevels1: Int32 = 2

    public static let TagWbType2: Int32 = 4

    public static let TagWbRbLevels2: Int32 = 5

    public static let TagWbType3: Int32 = 7

    public static let TagWbRbLevels3: Int32 = 8

    public static let TagWbType4: Int32 = 10

    public static let TagWbRbLevels4: Int32 = 11

    public static let TagWbType5: Int32 = 13

    public static let TagWbRbLevels5: Int32 = 14

    public static let TagWbType6: Int32 = 16

    public static let TagWbRbLevels6: Int32 = 17

    public static let TagWbType7: Int32 = 19

    public static let TagWbRbLevels7: Int32 = 20

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TagNumWbEntries, "Num WB Entries")
        _tagNameMap.add(TagWbType1, "WB Type 1")
        _tagNameMap.add(TagWbRbLevels1, "WB RGB Levels 1")
        _tagNameMap.add(TagWbType2, "WB Type 2")
        _tagNameMap.add(TagWbRbLevels2, "WB RGB Levels 2")
        _tagNameMap.add(TagWbType3, "WB Type 3")
        _tagNameMap.add(TagWbRbLevels3, "WB RGB Levels 3")
        _tagNameMap.add(TagWbType4, "WB Type 4")
        _tagNameMap.add(TagWbRbLevels4, "WB RGB Levels 4")
        _tagNameMap.add(TagWbType5, "WB Type 5")
        _tagNameMap.add(TagWbRbLevels5, "WB RGB Levels 5")
        _tagNameMap.add(TagWbType6, "WB Type 6")
        _tagNameMap.add(TagWbRbLevels6, "WB RGB Levels 6")
        _tagNameMap.add(TagWbType7, "WB Type 7")
        _tagNameMap.add(TagWbRbLevels7, "WB RGB Levels 7")
    }

    public init() {
        super()
        this.setDescriptor(PanasonicRawWbInfoDescriptor(this))
    }

    public override func getName(): String {
        return "PanasonicRaw WbInfo"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
