/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exception


public class MetadataException <: Exception {

    public init(msg: String) {
        super(msg)
    }

    public func toString(): String {
        return "MetadataException: " + message
    }
}
