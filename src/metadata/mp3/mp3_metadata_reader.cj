/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp3

public class Mp3MetadataReader {

    public static func readMetadata(file: File): Metadata{
        try{
            var metadata = Metadata()
            Mp3Reader().extract(file, metadata)
            FileSystemMetadataReader().read(file, metadata)
            return metadata
        }finally{
            file.close()
        }
    }

    public static func readMetadata(inputStream: ByteBuffer): Metadata {
        var metadata = Metadata()
        Mp3Reader().extract(inputStream, metadata)
        return metadata
    }

}