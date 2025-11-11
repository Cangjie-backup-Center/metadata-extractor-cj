/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.lang.*
import metadata_extractor4cj.metadata.*

public class JpegDhtReader <: JpegSegmentMetadataReader {

    public func getSegmentTypes(): Iterable<JpegSegmentType> {

        return [JpegSegmentType.DHT]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        if (segmentType.toString() != JpegSegmentType.DHT.toString()) {
            return; // 非目标类型，直接返回，不处理
        } 
        for (segmentBytes in segments) {
            extract(SequentialByteArrayReader(segmentBytes,0), metadata)
        }
    }

    /**
     * Performs the DHT tables extraction, adding found tables to the specified
     * instance of {@link Metadata}.
     */
    public func extract(reader: SequentialReader, metadata: Metadata): Unit {
        var dir = metadata.getFirstDirectoryOfType("HuffmanTablesDirectory")
        if (dir.isNone()) {
            dir = HuffmanTablesDirectory()
            metadata.addDirectory(dir)
        }
        let directory = (dir.getOrThrow() as HuffmanTablesDirectory).getOrThrow()
        try {
            while (reader.available() > 0) {
                let header = reader.getInt8()
                let tableClass = HuffmanTableClass.typeOf((Int32(header & 0xF0) >> 4))
                let tableDestinationId = Int32(header & 0xF)
                let lBytes = getBytes(reader, 16)
                var vCount:Int32 = 0
                for (b in lBytes) {
                    vCount += (Int32(b & 0xFF))
                }
                let vBytes = getBytes(reader, vCount)
                directory.getTables().add(HuffmanTable(tableClass, tableDestinationId, lBytes, vBytes))
            }
        } catch (me: Exception) {
            directory.addError(me.message)
        }
        directory.setInt(HuffmanTablesDirectory.TAG_NUMBER_OF_TABLES, Int32(directory.getTables().size))
    }

    private func getBytes(reader: SequentialReader, count: Int32): Array<UInt8> {
        var bytes:Array<UInt8> = Array<UInt8>(Int64(count)) { _ => 0 }
        for (i in 0..Int64(count)) {
            let b:UInt8 = reader.getByte()
            if ((Int64(b) & 0xFF) == 0xFF) {
                let stuffing = reader.getByte()
                if (Int64(stuffing) != 0x00) {
                    throw Exception("Marker found inside DHT segment")
                }
            }
            bytes[i] = b
        }
        return bytes
    }
}
