/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.xmp


public class XmpDirectory <: Directory {

    private static let _class_Name = "XmpDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_XMP_VALUE_COUNT : Int32 = 0xFFFF

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_XMP_VALUE_COUNT, "XMP Value Count")
    }

    private var _xmpMeta: ?XMPMeta = None

    public init() {
        super()
        this.setDescriptor(XmpDescriptor(this))
    }

    public override func getName(): String {
        return "XMP"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public func setXMPMeta(xmpMeta: XMPMeta): Unit {
        setInt(TAG_XMP_VALUE_COUNT, xmpMeta.getXmpLeafCount())
     
    }
}