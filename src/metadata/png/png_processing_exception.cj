/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png



public class PngProcessingException <: Exception {
    private static let serialVersionUID = -687991554932005033

    public init(message: String) {
        super(message)
    }

    public func toString(): String {
        return "PngProcessingException: " + message
    }
}
