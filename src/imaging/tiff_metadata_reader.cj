/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging
import std.fs.*

/**
 * Obtains all available metadata from TIFF formatted files.  Note that TIFF files include many digital camera RAW
 * formats, including Canon (CRW, CR2), Nikon (NEF), Olympus (ORF) and Panasonic (RW2).
 *
 */
public class TiffMetadataReader {

    public static func readMetadata(file: File): Metadata {
        var metadata:Metadata
        try {
            metadata = readMetadata(RandomAccessFileReader(file))
            FileSystemMetadataReader().read(file, metadata);
        }catch(e:Exception){
            throw MetadataException("metadata processing failed")
        } finally {
            file.close()
        }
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
