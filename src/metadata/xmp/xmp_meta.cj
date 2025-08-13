/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.xmp

public class XMPMeta{

    private var xmpLeafCount : Int32

    public init(count:Int32){
        this.xmpLeafCount = count
    }

    public func getXmpLeafCount():Int32{
        return return xmpLeafCount
    }
}