/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime



public class QuickTimeTimecodeDirectory <: QuickTimeDirectory {

    private static let _class_Name = "QuickTimeTimecodeDirectory"

    public func getClassName():String {
        return _class_Name
    }
    public static let TAG_DROP_FRAME : Int32  = 1

    public static let TAG_24_HOUR_MAX : Int32  = 2

    public static let TAG_NEGATIVE_TIMES_OK : Int32  = 3

    public static let TAG_COUNTER : Int32  = 4

    public static let TAG_TEXT_FONT : Int32  = 5

    public static let TAG_TEXT_FACE : Int32  = 6

    public static let TAG_TEXT_SIZE : Int32  = 7

    public static let TAG_TEXT_COLOR : Int32  = 8

    public static let TAG_BACKGROUND_COLOR : Int32  = 9

    public static let TAG_FONT_NAME : Int32  = 10

    public init() {
        super()
        this.setDescriptor(QuickTimeTimecodeDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        QuickTimeMediaDirectory.addQuickTimeMediaTags(_tagNameMap)
        _tagNameMap.add(TAG_DROP_FRAME, "Drop Frame")
        _tagNameMap.add(TAG_24_HOUR_MAX, "24 Hour Max")
        _tagNameMap.add(TAG_NEGATIVE_TIMES_OK, "Negative Times OK")
        _tagNameMap.add(TAG_COUNTER, "Counter")
        _tagNameMap.add(TAG_TEXT_FONT, "Text Font")
        _tagNameMap.add(TAG_TEXT_FACE, "Text Face")
        _tagNameMap.add(TAG_TEXT_SIZE, "Text Size")
        _tagNameMap.add(TAG_TEXT_COLOR, "Text Color")
        _tagNameMap.add(TAG_BACKGROUND_COLOR, "Background Color")
        _tagNameMap.add(TAG_FONT_NAME, "Font Name")
    }

    public override func getName(): String {
        return "QuickTime Timecode"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
