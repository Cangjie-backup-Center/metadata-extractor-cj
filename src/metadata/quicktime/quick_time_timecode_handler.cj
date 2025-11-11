/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public class QuickTimeTimecodeHandler <: QuickTimeMediaHandler<QuickTimeTimecodeDirectory> {
    
    public override func getClassName(): String { return "QuickTimeTimecodeHandler" }

    public init(metadata: Metadata, context: QuickTimeContext) {
        super(metadata, context)
        this.directory = createDirectory()
        if (let Some(w) <- context.creationTime && let Some(v) <- context.modificationTime) {
            directory.setDate(QuickTimeMediaDirectory.TAG_CREATION_TIME, DateUtil.get1Jan1904EpochDate(w))
            directory.setDate(QuickTimeMediaDirectory.TAG_MODIFICATION_TIME, DateUtil.get1Jan1904EpochDate(v))
        }
        this.addDirectoryToMetadata(directory) 
    }

    protected override func createDirectory(): QuickTimeTimecodeDirectory {
        return QuickTimeTimecodeDirectory()
    }

    protected override func getMediaInformation(): ?String {
        return QuickTimeAtomTypes.ATOM_TIMECODE_MEDIA_INFO
    }

    protected override func processSampleDescription(reader: SequentialReader, atom: Atom): Unit {
        let timecodeSampleDescriptionAtom = TimecodeSampleDescriptionAtom(reader, atom)
        timecodeSampleDescriptionAtom.addMetadata(directory)
    }

    public override func processMediaInformation(reader: SequentialReader, atom: Atom): Unit {
        let timecodeInformationMediaAtom = TimecodeInformationMediaAtom(reader, atom)
        timecodeInformationMediaAtom.addMetadata(directory)
    }

    protected override func processTimeToSample(reader: SequentialReader, atom: Atom, context: ?QuickTimeContext): Unit { 
        _ = reader
        _ = atom
        _ = context
    }
}
