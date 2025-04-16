/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.gif


public class GifAnimationDirectory <: Directory {

    public static let TAG_ITERATION_COUNT: Int32 = 1

    private static let _class_Name = "GifAnimationDirectory"

    private static var _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_ITERATION_COUNT, "Iteration Count")
    }

    public init() {
        super()
        this.setDescriptor(GifAnimationDescriptor(this))
    }

    public override func getName(): String {
        return "GIF Animation"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
