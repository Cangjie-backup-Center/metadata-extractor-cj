/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging
/**
 *
 */
public class Mp4Reader {

    public static func extract(inputStream: ByteBuffer, handler: IMp4Handler): Unit {
        let reader = StreamReader(inputStream)
        reader.setMotorolaByteOrder(true)
        let context = Mp4Context()
        processBoxes(reader, -1, handler, context)
    }

    public static func extract(file: File, handler: IMp4Handler): Unit {
        let reader = StreamReader(file)
        reader.setMotorolaByteOrder(true)
        let context = Mp4Context()
        processBoxes(reader, -1, handler, context)
    }

    private static func processBoxes(reader: StreamReader, atomEnd: Int64, handlerInput: IMp4Handler, context: Mp4Context): Unit {
        var handler = handlerInput
        try {
            while (atomEnd == -1 || reader.getPosition() < atomEnd) {
                var boxSize = reader.getUInt32()
                let boxType = reader.getString(4)
                let isLargeSize = boxSize == 1
                if (isLargeSize) {
                    boxSize = reader.getInt64()
                }
                if (boxSize > Int64.Max) {
                    handler.addError("Box size too large.")
                    break
                }else if (boxSize < 8) {
                    handler.addError("Box size too small.")
                    break
                }else if (handler.shouldAcceptContainer(boxType)) {
                    processBoxes(reader, boxSize + reader.getPosition() - 8, handler.processContainer(boxType, boxSize, context), context)
                }else if (handler.shouldAcceptBox(boxType)) {
                    handler = handler.processBox(boxType, reader.getBytes(Int32(boxSize) - 8), boxSize, context)
                } else if (isLargeSize) {
                    if(boxSize < 16){
                        break  
                    }
                    reader.skip(boxSize - 16)    
                }else{
                    reader.skip(boxSize - 8)
                }
            }
        } catch (e: Exception) {
            handler.addError(e.message)
        }
    }
}


