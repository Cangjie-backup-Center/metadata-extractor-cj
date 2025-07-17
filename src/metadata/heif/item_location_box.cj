/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 14496-12:2015 pg.77-80
 */
public class ItemLocationBox <: FullBox {
    var indexSize: Int32 = 0

    var offsetSize: Int32 = 0

    var lengthSize: Int32 = 0

    var baseOffsetSize: Int32 = 0

    var itemCount: Int64 = 0

    var itemID: Int64 = 0

    var constructionMethod: Int32 = 0

    var dataReferenceIndex: Int32 = 0

    var baseOffset: Int64 = 0

    var extentCount: Int32 = 0

    var extents: TreeSet<Extent> = TreeSet<Extent>()

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        var holder = reader.getUInt8()
        this.offsetSize = Int32((holder & 0xF0) >> 4)
        this.lengthSize = Int32(holder & 0x0F)
        holder = reader.getUInt8()
        this.baseOffsetSize = Int32((holder & 0xF0) >> 4)

        if ((version == 1) || (version == 2)) {
            this.indexSize = Int32(holder & 0x0F)
        } 

        if (version < 2) {
            this.itemCount = Int64(reader.getUInt16())
        } else if (version == 2) {
            this.itemCount = reader.getUInt32()
        }

        for (i in 0..itemCount) {
            if (version < 2) {
                this.itemID = Int64(reader.getUInt16())
            } else if (version == 2) {
                this.itemID = reader.getUInt32()               
            }
            if (version == 1 || version == 2) {
                this.constructionMethod = reader.getUInt16() & 0x000F
            }
            this.dataReferenceIndex = reader.getUInt16()
            if (baseOffsetSize == 4) {
                this.baseOffset = Int64(reader.getInt32())
            } else if (baseOffsetSize == 8) {
                this.baseOffset = reader.getInt64()
            } else {
                this.baseOffset = 0
            }

            this.extentCount = reader.getUInt16()
            var extentIndex: ?Int64 = None

            for (j in 0..extentCount) {
                if ((version == 1) || (version == 2) && (indexSize > 0)) {
                    extentIndex = getIntFromUnknownByte(indexSize, reader)
                }
                var extentOffset = getIntFromUnknownByte(offsetSize, reader)
                var extentLength = getIntFromUnknownByte(lengthSize, reader)
                if(let Some(v) <- extentOffset && let Some(t) <- extentLength){
                    extents.add(Extent(itemID, extentIndex, v + baseOffset, t))
                }
                
            }
        }
    }

    public func getIntFromUnknownByte(variable: Int32, reader: SequentialReader): ?Int64 {
        match (variable) {
            case 1 => return Int64(reader.getUInt8())
            case 2 => return Int64(reader.getUInt16())
            case 4 => return Int64(reader.getUInt32())
            case 8 => return reader.getInt64()
            case _ => return None
        }
    }

    public func getExtents() : TreeSet<Extent> {
        return this.extents;
    }
}


public class Extent <: Comparable<Extent> {
    var itemId: Int64 

    var index: ?Int64 

    var offset: Int64 

    var length: Int64 

    public init(itemId: Int64, index: ?Int64, offset: Int64, length: Int64) {
        this.itemId = itemId
        this.index = index
        this.offset = offset
        this.length = length
    }

    public func getOffset(): Int64 {
        return offset
    }

    public func getLength(): Int64 {
        return length
    }

    public func getItemId(): Int64 {
        return itemId
    }

    public func compare(extent: Extent): Ordering {
        if(offset < extent.offset) {
            return Ordering.LT
        }else if(offset == extent.offset){
            return Ordering.EQ
        }else{
            return Ordering.GT
        }

    }
}
