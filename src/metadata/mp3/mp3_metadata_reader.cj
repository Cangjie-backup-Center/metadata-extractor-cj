/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp3

public class Mp3MetadataReader {

    public static func readMetadata(file: File): Metadata{
        let input: InputStream = file
        var metadata = readMetadata(input)
        FileSystemMetadataReader().read(file, metadata)
        return metadata
    }

    public static func readMetadata(inputStream: InputStream): Metadata {
        var metadata = Metadata()
        Mp3Reader().extract(inputStream, metadata)
        return metadata
    }

}