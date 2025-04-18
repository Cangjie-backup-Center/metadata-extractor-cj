/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import std.collection.*


public class Mp4UuidBoxDirectory <: Mp4MediaDirectory {
    
    private static let _class_name:String = "Mp4UuidBoxDirectory"

    public override func getClassName():String{
        return _class_name
    }

    public static let TAG_UUID: Int32 = 901

    public static let TAG_USER_DATA: Int32 = 902

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        Mp4UuidBoxDirectory.addMp4MediaTags(_tagNameMap)
        _tagNameMap.add(TAG_UUID, "UUID")
        _tagNameMap.add(TAG_USER_DATA, "Data")
    }

    public init() {
        super()
        this.setDescriptor(Mp4UuidBoxDescriptor(this))
    }

    public override func getName(): String {
        return "UUID"
    }

    public override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
