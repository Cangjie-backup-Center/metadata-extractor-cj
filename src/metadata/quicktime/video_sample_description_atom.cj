/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap3/qtff3.html#//apple_ref/doc/uid/TP40000939-CH205-BBCGICBJ
 *
 * @author Payton Garland
 */
public class VideoSampleDescriptionAtom <: SampleDescriptionAtom<VideoSampleDescriptionAtom_VideoSampleDescription> {
    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        this.addSampleDescription(getSampleDescription(reader))
    }

    public override func getSampleDescription(reader: SequentialReader): VideoSampleDescriptionAtom_VideoSampleDescription {
        return VideoSampleDescriptionAtom_VideoSampleDescription(reader)
    }

    public func addMetadata(directory: QuickTimeVideoDirectory): Unit {
        if (sampleDescriptions.size == 0) {
            return
        }
        let sampleDescription = sampleDescriptions[0]
        QuickTimeDictionary.setLookup(QuickTimeVideoDirectory.TAG_VENDOR, sampleDescription.vendor, directory)
        QuickTimeDictionary.setLookup(QuickTimeVideoDirectory.TAG_COMPRESSION_TYPE, sampleDescription.dataFormat, directory)
        directory.setLong(QuickTimeVideoDirectory.TAG_TEMPORAL_QUALITY, sampleDescription.temporalQuality)
        directory.setLong(QuickTimeVideoDirectory.TAG_SPATIAL_QUALITY, sampleDescription.spatialQuality)
        directory.setInt(QuickTimeVideoDirectory.TAG_WIDTH, sampleDescription.width)
        directory.setInt(QuickTimeVideoDirectory.TAG_HEIGHT, sampleDescription.height)
        let compressorName = sampleDescription.compressorName.trimStart([r'\u{0005}']).trimEnd([r'\u{0000}'])
        if (!compressorName.isEmpty()) {
            directory.setString(QuickTimeVideoDirectory.TAG_COMPRESSOR_NAME, compressorName)
        }
        directory.setInt(QuickTimeVideoDirectory.TAG_DEPTH, sampleDescription.depth)
        directory.setInt(QuickTimeVideoDirectory.TAG_COLOR_TABLE, sampleDescription.colorTableID)
        let horizontalInteger = Float64((sampleDescription.horizontalResolution & 0xFFFF0000) >> 16)
        let horizontalFraction = (Float64(sampleDescription.horizontalResolution & 0xFFFF)) / Float64(pow(2.0, 4))
        directory.setDouble(QuickTimeVideoDirectory.TAG_HORIZONTAL_RESOLUTION, horizontalInteger + horizontalFraction)
        let verticalInteger = Float64((sampleDescription.verticalResolution & 0xFFFF0000) >> 16)
        let verticalFraction = (Float64(sampleDescription.verticalResolution & 0xFFFF)) / Float64(pow(2.0, 4))
        directory.setDouble(QuickTimeVideoDirectory.TAG_VERTICAL_RESOLUTION, verticalInteger + verticalFraction)
    }
}


public class VideoSampleDescriptionAtom_VideoSampleDescription <: SampleDescription {
    var version: Int32 = 0

    var revisionLevel: Int32 = 0

    var vendor: String

    var temporalQuality: Int64 = 0

    var spatialQuality: Int64 = 0

    var width: Int32 = 0

    var height: Int32 = 0

    var horizontalResolution: Int64 = 0

    var verticalResolution: Int64 = 0

    var dataSize: Int64 = 0

    var frameCount: Int32 = 0

    var compressorName: String

    var depth: Int32 = 0

    var colorTableID: Int32 = 0

    public init(reader: SequentialReader) {
        super(reader)
        version = reader.getUInt16()
        revisionLevel = reader.getUInt16()
        vendor = reader.getString(4)
        temporalQuality = reader.getUInt32()
        spatialQuality = reader.getUInt32()
        width = reader.getUInt16()
        height = reader.getUInt16()
        horizontalResolution = reader.getUInt32()
        verticalResolution = reader.getUInt32()
        dataSize = reader.getUInt32()
        frameCount = reader.getUInt16()
        compressorName = reader.getString(32)
        depth = reader.getUInt16()
        colorTableID = Int32(reader.getInt16())
    }
}
