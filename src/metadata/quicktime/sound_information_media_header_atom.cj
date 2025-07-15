/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap2/qtff2.html#//apple_ref/doc/uid/TP40000939-CH204-25647
 *
 * @author Payton Garland
 */
public class SoundInformationMediaHeaderAtom <: FullAtom {
    var balance: Int32 = 0

    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        balance = Int32(reader.getInt16())
        reader.skip(2)
    }

    public func addMetadata(directory: QuickTimeSoundDirectory): Unit {
        let integerPortion = Float64(Int64(balance) & 0xFFFF0000)
        let fractionPortion = Float64((balance & 0x0000FFFF)) / pow(2.0, 4)
        directory.setDouble(QuickTimeSoundDirectory.TAG_SOUND_BALANCE, integerPortion + fractionPortion)
    }
}
