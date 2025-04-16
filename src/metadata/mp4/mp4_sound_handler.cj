/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*
import std.math.*


public class Mp4SoundHandler <: Mp4MediaHandler<Mp4SoundDirectory> {
    public init(metadata: Metadata, context: Mp4Context) {
        super(metadata, context, this)
    }

    protected override func getDirectory(): Mp4SoundDirectory {
        return Mp4SoundDirectory()
    }

    protected override func getMediaInformation(): String {
        return Mp4BoxTypes.BOX_SOUND_MEDIA_INFO
    }

    public override func processSampleDescription(reader: SequentialReader): Unit {
        reader.skip(4)
        let numberOfEntries = reader.getUInt32()
        let sampleDescriptionSize = reader.getUInt32()
        let format = reader.getString(4)
        reader.skip(6)
        let dataReferenceIndex = reader.getUInt16()
        reader.skip(8)
        let channelCount = reader.getUInt16()
        let sampleSize = reader.getInt16()
        reader.skip(2)
        reader.skip(2)
        let sampleRate = reader.getUInt32()
        Mp4Dictionary.setLookup(Mp4SoundDirectory.TAG_AUDIO_FORMAT, format, directory)
        directory.setInt(Mp4SoundDirectory.TAG_NUMBER_OF_CHANNELS, channelCount)
        directory.setInt(Mp4SoundDirectory.TAG_AUDIO_SAMPLE_SIZE, Int32(sampleSize))
    }

    public override func processMediaInformation(reader: SequentialReader): Unit {
        reader.skip(4)
        let balance = reader.getInt16()
        reader.skip(2)
        let integer = Float64(Int64(balance) & -65536)
        let fraction = (Float64(Int64(balance) & 0x0000FFFF)) / Float64(pow(2.0, 4))
        directory.setDouble(Mp4SoundDirectory.TAG_SOUND_BALANCE, integer + fraction)
    }

    protected override func processTimeToSample(reader: SequentialReader, context: Mp4Context): Unit {
        reader.skip(4)
        let entryCount = reader.getUInt32()
        reader.skip(entryCount * 8)
        if (let Some(v) <- context.timeScale) {
            directory.setDouble(Mp4SoundDirectory.TAG_AUDIO_SAMPLE_RATE, Float64(v))
        }
    }
}
