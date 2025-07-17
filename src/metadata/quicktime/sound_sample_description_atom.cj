/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap3/qtff3.html#//apple_ref/doc/uid/TP40000939-CH205-BBCGGHJH
 *
 * @author Payton Garland
 */
public class SoundSampleDescriptionAtom <: SampleDescriptionAtom<SoundSampleDescriptionAtom_SoundSampleDescription> {
    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        this.addSampleDescription(getSampleDescription(reader))
    }

    public override func getSampleDescription(reader: SequentialReader): SoundSampleDescriptionAtom_SoundSampleDescription {
        return SoundSampleDescriptionAtom_SoundSampleDescription(reader)
    }

    public func addMetadata(directory: QuickTimeSoundDirectory): Unit {
        if (sampleDescriptions.size > 0) {
            let description = sampleDescriptions[0]
            QuickTimeDictionary.setLookup(QuickTimeSoundDirectory.TAG_AUDIO_FORMAT, description.dataFormat, directory)
            directory.setInt(QuickTimeSoundDirectory.TAG_NUMBER_OF_CHANNELS, description.numberOfChannels)
            directory.setInt(QuickTimeSoundDirectory.TAG_AUDIO_SAMPLE_SIZE, description.sampleSize)
        }
    }
}


public class SoundSampleDescriptionAtom_SoundSampleDescription <: SampleDescription {
    var version: Int32 = 0

    var revisionLevel: Int32 = 0

    var vendor: Int32 = 0

    var numberOfChannels: Int32 = 0

    var sampleSize: Int32 = 0

    var compressionID: Int32 = 0

    var packetSize: Int32 = 0

    var sampleRate: Int64 = 0

    public init(reader: SequentialReader) {
        super(reader)
        version = reader.getUInt16()
        revisionLevel = reader.getUInt16()
        vendor = reader.getInt32()
        numberOfChannels = reader.getUInt16()
        sampleSize = reader.getUInt16()
        compressionID = reader.getUInt16()
        packetSize = reader.getUInt16()
        sampleRate = reader.getUInt32()
    }
}
