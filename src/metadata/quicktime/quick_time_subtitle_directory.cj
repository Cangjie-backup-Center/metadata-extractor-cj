/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class QuickTimeSubtitleDirectory <: QuickTimeDirectory {

    private static let _class_Name = "QuickTimeSubtitleDirectory"

    public func getClassName():String {
        return _class_Name
    }
    public static let TAG_VERTICAL_PLACEMENT : Int32 = 1

    public static let TAG_SOME_SAMPLES_FORCED : Int32  = 2

    public static let TAG_ALL_SAMPLES_FORCED : Int32  = 3

    public static let TAG_DEFAULT_TEXT_BOX : Int32  = 4

    public static let TAG_FONT_IDENTIFIER : Int32  = 5

    public static let TAG_FONT_FACE : Int32  = 6

    public static let TAG_FONT_SIZE : Int32  = 7

    public static let TAG_FOREGROUND_COLOR : Int32  = 8

    public init() {
        super()
        this.setDescriptor(QuickTimeSubtitleDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static func add(): Unit {
        QuickTimeMediaDirectory.addQuickTimeMediaTags(_tagNameMap)
        _tagNameMap.add(TAG_VERTICAL_PLACEMENT, "Vertical Placement")
        _tagNameMap.add(TAG_SOME_SAMPLES_FORCED, "Some Samples Forced")
        _tagNameMap.add(TAG_ALL_SAMPLES_FORCED, "All Samples Forced")
        _tagNameMap.add(TAG_DEFAULT_TEXT_BOX, "Default Text Box")
        _tagNameMap.add(TAG_FONT_IDENTIFIER, "Font Identifier")
        _tagNameMap.add(TAG_FONT_FACE, "Font Face")
        _tagNameMap.add(TAG_FONT_SIZE, "Font Size")
        _tagNameMap.add(TAG_FOREGROUND_COLOR, "Foreground Color")
    }

    public override func getName(): String {
        return "QuickTime Subtitle"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
