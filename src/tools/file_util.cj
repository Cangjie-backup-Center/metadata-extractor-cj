/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.tools
import std.fs.*
import std.io.*


public class FileUtil {

    /**
     * Saves the contents of a <code>byte[]</code> to the specified {@link File}.
     */
    public static func saveBytes(file: File, bytes: Array<UInt8>): Unit {
        File.writeTo(file.info.path, bytes)
    }

    public static func readBytes(file: File): Array<UInt8> {
        try{
            return File.readFrom(file.info.path)
        }finally{
            file.close()
        }
    }

    public static func readBytes(filePath: String): Array<UInt8> {
        return readBytes(File(filePath,Read))
    }
}
