/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap2/qtff2.html#//apple_ref/doc/uid/TP40000939-CH204-BBCGFJII
 *
 * @author Payton Garland
 */
public class TimeToSampleAtom <: FullAtom {
    private let entries: ArrayList<TimeToSampleAtom_Entry>

    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        let numberOfEntries = reader.getUInt32()
        if (Int32(numberOfEntries) < Int32.Max) {
            entries = ArrayList<TimeToSampleAtom_Entry>(numberOfEntries)
            for (i in 0..numberOfEntries) {
                entries.add(TimeToSampleAtom_Entry(reader))
            }
        } else {
            entries = ArrayList<TimeToSampleAtom_Entry>()
        }
    }

    public func addMetadata(directory: QuickTimeVideoDirectory, context: QuickTimeContext): Unit {
        if (let Some(v) <- context.timeScale && entries.size > 0) {
            let frameRate = Float32(v/entries[0].sampleDuration)
            directory.setFloat(QuickTimeVideoDirectory.TAG_FRAME_RATE, frameRate)
        }
    }
}

 
public class TimeToSampleAtom_Entry {
    var sampleCount: Int64 = 0

    var sampleDuration: Int64 = 0

    public init(reader: SequentialReader) {
        sampleCount = reader.getUInt32()
        sampleDuration = reader.getUInt32()
    }
}
