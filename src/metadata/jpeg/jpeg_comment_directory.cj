/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.metadata.*
import std.collection.*

public class JpegCommentDirectory <: Directory {

    private static let _class_Name = "JpegCommentDirectory"

    public static let TAG_COMMENT:Int32 = 0

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_COMMENT, "JPEG Comment")
    }

    public init() {
        super()
        this.setDescriptor<JpegCommentDirectory>(JpegCommentDescriptor(this))
    }

    public override func getName(): String {
        return "JpegComment"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
