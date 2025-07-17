/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap2/qtff2.html#//apple_ref/doc/uid/TP40000939-CH204-25638
 *
 * @author Payton Garland
 */
public class VideoInformationMediaHeaderAtom <: FullAtom {
    var graphicsMode: Int32 = 0

    var opcolor: Array<Int32>

    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        graphicsMode = reader.getUInt16()
        opcolor = [reader.getUInt16(), reader.getUInt16(), reader.getUInt16()]
    }

    public func addMetadata(directory: QuickTimeVideoDirectory): Unit {
        directory.setIntArray(QuickTimeVideoDirectory.TAG_OPCOLOR, opcolor)
        directory.setInt(QuickTimeVideoDirectory.TAG_GRAPHICS_MODE, graphicsMode)
    }
}
