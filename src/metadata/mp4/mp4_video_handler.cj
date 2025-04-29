/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*
import std.math.*


public class Mp4VideoHandler <: Mp4MediaHandler<Mp4VideoDirectory> {
    public init(metadata: Metadata, context: Mp4Context) {
        super(metadata, context, this)
    }

    protected override func getMediaInformation(): String {
        return Mp4BoxTypes.BOX_VIDEO_MEDIA_INFO
    }

    protected override func getDirectory(): Mp4VideoDirectory {
        return Mp4VideoDirectory()
    }

    public override func processSampleDescription(reader: SequentialReader): Unit {
        reader.skip(4)
        let numberOfEntries = reader.getUInt32()
        let sampleDescriptionSize = reader.getUInt32()
        let format = reader.getString(4)
        reader.skip(6)
        let dataReferenceIndex = reader.getUInt16()
        let version = reader.getInt16()
        let revisionLevel = reader.getInt16()
        let vendor = reader.getString(4)
        let temporalQuality = reader.getInt32()
        let spatialQuality = reader.getInt32()
        let width = reader.getUInt16()
        let height = reader.getUInt16()
        let horizresolution = reader.getUInt32()
        let vertresolution = reader.getUInt32()
        reader.skip(4)
        let frameCount = reader.getUInt16()
        let compressorname = reader.getString(32)
        let depth = reader.getUInt16()
        reader.skip(2)
        Mp4Dictionary.setLookup(Mp4VideoDirectory.TAG_COMPRESSION_TYPE, format, directory)
        directory.setInt(Mp4VideoDirectory.TAG_WIDTH, width)
        directory.setInt(Mp4VideoDirectory.TAG_HEIGHT, height)
        let compressorNameRemoveSpace = compressorname.replace(r'\0'.toString(), "")
        if (!compressorNameRemoveSpace.isAsciiBlank()) {
            directory.setString(Mp4VideoDirectory.TAG_COMPRESSOR_NAME, compressorNameRemoveSpace)
        }
        directory.setInt(Mp4VideoDirectory.TAG_DEPTH, depth)
        let horizontalInteger = Float64((horizresolution & 0xFFFF0000) >> 16)
        let horizontalFraction = (Float64(horizresolution & 0xFFFF)) / pow(2.0, 4)
        directory.setDouble(Mp4VideoDirectory.TAG_HORIZONTAL_RESOLUTION, horizontalInteger + horizontalFraction)
        let verticalInteger = Float64((vertresolution & 0xFFFF0000) >> 16)
        let verticalFraction = (Float64(vertresolution & 0xFFFF)) / pow(2.0, 4)
        directory.setDouble(Mp4VideoDirectory.TAG_VERTICAL_RESOLUTION, verticalInteger + verticalFraction)
    }

    public override func processMediaInformation(reader: SequentialReader): Unit {
        reader.skip(4)
        let graphicsMode = reader.getUInt16()
        let opcolor = [reader.getUInt16(), reader.getUInt16(), reader.getUInt16()]
        directory.setIntArray(Mp4VideoDirectory.TAG_OPCOLOR, opcolor)
        directory.setInt(Mp4VideoDirectory.TAG_GRAPHICS_MODE, graphicsMode)
    }

    public override func processTimeToSample(reader: SequentialReader, context: Mp4Context): Unit {
        reader.skip(4)
        let entryCount = reader.getUInt32()
        var sampleCount:Float32 = 0.0
        for (i in 0..Int64(entryCount)) {
            sampleCount += Float32(reader.getUInt32())
            reader.skip(4)
        }
        if (let Some(v) <- context.timeScale && let Some(t) <-  context.duration) {
            let frameRate = Float32(v) / (Float32(t) / sampleCount)
            directory.setFloat(Mp4VideoDirectory.TAG_FRAME_RATE, frameRate)
        }
    }
}
