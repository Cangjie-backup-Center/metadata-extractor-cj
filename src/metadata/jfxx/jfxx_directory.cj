/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jfxx

public class JfxxDirectory <: Directory {

    private static let _class_Name = "JfxxDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_EXTENSION_CODE : Int32 = 5

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_EXTENSION_CODE, "Extension Code")
    }

    public init() {
        super()
        this.setDescriptor(JfxxDescriptor(this))
    }

    public override func getName(): String {
        return "JFXX"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public func getExtensionCode(): ?Int32 {
        return getInt(JfxxDirectory.TAG_EXTENSION_CODE)
    }
}
