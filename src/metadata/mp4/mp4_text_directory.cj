/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import std.collection.*


public class Mp4TextDirectory <: Mp4MediaDirectory {

    private static let _class_name:String = "Mp4TextDirectory"

    public override func getClassName():String{
        return _class_name
    }

    public init() {
        super()
        this.setDescriptor(Mp4TextDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        Mp4MediaDirectory.addMp4MediaTags(_tagNameMap)
    }

    public override func getName(): String {
        return "MP4 Text"
    }

    public override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
