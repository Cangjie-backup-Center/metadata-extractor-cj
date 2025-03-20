/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.metadata.*

public class HuffmanTablesDescriptor <: TagDescriptor<HuffmanTablesDirectory> {
    public init(directory: HuffmanTablesDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): String {
        match (tagType) {
            case 1 => return getNumberOfTablesDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getNumberOfTablesDescription(): String {
        let value = _directory.getInteger(HuffmanTablesDirectory.TAG_NUMBER_OF_TABLES)
        if (Some(value).isNone()) {
            return ""
        }
        var humff = " Huffman table"
        if(value > 1){
            humff = " Huffman tables"
        }

        return value.toString() + humff
    }
}
