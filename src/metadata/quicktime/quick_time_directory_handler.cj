/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * 
 */
public class QuickTimeDirectoryHandler <: QuickTimeMetadataHandler {

    public override func getClassName(): String { return "QuickTimeDirectoryHandler" }

    private var currentData:?String = None;

    public init(metadata: Metadata) {
        super(metadata)
        this.addDirectoryToMetadata(createDirectory())
    }

    protected override func createDirectory(): QuickTimeMetadataDirectory {
        return QuickTimeMetadataDirectory()
    }

    public override func shouldAcceptAtom(atom: Atom): Bool {
        return atom.Type == QuickTimeAtomTypes.ATOM_DATA
    }

    public override func shouldAcceptContainer(atom: Atom): Bool {
        var runArray = atom.Type.toArray();
        var str = ""
        if(runArray[0] == 169){
            str = String.fromUtf8(runArray[1..])
        }else{
            str = atom.Type
        }
        //unicode 替换字符U+FFFD，替换掉替换字符，再做接下来的处理
        atom.Type = str
        return QuickTimeMetadataDirectory._tagIntegerMap.contains(str) || 
        atom.Type == QuickTimeContainerTypes.ATOM_METADATA_LIST
    }

    public override func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler {
        _ = context
        if (let Some(payload) <- payloadIn) {
            let reader = SequentialByteArrayReader(payload)
            if (atom.Type == QuickTimeAtomTypes.ATOM_DATA && currentData.isSome()) {
                processData(payload, reader)
            } else {
                currentData = String.fromUtf8(reader.getBytes(4))
            }
        } else {
            if (QuickTimeMetadataDirectory._tagIntegerMap.contains(atom.Type)) {
                currentData = atom.Type
            } else {
                currentData = None
            }
        }
        return this
    }

    protected override func processData(payload: Array<UInt8>, reader: SequentialByteArrayReader): Unit {
        reader.skip(8)
        let value: String = String.fromUtf8(reader.getBytes(Int32(payload.size - 8)))
        if (let Some(w) <- currentData && let Some(tagType) <- QuickTimeMetadataDirectory._tagIntegerMap.get(w)) {
            directory.setString(tagType, value)
        }
    }

    protected override func processKeys(reader: SequentialByteArrayReader): Unit { _ = reader}
}
