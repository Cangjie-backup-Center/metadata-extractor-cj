/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang

public class BufferBoundsException <: Exception {
    private static let serialVersionUID = 2911102837808946396

    public init(index: Int32, bytesRequested: Int32, bufferLength: Int64) {
        super(getMessage(index, bytesRequested, bufferLength))
    }

    public init(message: String) {
        super(message)
    }

    public static func getMessage(index: Int32, bytesRequested: Int32, bufferLength: Int64): String {
        if (index < 0) {
            return "Attempt to read from buffer using a negative index ${index}"
        }
        if (bytesRequested < 0) {
            return "Number of requested bytes cannot be negative ${bytesRequested}"
        }
        if (Int64(index) + Int64(bytesRequested) - 1 > Int64(Int64.Max)) {
            return "Number of requested bytes summed with starting index exceed maximum range of signed 32 bit integers (requested index: ${index}, requested count: ${bytesRequested})"
        }
        return "Attempt to read from beyond end of underlying data source (requested index: ${index}, requested count: ${bytesRequested}, max index: ${bufferLength - 1})"
    }

    public func toString(): String {
        return "BufferBoundsException: " + message
    }
}
