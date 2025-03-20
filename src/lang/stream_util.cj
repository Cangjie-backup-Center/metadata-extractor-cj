/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import std.fs.*
import std.io.*

public class StreamUtil {

    public static func readAllBytes(stream: InputStream): Array<UInt8> {
        let outputStream = ByteBuffer()
        let buffer = Array<UInt8>(1024) { _ => 0 }
        while (true) {
            let bytesRead = stream.read(buffer)
            if (bytesRead == -1) {
                break
            }
            outputStream.write(buffer.slice(0, bytesRead))
        }
        return outputStream.bytes()
    }
}
