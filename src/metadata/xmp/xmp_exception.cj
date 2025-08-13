/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.xmp


public class XMPException <: Exception {

    public init(msg: String) {
        super(msg)
    }

    public func toString(): String {
        return "XMPException: " + message
    }
}
