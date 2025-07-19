/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 23008-12:2017 pg.14
 */
public class AuxiliaryTypeProperty <: FullBox {
    var auxType: String = ""

    var auxSubtype: Array<Int32> = []

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        auxType = getZeroTerminatedString(Int32(box.size - 12), reader)
    }

    private func getZeroTerminatedString(maxLengthBytes: Int32, reader: SequentialReader): String {
        var runeArrays:ArrayList<UInt8> = ArrayList<UInt8>()
        for (i in 0..maxLengthBytes) {
            var b:UInt8 = reader.getByte()
            if(b == 0){
                break
            }
            runeArrays.add(b)
        }
        return String.fromUtf8(runeArrays.toArray())
    }
}
