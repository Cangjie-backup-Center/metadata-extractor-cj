/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

/**
 * 
 */
public class QuickTimeAtomHandler <: QuickTimeHandler<QuickTimeDirectory> {

    public override func getClassName(): String { return "QuickTimeAtomHandler" }
    
    public init(metadata: Metadata) {
        super(metadata)
        this.directory =  createDirectory()
        this.directory.setDescriptor(QuickTimeDescriptor(this.directory))
        metadata.addDirectory(this.directory)
    }

    protected override func createDirectory(): QuickTimeDirectory {
        return QuickTimeDirectory()
    }

    public override func shouldAcceptAtom(atom: Atom): Bool {
        return atom.Type == QuickTimeAtomTypes.ATOM_FILE_TYPE || 
            atom.Type == QuickTimeAtomTypes.ATOM_MOVIE_HEADER || 
            atom.Type == QuickTimeAtomTypes.ATOM_HANDLER || 
            atom.Type == QuickTimeAtomTypes.ATOM_MEDIA_HEADER || 
            atom.Type == QuickTimeAtomTypes.ATOM_CANON_THUMBNAIL || 
            atom.Type == QuickTimeAtomTypes.ATOM_ADOBE_XMP || 
            atom.Type == QuickTimeAtomTypes.ATOM_TRACK_HEADER
    }

    public override func shouldAcceptContainer(atom: Atom): Bool {
        return atom.Type == QuickTimeContainerTypes.ATOM_TRACK ||
            atom.Type == QuickTimeContainerTypes.ATOM_USER_DATA || 
            atom.Type == QuickTimeContainerTypes.ATOM_METADATA || 
            atom.Type == QuickTimeContainerTypes.ATOM_MOVIE || 
            atom.Type == QuickTimeContainerTypes.ATOM_MEDIA
    }

    public override func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, contextIn: ?QuickTimeContext): IQuickTimeHandler {
        var handlerFactory: QuickTimeHandlerFactory = QuickTimeHandlerFactory(this)
        if (let Some(payload) <- payloadIn) {
            let reader: SequentialReader = SequentialByteArrayReader(payload)
            if (atom.Type == QuickTimeAtomTypes.ATOM_MOVIE_HEADER) {
                let movieHeaderAtom = MovieHeaderAtom(reader, atom)
                movieHeaderAtom.addMetadata(directory)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_FILE_TYPE) {
                let fileTypeCompatibilityAtom = FileTypeCompatibilityAtom(reader, atom)
                fileTypeCompatibilityAtom.addMetadata(directory)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_HANDLER  && let Some(context) <- contextIn) {
                let handlerReferenceAtom = HandlerReferenceAtom(reader, atom)
                return handlerFactory.getHandler(handlerReferenceAtom.getComponentType(), metadata, context)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_MEDIA_HEADER  && let Some(context) <- contextIn) {
                MediaHeaderAtom(reader, atom, context)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_CANON_THUMBNAIL) {
                let canonThumbnailAtom = CanonThumbnailAtom(reader)
                canonThumbnailAtom.addMetadata(directory)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_ADOBE_XMP) {
                // XmpReader().extract(payload, metadata, directory)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_TRACK_HEADER) {
                let trackHeaderAtom = TrackHeaderAtom(reader, atom)
                trackHeaderAtom.addMetadata(directory)
            }
        } else {
            if (atom.Type == QuickTimeContainerTypes.ATOM_COMPRESSED_MOVIE) {
                directory.addError("Compressed QuickTime movies not supported")
            }
        }
        return this
    }
}
