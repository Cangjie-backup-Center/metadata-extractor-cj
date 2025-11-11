/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public abstract class QuickTimeMetadataHandler <: QuickTimeHandler<QuickTimeMetadataDirectory> {
    
    public open func getClassName(): String { return "QuickTimeMetadataHandler" }

    public init(metadata: Metadata) {
        super(metadata)
    }

    public open func shouldAcceptAtom(atom: Atom): Bool {
        return atom.Type == QuickTimeAtomTypes.ATOM_HANDLER || 
            atom.Type == QuickTimeAtomTypes.ATOM_KEYS || 
            atom.Type == QuickTimeAtomTypes.ATOM_DATA
    }

    public open func shouldAcceptContainer(atom: Atom): Bool {
        return atom.Type == QuickTimeContainerTypes.ATOM_METADATA_LIST
    }

    public open func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler {
        _ = context
        if (let Some(payload) <- payloadIn) {
            let reader = SequentialByteArrayReader(payload)
            if (atom.Type == QuickTimeAtomTypes.ATOM_KEYS) {
                processKeys(reader)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_DATA) {
                    processData(payload, reader)
            }
        }
        return this
    }

    protected open func processKeys(reader: SequentialByteArrayReader): Unit

    protected open func processData(payload: Array<UInt8>, reader: SequentialByteArrayReader): Unit
}
