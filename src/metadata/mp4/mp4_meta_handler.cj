/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*


public class Mp4MetaHandler <: Mp4MediaHandler<Mp4MetaDirectory> {
    public init(metadata: Metadata, context: Mp4Context) {
        super(metadata, context, this)
        this.directory = getDirectory()
    }

    protected override func getDirectory(): Mp4MetaDirectory {
        return Mp4MetaDirectory()
    }

    protected override func getMediaInformation(): String {
        return Mp4ContainerTypes.BOX_MEDIA_NULL
    }

    protected override func processSampleDescription(reader: SequentialReader): Unit { _ = reader }

    protected override func processMediaInformation(reader: SequentialReader): Unit { _ = reader }

    protected override func processTimeToSample(reader: SequentialReader, context: Mp4Context): Unit { 
        _ = reader
        _ = context
     }
}
