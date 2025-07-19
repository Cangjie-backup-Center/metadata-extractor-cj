/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 14496-12:2015 pg.8
 */
public class FileTypeBox <: CustomizeBox {
    var majorBrand: String

    var minorVersion: Int64 = 0

    var compatibleBrands: ArrayList<String>

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(box)
        majorBrand = reader.getString(4)
        minorVersion = reader.getUInt32()
        compatibleBrands = ArrayList<String>()
        var i = 16
        while (i < size) {
            compatibleBrands.add(reader.getString(4))
            i = i + 4
        }
    }

    public func addMetadata(directory: HeifDirectory): Unit {
        directory.setString(HeifDirectory.TAG_MAJOR_BRAND, majorBrand)
        directory.setLong(HeifDirectory.TAG_MINOR_VERSION, minorVersion)
        directory.setStringArray(HeifDirectory.TAG_COMPATIBLE_BRANDS, compatibleBrands.toArray())
    }

    public func getCompatibleBrands(): ArrayList<String> {
        return compatibleBrands
    }
}
