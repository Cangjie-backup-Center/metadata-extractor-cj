/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.gif


public class GifCommentDirectory <: Directory {

    private static let _class_Name = "GifCommentDirectory"

    public static let TAG_COMMENT: Int32 = 1

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_COMMENT, "Comment")
    }

    public init(comment: StringValue) {
        super()
        this.setDescriptor(GifCommentDescriptor(this))
        setStringValue(TAG_COMMENT, comment)
    }

    public override func getName(): String {
        return "GIF Comment"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
