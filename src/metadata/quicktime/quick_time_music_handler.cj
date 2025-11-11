/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public class QuickTimeMusicHandler <: QuickTimeMediaHandler<QuickTimeMusicDirectory> {
    
    public override func getClassName(): String { return "QuickTimeMusicHandler" }
    
    public init(metadata: Metadata, context: QuickTimeContext) {
        super(metadata, context)
        this.directory = createDirectory()
        if (let Some(w) <- context.creationTime && let Some(v) <- context.modificationTime) {
            directory.setDate(QuickTimeMediaDirectory.TAG_CREATION_TIME, DateUtil.get1Jan1904EpochDate(w))
            directory.setDate(QuickTimeMediaDirectory.TAG_MODIFICATION_TIME, DateUtil.get1Jan1904EpochDate(v))
        }
        this.addDirectoryToMetadata(directory) 
    }

    protected override func createDirectory(): QuickTimeMusicDirectory {
        return QuickTimeMusicDirectory()
    }

    protected override func getMediaInformation(): ?String {
        return None
    }

    protected override func processSampleDescription(reader: SequentialReader, atom: Atom): Unit {
        let musicSampleDescriptionAtom = MusicSampleDescriptionAtom(reader, atom)
        musicSampleDescriptionAtom.addMetadata(directory)
    }

    protected override func processMediaInformation(reader: SequentialReader, atom: Atom): Unit {
        _ = reader
        _ = atom
     }

    protected override func processTimeToSample(reader: SequentialReader, atom: Atom, context: ?QuickTimeContext): Unit {
        _ = reader
        _ = atom
        _ = context
     }
}
