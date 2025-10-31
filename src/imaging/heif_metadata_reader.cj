/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

public class HeifMetadataReader {

    public static func readMetadata(file: File): Metadata {
        let metadata = Metadata()
        let byteBuffer = ByteBuffer(readToEnd(file))
        HeifReader().extract(byteBuffer, HeifBoxHandler(metadata))
        return metadata
    }

    public static func readMetadata(inputStream: ByteBuffer): Metadata {
        let metadata = Metadata()
        HeifReader().extract(inputStream, HeifBoxHandler(metadata))
        return metadata
    }
}
