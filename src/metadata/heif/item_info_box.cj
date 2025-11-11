/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 14496-12:2015 pg.81-83
 */
public class ItemInfoBox <: FullBox {
    var entryCount: Int64 = 0

    var entries: Map<Int64, ItemInfoEntry> 

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        if (version == 0) {
            entryCount = Int64(reader.getUInt16())
        } else {
            entryCount = reader.getUInt32()
        }
        entries = HashMap<Int64, ItemInfoEntry>()
        for (i in 1..=Int64(entryCount)) {
            let entryBox = CustomizeBox(reader)
            let byteReader = SequentialByteArrayReader(reader.getBytes(Int32(entryBox.size -8)))
            let itemInfoEntry = ItemInfoEntry(byteReader, entryBox)
            entries.add(itemInfoEntry.itemID, itemInfoEntry)
        }
    }
    public func getEntry(id: Int64): ?ItemInfoEntry {
        return entries.get(id)
    }
    public func addMetadata(directory:HeifDirectory): Unit { _ = directory}
}


public class ItemInfoEntry <: FullBox {
    var itemID: Int64 = 0

    var itemProtectionIndex: Int64 = 0

    var itemName: String = ""

    var contentType: String = ""

    var contentEncoding: String = ""

    var extensionType: String = ""

    var itemType: String = ""

    var itemUriType: String = ""

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        let headerLength = 8
        if ((version == 0) || (version == 1)) {
            itemID = Int64(reader.getUInt16())
            itemProtectionIndex = Int64(reader.getUInt16())
            itemName = reader.getNullTerminatedString(Int32(box.size - reader.getPosition() - headerLength), Charsets.UTF8,true)
            contentType = reader.getNullTerminatedString(Int32(box.size - reader.getPosition() - headerLength), Charsets.UTF8,true)
            if (Int32(box.size - reader.getPosition() - headerLength) > 0) {
                extensionType = reader.getNullTerminatedString(Int32(box.size - reader.getPosition() - headerLength), Charsets.UTF8,true)
            }
        }
        if (version == 1) {
            if (Int64(box.size) - 28 >= 4) {
                contentEncoding = reader.getString(4)
            }
        }
        if (version >= 2) {
            if (version == 2) {
                itemID = Int64(reader.getUInt16())
            } else {
                if (version == 3) {
                    itemID = reader.getUInt32()
                }
            }
            itemProtectionIndex = Int64(reader.getUInt16())
            itemType = reader.getString(4)
            itemName = reader.getNullTerminatedString(Int32(box.size - reader.getPosition() - headerLength), Charsets.UTF8,true)
            if (itemType == "mime") {
                contentType = reader.getNullTerminatedString(Int32(box.size - reader.getPosition() - headerLength), Charsets.UTF8,true)
                if (Int32(box.size - reader.getPosition() - headerLength) > 0) {
                    contentEncoding = reader.getNullTerminatedString(Int32(box.size - reader.getPosition() - headerLength), Charsets.UTF8,true)
                }
            } else {
                if (itemType == "uri ") {
                    itemUriType = reader.getString(Int32(box.size - reader.getPosition() - headerLength))
                }
            }
        }
    }

    public func getItemType(): String {
        return itemType
    }
}
