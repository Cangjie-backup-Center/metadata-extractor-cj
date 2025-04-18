/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.riff

public class RiffProcessingException <: Exception {
    private static let serialVersionUID = -1658134596321487960

    public init(message: String) {
        super(message)
    }

    public func toString(): String {
        return "RiffProcessingException: " + message
    }
}