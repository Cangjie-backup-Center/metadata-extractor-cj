/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*

public abstract class Mp4MediaHandler<T> <: Mp4Handler<T> where T <: Mp4MediaDirectory {
    public init(metadata: Metadata, context: Mp4Context,mp4Handler:Mp4Handler<T>) {
        super(metadata)
        var directory = mp4Handler.getDirectory()
        if (let Some(v) <- context.creationTime) {
            directory.setDate(Mp4MediaDirectory.TAG_CREATION_TIME_MEDIA, DateUtil.get1Jan1904EpochDate(v))
        }
        if (let Some(v) <- context.modificationTime) {
            directory.setDate(Mp4MediaDirectory.TAG_MODIFICATION_TIME_MEDIA, DateUtil.get1Jan1904EpochDate(v))
        }
        if (let Some(v) <- context.language) {
            directory.setString(Mp4MediaDirectory.TAG_LANGUAGE_CODE_MEDIA, v)
        }
        mp4Handler.addDirectoryToMetadata(directory)
    }

    public override func shouldAcceptBox(typeId: String): Bool {
        return typeId == getMediaInformation() || typeId == Mp4BoxTypes.BOX_SAMPLE_DESCRIPTION || typeId == Mp4BoxTypes.BOX_TIME_TO_SAMPLE
    }

    public override func shouldAcceptContainer(Type: String): Bool {
        return Type == Mp4ContainerTypes.BOX_SAMPLE_TABLE || Type == Mp4ContainerTypes.BOX_MEDIA_INFORMATION
    }

    public override func processBox(typeId: String, payload: ?Array<UInt8>, boxSize: Int64, context: ?Mp4Context): IMp4Handler {
        _ = boxSize
        if (let Some(v) <- payload && let Some(w) <- context) {
            let reader: SequentialReader = SequentialByteArrayReader(v)
            if (typeId == getMediaInformation()) {
                processMediaInformation(reader)
            } else if (typeId == Mp4BoxTypes.BOX_SAMPLE_DESCRIPTION) {
                processSampleDescription(reader)
            } else if (typeId == Mp4BoxTypes.BOX_TIME_TO_SAMPLE) {
                processTimeToSample(reader, w)
            }
        }
        return this
    }

    protected open func getMediaInformation(): String

    protected open  func processSampleDescription(reader: SequentialReader): Unit

    protected open  func processMediaInformation(reader: SequentialReader): Unit

    protected open  func processTimeToSample(reader: SequentialReader, context: Mp4Context): Unit
}
