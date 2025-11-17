/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

/**
 * Obtains all available metadata from JPEG formatted files. 
 *
 * 
 */
public class JpegMetadataReader {
    public static let ALL_READERS:Array<JpegSegmentMetadataReader> = [
        JpegReader(), 
        JpegCommentReader(),
        JfifReader(),
        JfxxReader(),
        ExifReader(),
        XmpReader(),
        IccReader(),
        PhotoshopReader(),
        DuckyReader(),
        IptcReader(),
        AdobeJpegReader(),
        JpegDhtReader(),
        JpegDnlReader()
        ]

    public static func readMetadata(byteBuffer: ByteBuffer,readers: Array<JpegSegmentMetadataReader>): Metadata {
        let metadata = Metadata()
        process(metadata, byteBuffer, readers)
        return metadata
    }

    public static func readMetadata(byteBuffer: ByteBuffer): Metadata {
        return readMetadata(byteBuffer, [])
    }

    public static func readMetadata(file: File,readers: Array<JpegSegmentMetadataReader>): Metadata {
        let metadata = Metadata()
        try {
            process(metadata, file, readers)
            FileSystemMetadataReader().read(file, metadata)
        }catch(e:Exception){
            throw MetadataException("metadata processing failed")
        } finally {
            file.close()
        }
        return metadata
    }

    public static func readMetadata(file: File): Metadata {
        return readMetadata(file, [])
    }

    public static func process(metadata: Metadata,byteBuffer: ByteBuffer): Unit {
        process(metadata, byteBuffer, [])
    }

    public static func process(metadata: Metadata,byteBuffer: ByteBuffer,readers: Array<JpegSegmentMetadataReader>): Unit {
        var tempreaders = readers
        if (tempreaders.size== 0){
            tempreaders = ALL_READERS
        }
        let segmentTypes: ArrayList<JpegSegmentType> = ArrayList<JpegSegmentType>()
        for (reader in tempreaders) {
            for (jpegSegmentType in reader.getSegmentTypes()) {
                segmentTypes.add(jpegSegmentType)
            }
        }
        let segmentData = JpegSegmentReader.readSegments(StreamReader(byteBuffer), segmentTypes.toArray())
        processJpegSegmentData(metadata, tempreaders, segmentData)
    }

    public static func process(metadata: Metadata,file: File,readers: Array<JpegSegmentMetadataReader>): Unit {
        var tempreaders = readers
        if (tempreaders.size== 0){
            tempreaders = ALL_READERS
        }
        let segmentTypes: ArrayList<JpegSegmentType> = ArrayList<JpegSegmentType>()
        for (reader in tempreaders) {
            for (jpegSegmentType in reader.getSegmentTypes()) {
                segmentTypes.add(jpegSegmentType)
            }
        }
        let segmentData = JpegSegmentReader.readSegments(StreamReader(file), segmentTypes.toArray())
        processJpegSegmentData(metadata, tempreaders, segmentData)
    }

    public static func processJpegSegmentData(metadata: Metadata, readers: Array<JpegSegmentMetadataReader>, segmentData: JpegSegmentData): Unit {

        var data = segmentData._segmentDataMap
        var keys = data.keys()
        for (reader in readers) {
            for (segmentType in reader.getSegmentTypes()) {
                reader.readJpegSegments(segmentData.getSegments(segmentType), metadata, segmentType)
            }
        }
    }
}
