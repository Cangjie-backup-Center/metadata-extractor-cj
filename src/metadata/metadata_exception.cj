/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata


public class MetadataException <: Exception {
    private static let serialVersionUID = 8612756143363919682

    public init(msg: String) {
        super(msg)
    }

    public func toString(): String {
        return "MetadataException: " + message
    }
}
