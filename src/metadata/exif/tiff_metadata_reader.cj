/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif
import std.fs.*

/**
 * Obtains all available metadata from TIFF formatted files.  Note that TIFF files include many digital camera RAW
 * formats, including Canon (CRW, CR2), Nikon (NEF), Olympus (ORF) and Panasonic (RW2).
 *
 */
public class TiffMetadataReader {

    public static func readMetadata(file: File): Metadata {
        var inputStream: InputStream = file
        var metadata:Metadata
        try {
            metadata = readMetadata(inputStream)
        } finally {
            file.close()
        }
        FileSystemMetadataReader().read(file, metadata);
        return metadata
    }

    public static func readMetadata(inputStream: InputStream): Metadata {
        return readMetadata(RandomAccessStreamReader(inputStream))
    }

    public static func readMetadata(reader: RandomAccessReader): Metadata {
        let metadata = Metadata()
        let handler = ExifTiffHandler(metadata, None, 0)
        TiffReader().processTiff(reader, handler, 0)
        return metadata
    }
}
