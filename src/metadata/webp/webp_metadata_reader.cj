/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.webp

public class WebpMetadataReader {

    public static func readMetadata(file: File): Metadata {
        let input: InputStream = file
        var metadata = readMetadata(input)
        FileSystemMetadataReader().read(file, metadata)
        return metadata
    }

    public static func readMetadata(inputStream: InputStream): Metadata {
        let metadata = Metadata()
        RiffReader().processRiff(StreamReader(inputStream), WebpRiffHandler(metadata))
        return metadata
    }
}
