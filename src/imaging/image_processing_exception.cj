/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging
import metadata_extractor4cj.lang.CompoundException



public class ImageProcessingException <: Exception {
    private static let serialVersionUID = -9115669182209912676

    public init(message: String) {
        super(message)
    }

    public func toString(): String {
        return "ImageProcessingException: " + message
    }
}
