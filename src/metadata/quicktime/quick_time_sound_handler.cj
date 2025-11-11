/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * 
 */
public class QuickTimeSoundHandler <: QuickTimeMediaHandler<QuickTimeSoundDirectory> {
    
    public override func getClassName(): String { return "QuickTimeSoundHandler" }
    
    public init(metadata: Metadata, context: QuickTimeContext) {
        super(metadata, context)
        this.directory = createDirectory()
        if (let Some(w) <- context.creationTime && let Some(v) <- context.modificationTime) {
            directory.setDate(QuickTimeMediaDirectory.TAG_CREATION_TIME, DateUtil.get1Jan1904EpochDate(w))
            directory.setDate(QuickTimeMediaDirectory.TAG_MODIFICATION_TIME, DateUtil.get1Jan1904EpochDate(v))
        }
        this.addDirectoryToMetadata(directory) 
    }

    protected override func createDirectory(): QuickTimeSoundDirectory {
        return QuickTimeSoundDirectory()
    }

    protected override func getMediaInformation(): ?String {
        return QuickTimeAtomTypes.ATOM_SOUND_MEDIA_INFO
    }

    public override func processSampleDescription(reader: SequentialReader, atom: Atom): Unit {
        let soundSampleDescriptionAtom = SoundSampleDescriptionAtom(reader, atom)
        soundSampleDescriptionAtom.addMetadata(directory)
    }

    public override func processMediaInformation(reader: SequentialReader, atom: Atom): Unit {
        let soundInformationMediaHeaderAtom = SoundInformationMediaHeaderAtom(reader, atom)
        soundInformationMediaHeaderAtom.addMetadata(directory)
    }

    protected override func processTimeToSample(reader: SequentialReader, atom: Atom,contextIn : ?QuickTimeContext): Unit {
        _ = reader
        _ = atom
        if (let Some(context) <- contextIn && let Some(w) <- context.timeScale) {
            directory.setDouble(QuickTimeSoundDirectory.TAG_AUDIO_SAMPLE_RATE, Float64(w))
        }
    }
}
