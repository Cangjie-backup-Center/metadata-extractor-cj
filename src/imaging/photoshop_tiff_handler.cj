/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


/**
 * @author Payton Garland
 */
public class PhotoshopTiffHandler <: ExifTiffHandler {
    private static let TAG_PAGE_MAKER_EXTENSION = 0x014A

    private static let TAG_JPEG_TABLES = 0X01B5

    private static let TAG_XMP = 0x02BC

    private static let TAG_FILE_INFORMATION = 0x83BB

    private static let TAG_PHOTOSHOP_IMAGE_RESOURCES = 0x8649

    private static let TAG_EXIF_IFD_POINTER = 0x8769

    private static let TAG_ICC_PROFILES = 0x8773

    private static let TAG_EXIF_GPS = 0x8825

    private static let TAG_T_IMAGE_SOURCE_DATA = 0x935C

    private static let TAG_T_ANNOTATIONS = 0xC44F

    public init(metadata: Metadata, parentDirectory: ?Directory) {
        super(metadata, parentDirectory, 0)
    }

    public func customProcessTag(tagOffset: Int32, processedIfdOffsets: Set<Int32>, tiffHeaderOffset: Int32, reader: RandomAccessReader, tagId: Int32, byteCount: Int32): ?Bool {
        match (tagId) {
            case 0x8649 => PhotoshopReader().extract(SequentialByteArrayReader(reader.getBytes(tagOffset,byteCount)), Int64(byteCount), _metadata)
            case 0x8773 => IccReader().extract(ByteArrayReader(reader.getBytes(tagOffset,byteCount)), _metadata)
            case 0x02BC => ()//XmpReader().extract(reader.getBytes(tagOffset, byteCount), _metadata)
            case _ => return super.customProcessTag(tagOffset, processedIfdOffsets, tiffHeaderOffset, reader, tagId, byteCount)
        }
        return true
    }
}
