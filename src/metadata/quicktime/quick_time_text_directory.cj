/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class QuickTimeTextDirectory <: QuickTimeDirectory {

    private static let _class_Name = "QuickTimeTextDirectory"

    public func getClassName():String {
        return _class_Name
    }
    public static let TAG_AUTO_SCALE : Int32 = 1

    public static let TAG_MOVIE_BACKGROUND_COLOR : Int32  = 2

    public static let TAG_SCROLL_IN : Int32  = 3

    public static let TAG_SCROLL_OUT : Int32  = 4

    public static let TAG_HORIZONTAL_SCROLL : Int32  = 5

    public static let TAG_REVERSE_SCROLL : Int32  = 6

    public static let TAG_CONTINUOUS_SCROLL : Int32  = 7

    public static let TAG_DROP_SHADOW : Int32  = 8

    public static let TAG_ANTI_ALIAS : Int32  = 9

    public static let TAG_KEY_TEXT : Int32  = 10

    public static let TAG_JUSTIFICATION : Int32  = 11

    public static let TAG_BACKGROUND_COLOR : Int32  = 12

    public static let TAG_DEFAULT_TEXT_BOX : Int32  = 13

    public static let TAG_FONT_NUMBER : Int32  = 14

    public static let TAG_FONT_FACE : Int32  = 15

    public static let TAG_FOREGROUND_COLOR : Int32  = 16

    public static let TAG_NAME : Int32  = 17

    public init() {
        super()
        this.setDescriptor(QuickTimeTextDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static func add(): Unit {
        QuickTimeMediaDirectory.addQuickTimeMediaTags(_tagNameMap)
        _tagNameMap.add(TAG_AUTO_SCALE, "Auto Scale")
        _tagNameMap.add(TAG_MOVIE_BACKGROUND_COLOR, "Use Background Color")
        _tagNameMap.add(TAG_SCROLL_IN, "Scroll In")
        _tagNameMap.add(TAG_SCROLL_OUT, "Scroll Out")
        _tagNameMap.add(TAG_HORIZONTAL_SCROLL, "Scroll Orientation")
        _tagNameMap.add(TAG_REVERSE_SCROLL, "Scroll Direction")
        _tagNameMap.add(TAG_CONTINUOUS_SCROLL, "Continuous Scroll")
        _tagNameMap.add(TAG_DROP_SHADOW, "Drop Shadow")
        _tagNameMap.add(TAG_ANTI_ALIAS, "Anti-aliasing")
        _tagNameMap.add(TAG_KEY_TEXT, "Display Text Background Color")
        _tagNameMap.add(TAG_JUSTIFICATION, "Alignment")
        _tagNameMap.add(TAG_BACKGROUND_COLOR, "Background Color")
        _tagNameMap.add(TAG_DEFAULT_TEXT_BOX, "Default Text Box")
        _tagNameMap.add(TAG_FONT_NUMBER, "Font Number")
        _tagNameMap.add(TAG_FONT_FACE, "Font Face")
        _tagNameMap.add(TAG_FOREGROUND_COLOR, "Foreground Color")
        _tagNameMap.add(TAG_NAME, "Font Name")
    }

    public override func getName(): String {
        return "QuickTime Text"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
