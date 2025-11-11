/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg

public class JpegProcessingException <: Exception {
    private static let serialVersionUID = -7870179776125450158

    public init(message: String) {
        super(message)
    }

    public func toString():String{
        return "JpegProcessingException: " + message
    }
}
