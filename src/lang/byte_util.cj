/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang


public class ByteUtil {

    public static func getInt16(buffer: Array<UInt8>, offset: Int64, bigEndian: Bool): Int32 {
        if (bigEndian) {
            return Int32(buffer[offset]) & 0xFF << 8 | Int32(buffer[offset + 1]) & 0xFF
        } else {
            return Int32(buffer[offset]) & 0xFF | Int32(buffer[offset + 1]) & 0xFF << 8
        }
    }

    public static func getInt32(buffer: Array<UInt8>, offset: Int64, bigEndian: Bool): Int32 {
        if (bigEndian) {
            return Int32(buffer[offset]) & 0xFF << 24 | 
                Int32(buffer[offset + 1]) & 0xFF << 16 | 
                Int32(buffer[offset + 2]) & 0xFF << 8 | 
                Int32(buffer[offset + 3]) & 0xFF
        } else {
            return Int32(buffer[offset]) & 0xFF | 
                Int32(buffer[offset + 1]) & 0xFF << 8 | 
                Int32(buffer[offset + 2]) & 0xFF << 16 | 
                Int32(buffer[offset + 3]) & 0xFF << 24
        }
    }

    public static func getLong64(buffer: Array<UInt8>, offset: Int64, bigEndian: Bool): Int64 {
        if (bigEndian) {
            return (Int64(Int64(buffer[offset] & 255) << 56)) | (Int64(Int64(buffer[offset + 1] & 255) << 48)) | (Int64(Int64(buffer[offset + 2] & 255) << 40)) | (Int64(Int64(buffer[offset + 3] & 255) << 32)) | (Int64(Int64(buffer[offset + 4] & 255) << 24)) | (Int64(buffer[offset + 5] & 255) << 16) | (Int64(buffer[offset + 6] & 255) << 8) | (Int64(buffer[offset + 7] & 255))
        } else {
            return (Int64(buffer[offset] & 255)) | (Int64(buffer[offset + 1] & 255) << 8) | (Int64(buffer[offset + 2] & 255) << 16) | (Int64(Int64(buffer[offset + 3] & 255) << 24)) | (Int64(Int64(buffer[offset + 4] & 255) << 32)) | (Int64(Int64(buffer[offset + 5] & 255) << 40)) | (Int64(Int64(buffer[offset + 6] & 255) << 48)) | (Int64(Int64(buffer[offset + 7] & 255) << 56))
        }
    }


}
