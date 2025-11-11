/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public abstract class QuickTimeMediaHandler<T> <: QuickTimeHandler<T> where T <: QuickTimeDirectory {
    
    public open func getClassName(): String { return "QuickTimeMediaHandler" }
    
    public init(metadata: Metadata, context: QuickTimeContext) {
        super(metadata)
        _ = context
    }

    public override func shouldAcceptAtom(atom: Atom): Bool {
        if(let Some(w) <- getMediaInformation()){
            return atom.Type == w ||
            atom.Type == QuickTimeAtomTypes.ATOM_SAMPLE_DESCRIPTION || 
            atom.Type ==QuickTimeAtomTypes.ATOM_TIME_TO_SAMPLE   
        }
        return false
    }

    public override func shouldAcceptContainer(atom: Atom): Bool {
        return atom.Type == QuickTimeContainerTypes.ATOM_SAMPLE_TABLE || 
            atom.Type == QuickTimeContainerTypes.ATOM_MEDIA_INFORMATION || 
            atom.Type == QuickTimeContainerTypes.ATOM_MEDIA_BASE || 
            atom.Type == "tmcd"
    }

    public func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler {
        if (let Some(payload) <- payloadIn) {
            let reader: SequentialReader = SequentialByteArrayReader(payload)
            if (let Some(w) <- getMediaInformation() && atom.Type == w) {
                processMediaInformation(reader, atom)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_SAMPLE_DESCRIPTION) {
                processSampleDescription(reader, atom)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_TIME_TO_SAMPLE) {
                processTimeToSample(reader, atom, context)
            }
        }
        return this
    }
    protected func getMediaInformation(): ?String

    protected func processSampleDescription(reader: SequentialReader, atom: Atom): Unit

    protected func processMediaInformation(reader: SequentialReader, atom: Atom): Unit

    protected func processTimeToSample(reader: SequentialReader, atom: Atom, context: ?QuickTimeContext): Unit
}
