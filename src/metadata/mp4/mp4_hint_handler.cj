/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*


public class Mp4HintHandler <: Mp4MediaHandler<Mp4HintDirectory> {
    public init(metadata: Metadata, context: Mp4Context) {
        super(metadata, context, this)
        this.directory = getDirectory()
    }

    protected override func getDirectory(): Mp4HintDirectory {
        return Mp4HintDirectory()
    }

    protected override func getMediaInformation(): String {
        return Mp4BoxTypes.BOX_HINT_MEDIA_INFO
    }

    protected override func processSampleDescription(reader: SequentialReader): Unit { _ = reader}

    protected override func processMediaInformation(reader: SequentialReader): Unit {
        reader.skip(4)
        let maxPduSize:Int32 = reader.getUInt16()
        let avgPduSize:Int32 = reader.getUInt16()
        let maxBitrate:Int64 = reader.getUInt32()
        let avgBitrate:Int64 = reader.getUInt32()
        directory.setInt(Mp4HintDirectory.TAG_MAX_PDU_SIZE, maxPduSize)
        directory.setInt(Mp4HintDirectory.TAG_AVERAGE_PDU_SIZE, avgPduSize)
        directory.setLong(Mp4HintDirectory.TAG_MAX_BITRATE, maxBitrate)
        directory.setLong(Mp4HintDirectory.TAG_AVERAGE_BITRATE, avgBitrate)
    }

    protected override func processTimeToSample(reader: SequentialReader, context: Mp4Context): Unit { 
        _ = reader 
        _ = context
    }
}
