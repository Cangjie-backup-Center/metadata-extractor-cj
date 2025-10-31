/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


public class QuickTimeReader {

    public static func extract(file: File, handler: IQuickTimeHandler): Unit {
        let reader = StreamReader(file)
        reader.setMotorolaByteOrder(true)
        let context = QuickTimeContext()
        processAtoms(reader, -1, handler, context)
    }

    public static func extract(inputStream: ByteBuffer, handler: IQuickTimeHandler): Unit {
        let reader = StreamReader(inputStream)
        reader.setMotorolaByteOrder(true)
        let context = QuickTimeContext()
        processAtoms(reader, -1, handler, context)
    }

    private static func processAtoms(reader: StreamReader, atomEnd: Int64, handlerInput: IQuickTimeHandler, context: QuickTimeContext): Unit {
        var handler = handlerInput
        try {
            while (atomEnd == -1 || reader.getPosition() < atomEnd) {
                let atom = Atom(reader)
                if (atom.size > Int64(Int32.Max)) {
                    handler.addError("Atom size too large.")
                    break
                } 
                
                if (atom.size < 8) {
                    handler.addError("Atom size too small.")
                    break
                } 
                
                if (handler.shouldAcceptContainer(atom)) {
                    processAtoms(reader, atom.size + reader.getPosition() - 8, handler.processContainer(atom, context), context)
                } else if (handler.shouldAcceptAtom(atom)) {
                    handler = handler.processAtom(atom, reader.getBytes(Int32(atom.size - 8)), context)
                } else if (atom.size > 8) {
                    reader.skip(atom.size - 8)
                } else if (atom.size == -1){
                    break
                }
            }
        } catch (e: Exception) {
            handler.addError(e.message)
        }
    }
}
