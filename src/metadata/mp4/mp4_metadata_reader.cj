/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import std.fs.*
import std.io.*
import metadata_extractor4cj.metadata.Metadata
import metadata_extractor4cj.metadata.file.FileSystemMetadataReader


public class Mp4MetadataReader {

    public static func readMetadata(file: File): Metadata {
        println("Mp4MetadataReader readMetadata file")
        var metadata = Metadata()
        try {
            Mp4Reader.extract(file, Mp4BoxHandler(metadata))
        }finally {
            file.close()
        }
        FileSystemMetadataReader().read(file, metadata);
        return metadata
    }

    public static func readMetadata(inputStream: InputStream): Metadata {
        var metadata : Metadata = Metadata()
        Mp4Reader.extract(inputStream, Mp4BoxHandler(metadata))
        return metadata
    }
}
