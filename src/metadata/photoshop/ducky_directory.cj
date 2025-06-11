/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.photoshop


public class DuckyDirectory <: Directory {

    private static let _class_Name = "DuckyDirectory"

    public func getClassName():String {
        return _class_Name
    }

    public static let TAG_QUALITY : Int32 = 1

    public static let TAG_COMMENT : Int32  = 2

    public static let TAG_COPYRIGHT : Int32  = 3

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_QUALITY, "Quality")
        _tagNameMap.add(TAG_COMMENT, "Comment")
        _tagNameMap.add(TAG_COPYRIGHT, "Copyright")
    }

    public init() {
        super()
        this.setDescriptor(TagDescriptor<DuckyDirectory>(this))
    }

    public override func getName(): String {
        return "Ducky"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
