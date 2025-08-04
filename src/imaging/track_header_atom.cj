/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


/**
 * Extracts rotation information only
 *
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap2/qtff2.html#//apple_ref/doc/uid/TP40000939-CH204-SW34
 *
 * @author Ferenc Balogh
 */
public class TrackHeaderAtom <: FullAtom {
    var matrix: Array<Int32> = Array<Int32>(9) { _ => 0 }

    var width: Int64 = 0

    var height: Int64 = 0

    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        if (version == 1) {
            reader.skip(48)
        } else {
            reader.skip(36)
        }
        for (i in 0..9) {
            matrix[i] = reader.getInt32()
        }
        width = Int64(reader.getInt32())
        height = Int64(reader.getInt32())
    }

    public func addMetadata(directory: QuickTimeDirectory): Unit {
        if (width != 0 && height != 0 && directory.getDoubleObject(Mp4Directory.TAG_ROTATION).isNone()){
            let x = Float64(matrix[1] + matrix[4])
            let y = Float64(matrix[0] + matrix[3])
            let theta = atan(y / x)
            let degree = (theta * 180.0)/ Float64.getPI() - 45.0
            directory.setDouble(QuickTimeDirectory.TAG_ROTATION, degree)
        }
    }
}
