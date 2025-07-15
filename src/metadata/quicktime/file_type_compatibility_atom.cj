/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap1/qtff1.html#//apple_ref/doc/uid/TP40000939-CH203-CJBCBIFF
 *
 */
public class FileTypeCompatibilityAtom <: Atom {
    var majorBrand: String

    var minorVersion: Int64 = 0

    var compatibleBrands: ArrayList<String>

    public init(reader: SequentialReader, atom: Atom) {
        super(atom)
        majorBrand = reader.getString(4)
        minorVersion = reader.getUInt32()
        compatibleBrands = ArrayList<String>((size / 16) >> 2)
        var i = 16
        while (i < size) {
            compatibleBrands.add(reader.getString(4))
            i = i + 4
        }
    }

    public func addMetadata(directory: QuickTimeDirectory): Unit {
        directory.setString(QuickTimeDirectory.TAG_MAJOR_BRAND, majorBrand)
        directory.setLong(QuickTimeDirectory.TAG_MINOR_VERSION, minorVersion)
        directory.setStringArray(QuickTimeDirectory.TAG_COMPATIBLE_BRANDS, compatibleBrands.toArray())
    }
}
