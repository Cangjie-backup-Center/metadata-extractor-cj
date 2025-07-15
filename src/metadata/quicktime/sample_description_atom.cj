/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public abstract class SampleDescriptionAtom<T> <: FullAtom where T <: SampleDescription {
    protected var numberOfEntries: Int64 = 0

    protected var sampleDescriptions: ArrayList<T> = unsafe { zeroValue<ArrayList<T>>() }

    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        numberOfEntries = reader.getUInt32()
    }

    public func addSampleDescription(t:T): Unit {
        if (Int32(numberOfEntries) <= Int32.Max) {
            sampleDescriptions = ArrayList<T>(numberOfEntries)
            for (i in 0..numberOfEntries) {
                sampleDescriptions.add(t)
            }
        } else {
            numberOfEntries = 0
            sampleDescriptions = ArrayList<T>()
        }
    }

    public func getSampleDescription(reader: SequentialReader): T
}