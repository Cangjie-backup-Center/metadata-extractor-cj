/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicRawDistortionDirectory <: Directory {

    private static let _class_Name = "PanasonicRawDistortionDirectory"

    public static let TagDistortionParam02: Int32 = 2

    public static let TagDistortionParam04: Int32 = 4

    public static let TagDistortionScale: Int32 = 5

    public static let TagDistortionCorrection: Int32 = 7

    public static let TagDistortionParam08: Int32 = 8

    public static let TagDistortionParam09: Int32 = 9

    public static let TagDistortionParam11: Int32 = 11

    public static let TagDistortionN: Int32 = 12

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TagDistortionParam02, "Distortion Param 2")
        _tagNameMap.add(TagDistortionParam04, "Distortion Param 4")
        _tagNameMap.add(TagDistortionScale, "Distortion Scale")
        _tagNameMap.add(TagDistortionCorrection, "Distortion Correction")
        _tagNameMap.add(TagDistortionParam08, "Distortion Param 8")
        _tagNameMap.add(TagDistortionParam09, "Distortion Param 9")
        _tagNameMap.add(TagDistortionParam11, "Distortion Param 11")
        _tagNameMap.add(TagDistortionN, "Distortion N")
    }

    public init() {
        super()
        this.setDescriptor(PanasonicRawDistortionDescriptor(this))
    }

    public override func getName(): String {
        return "PanasonicRaw DistortionInfo"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
