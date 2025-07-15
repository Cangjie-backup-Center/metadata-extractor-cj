/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * @author Payton Garland
 */
public class QuickTimeVideoHandler <: QuickTimeMediaHandler<QuickTimeVideoDirectory> {
    
    public override func getClassName(): String { return "QuickTimeVideoHandler" }
    
    public init(metadata: Metadata, context: QuickTimeContext) {
        super(metadata, context)
        this.directory = createDirectory()
        if (let Some(w) <- context.creationTime && let Some(v) <- context.modificationTime) {
            directory.setDate(QuickTimeMediaDirectory.TAG_CREATION_TIME, DateUtil.get1Jan1904EpochDate(w))
            directory.setDate(QuickTimeMediaDirectory.TAG_MODIFICATION_TIME, DateUtil.get1Jan1904EpochDate(v))
        }
        this.addDirectoryToMetadata(directory) 
    }

    protected override func getMediaInformation(): ?String {
        return QuickTimeAtomTypes.ATOM_VIDEO_MEDIA_INFO
    }

    public override func createDirectory(): QuickTimeVideoDirectory {
        return QuickTimeVideoDirectory()
    }

    public override func processSampleDescription(reader: SequentialReader, atom: Atom): Unit {
        let videoSampleDescriptionAtom = VideoSampleDescriptionAtom(reader, atom)
        videoSampleDescriptionAtom.addMetadata(directory)
    }

    public override func processMediaInformation(reader: SequentialReader, atom: Atom): Unit {
        let videoInformationMediaHeaderAtom = VideoInformationMediaHeaderAtom(reader, atom)
        videoInformationMediaHeaderAtom.addMetadata(directory)
    }

    public override func processTimeToSample(reader: SequentialReader, atom: Atom, contextIn: ?QuickTimeContext): Unit {
        let timeToSampleAtom = TimeToSampleAtom(reader, atom)
        if(let Some(context) <- contextIn){
            timeToSampleAtom.addMetadata(directory, context)
        }
    }
}
