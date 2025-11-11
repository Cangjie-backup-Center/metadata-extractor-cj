/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * 
 */
public class QuickTimeDataHandler <: QuickTimeMetadataHandler {
    private var currentIndex : Int32 = 0

    private var keys: ArrayList<String> = ArrayList<String>()

    public init(metadata: Metadata) {
        super(metadata)
    }

    protected override func createDirectory(): QuickTimeMetadataDirectory {
        return QuickTimeMetadataDirectory()
    }

    public override func shouldAcceptAtom(atom: Atom): Bool {
        return atom.Type == QuickTimeAtomTypes.ATOM_HANDLER || 
            atom.Type == QuickTimeAtomTypes.ATOM_KEYS || 
            atom.Type == QuickTimeAtomTypes.ATOM_DATA
    }

    public override func shouldAcceptContainer(atom: Atom): Bool {
        return atom.Type == QuickTimeContainerTypes.ATOM_METADATA_LIST || 
            ByteUtil.getInt32(atom.Type.toArray(), 0, true) <= Int32(keys.size)
    }

    public override func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, contextIn: ?QuickTimeContext): IQuickTimeHandler {
        _ = contextIn
        if (let Some(payload) <- payloadIn) {
            let reader = SequentialByteArrayReader(payload)
            if (atom.Type == QuickTimeAtomTypes.ATOM_KEYS) {
                processKeys(reader)
            } else if (atom.Type == QuickTimeAtomTypes.ATOM_DATA) {
                processData(payload, reader)
            }
        } else {
            let numValue = ByteUtil.getInt32(atom.Type.toArray(), 0, true)
            if (numValue > 0 && numValue < Int32(keys.size) + 1) {
                currentIndex = numValue - 1
            }
        }
        return this
    }

    protected override func processKeys(reader: SequentialByteArrayReader): Unit {
        reader.skip(4)
        let entryCount = reader.getInt32()
        for (i in 0..entryCount) {
            let keySize = reader.getInt32()
            if (keySize < 8) {
                directory.addError("Key size too small: " + keySize.toString())
                break
            }
            reader.skip(4)
            let keyValue = reader.getString(keySize - 8, "UTF-8")
            keys.add(keyValue)
        }
    }

    protected override func processData(payload: Array<UInt8>, reader: SequentialByteArrayReader): Unit {
        if (Int64(currentIndex) >= keys.size) {
            return
        }
        let ty = reader.getInt32()
        reader.skip(4)
        if (let Some(tag) <- QuickTimeMetadataDirectory._tagIntegerMap.get(keys[Int64(currentIndex)])) {
            let length = Int32(payload.size - 8)
            match (ty) {
                case 1 => directory.setString(tag, reader.getString(length, "UTF-8"))
                case 13 | 14 | 27 =>
                    directory.setByteArray(tag, reader.getBytes(length))
                case 22 =>
                    let buf = Array<UInt8>(Int64(4)) { _ => 0 }
                    reader.getBytes(buf, 4 - length, length)
                    let reader2 = SequentialByteArrayReader(buf)
                    directory.setInt(tag, SequentialByteArrayReader(buf).getInt32())
                case 23 => directory.setFloat(tag, reader.getFloat32())
                case 30 =>
                    let value = Array<Int32>(Int64(length / 4)) { _ => 0 }
                    for (i in 0..value.size) {
                        value[i] = reader.getInt32()
                    }
                    directory.setIntArray(tag, value)
                case _ => ()
            }
        }
    }
}
