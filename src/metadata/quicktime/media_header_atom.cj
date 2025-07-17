/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap2/qtff2.html#//apple_ref/doc/uid/TP40000939-CH204-SW34
 *
 */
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
