/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.gif

public class GifMetadataReader {

    public static func readMetadata(file: File): Metadata {
        var metadata = readMetadata(file)
        FileSystemMetadataReader().read(file, metadata)
        return metadata
    }

    public static func readMetadata(inputStream: InputStream): Metadata {
        let metadata = Metadata()
        GifReader().extract(StreamReader(inputStream), metadata)
        return metadata
    }
}
