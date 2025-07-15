/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

/**
 *
 * @author PerB
 */
public class CanonThumbnailAtom <: Atom {
    private var dateTime: ?String = ""

    public init(reader: SequentialReader) {
        super(reader)
        readCNDA(reader)
    }

    /**
     * Canon Data Block (Exif/TIFF ThumbnailImage)
     */
    private func readCNDA(reader: SequentialReader): Unit {
        if (this.Type == "CNDA") {
            if (Int32(this.size) > Int32.Max || this.size <= 0) {
                return
            }
            let exifReader = ExifReader()
            var exifStream: ByteBuffer = ByteBuffer()
            exifStream.read(reader.getBytes(Int32(this.size)))
            let segmentTypes: ArrayList<JpegSegmentType> = ArrayList<JpegSegmentType>()
            for (Type in exifReader.getSegmentTypes()) {
                segmentTypes.add(Type)
            }
            let segmentData: JpegSegmentData
            try {
                segmentData = JpegSegmentReader.readSegments(StreamReader(exifStream), segmentTypes)
            } catch (e: JpegProcessingException) {
                return
            }
            let metadata = Metadata()
            for (segmentType in exifReader.getSegmentTypes()) {
                exifReader.readJpegSegments(segmentData.getSegments(segmentType), metadata, segmentType)
            }
            if (let Some(directory) <- metadata.getFirstDirectoryOfType("ExifIFD0Directory")) {
                for (tag in directory.getTags()) {
                    if (tag.getTagType() == ExifDirectoryBase.TAG_DATETIME) {
                        dateTime = tag.getDescription()
                    }
                }
            }
        }
    }

    public func addMetadata(directory: QuickTimeDirectory): Unit {
        if (let Some(v) <- dateTime) {
            directory.setString(QuickTimeDirectory.TAG_CANON_THUMBNAIL_DT, v)
        }
    }
}
