/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap3/qtff3.html#//apple_ref/doc/uid/TP40000939-CH205-57409
 *
 * @author Payton Garland
 */
public class TimecodeSampleDescriptionAtom <: SampleDescriptionAtom<TimecodeSampleDescriptionAtom_TimecodeSampleDescription> {
    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        this.addSampleDescription(getSampleDescription(reader))
    }

    public override func getSampleDescription(reader: SequentialReader): TimecodeSampleDescriptionAtom_TimecodeSampleDescription {
        return TimecodeSampleDescriptionAtom_TimecodeSampleDescription(reader)
    }

    public func addMetadata(directory: QuickTimeTimecodeDirectory): Unit {
        if (Int64(sampleDescriptions.size) > 0) {
            let description = sampleDescriptions[0]
            directory.setBoolean(QuickTimeTimecodeDirectory.TAG_DROP_FRAME, (description.flags & 0x0001) == 0x0001)
            directory.setBoolean(QuickTimeTimecodeDirectory.TAG_24_HOUR_MAX, (description.flags & 0x0002) == 0x0002)
            directory.setBoolean(QuickTimeTimecodeDirectory.TAG_NEGATIVE_TIMES_OK, (description.flags & 0x0004) == 0x0004)
            directory.setBoolean(QuickTimeTimecodeDirectory.TAG_COUNTER, (description.flags & 0x0008) == 0x0008)
        }
    }
}


public class TimecodeSampleDescriptionAtom_TimecodeSampleDescription <: SampleDescription {
    var flags: Int32 = 0

    var timeScale: Int32 = 0

    var frameDuration: Int32 = 0

    var numberOfFrames: Int32 = 0

    public init(reader: SequentialReader) {
        super(reader)
        reader.skip(4)
        flags = reader.getInt32()
        timeScale = reader.getInt32()
        frameDuration = reader.getInt32()
        numberOfFrames = Int32(reader.getInt8())
        reader.skip(1)
    }
}
