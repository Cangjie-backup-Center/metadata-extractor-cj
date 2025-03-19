/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang

public class ByteConvert {

    public static func toInt64BigEndian(bytes: Array<UInt8>): Int64 {
        return (Int64(bytes[0]) << 24 & 0xFF000000) | (Int64(bytes[1]) << 16 & 0xFF0000) | (Int64(bytes[2]) << 8 & 0xFF00) | (Int64(bytes[3]) & 0xFF)
    }

    public static func toInt64LittleEndian(bytes: Array<UInt8>): Int64 {
        return (Int64(bytes[0]) & 0xFF) | (Int64(bytes[1]) << 8 & 0xFF00) | (Int64(bytes[2]) << 16 & 0xFF0000) | (Int64(bytes[3]) << 24 & 0xFF000000)
    }
}
