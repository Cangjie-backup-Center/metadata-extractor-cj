/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*

public abstract class Mp4MediaHandler<T> <: Mp4Handler<T> where T <: Mp4MediaDirectory {
    public init(metadata: Metadata, context: Mp4Context,mp4Handler:Mp4Handler<T>) {
        super(metadata)
        mp4Handler.addDirectoryToMetadata(mp4Handler.getDirectory())
        if (let Some(v) <- context.creationTime) {
            directory.setDate(Mp4MediaDirectory.TAG_CREATION_TIME_MEDIA, DateUtil.get1Jan1904EpochDate(v))
        }
        if (let Some(v) <- context.modificationTime) {
            directory.setDate(Mp4MediaDirectory.TAG_MODIFICATION_TIME_MEDIA, DateUtil.get1Jan1904EpochDate(v))
        }
        if (let Some(v) <- context.language) {
            directory.setString(Mp4MediaDirectory.TAG_LANGUAGE_CODE_MEDIA, v)
        }
    }

    public override func shouldAcceptBox(Type: String): Bool {
        return Type == getMediaInformation() || Type == Mp4BoxTypes.BOX_SAMPLE_DESCRIPTION || Type == Mp4BoxTypes.BOX_TIME_TO_SAMPLE
    }

    public override func shouldAcceptContainer(Type: String): Bool {
        return Type == Mp4ContainerTypes.BOX_SAMPLE_TABLE || Type == Mp4ContainerTypes.BOX_MEDIA_INFORMATION
    }

    public override func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler {
        if (let Some(v) <- payload) {
            let reader: SequentialReader = SequentialByteArrayReader(v)
            if (Type == getMediaInformation()) {
                processMediaInformation(reader)
            } else if (Type == Mp4BoxTypes.BOX_SAMPLE_DESCRIPTION) {
                processSampleDescription(reader)
            } else if (Type == Mp4BoxTypes.BOX_TIME_TO_SAMPLE) {
                processTimeToSample(reader, context)
            }
        }
        return this
    }

    protected open func getMediaInformation(): String

    protected open  func processSampleDescription(reader: SequentialReader): Unit

    protected open  func processMediaInformation(reader: SequentialReader): Unit

    protected open  func processTimeToSample(reader: SequentialReader, context: Mp4Context): Unit
}
