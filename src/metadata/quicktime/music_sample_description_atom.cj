/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap3/qtff3.html#//apple_ref/doc/uid/TP40000939-CH205-57445
 *
 * @author Payton Garland
 */
public class MusicSampleDescriptionAtom <: SampleDescriptionAtom<MusicSampleDescriptionAtom_MusicSampleDescription> {
    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        this.addSampleDescription(getSampleDescription(reader))
    }

    public override func getSampleDescription(reader: SequentialReader): MusicSampleDescriptionAtom_MusicSampleDescription {
        return MusicSampleDescriptionAtom_MusicSampleDescription(reader)
    }

    public func addMetadata(directory: QuickTimeMusicDirectory): Unit { }
}


public class MusicSampleDescriptionAtom_MusicSampleDescription <: SampleDescription {
    var flags: Int64 = 0

    public init(reader: SequentialReader) {
        super(reader)
        flags = reader.getUInt32()
    }
}
