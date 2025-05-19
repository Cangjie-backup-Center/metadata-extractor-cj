/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class AppleRunTimeMakernoteDirectory <: Directory {

    private static let _class_Name = "AppleRunTimeMakernoteDirectory"

    protected static let _tagNameMap = HashMap<Int32, String>()

    public static let CMTimeFlags: Int32 = 1

    public static let CMTimeEpoch: Int32 = 2

    public static let CMTimeScale: Int32 = 3

    public static let CMTimeValue: Int32 = 4

    static init() {
        _tagNameMap.add(CMTimeFlags, "Flags")
        _tagNameMap.add(CMTimeEpoch, "Epoch")
        _tagNameMap.add(CMTimeScale, "Scale")
        _tagNameMap.add(CMTimeValue, "Value")
    }

    public init() {
        super.setDescriptor(AppleRunTimeMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Apple Run Time"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
