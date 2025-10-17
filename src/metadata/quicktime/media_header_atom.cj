/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class MediaHeaderAtom <: FullAtom {
    public init(reader: SequentialReader, atom: Atom, context: QuickTimeContext) {
        super(reader, atom)
        context.creationTime = reader.getUInt32()
        context.modificationTime = reader.getUInt32()
        context.timeScale = reader.getUInt32()
        context.duration = reader.getUInt32()
        let language = reader.getUInt16()
        let quality = reader.getUInt16()
    }
}
