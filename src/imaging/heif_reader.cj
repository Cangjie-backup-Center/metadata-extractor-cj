/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


public class HeifReader {

    private static let ACCEPTABLE_PRE_META_BOX_TYPES = HashSet<String>([HeifBoxTypes.BOX_FILE_TYPE, HeifContainerTypes.BOX_METADATA])

    public func extract(inputStream: ByteBuffer, handler: IheifHandler): Unit {
        var temphandler = handler
        try {
            let reader = StreamReader(inputStream)
            reader.setMotorolaByteOrder(true)
            processTopLevelBoxes(inputStream, reader, -1, temphandler, true)
        } catch (e: Exception) { 

        }
    }

    private func processTopLevelBoxes(inputStream: ByteBuffer, readerIn: SequentialReader, atomEnd: Int64, handler: IheifHandler, markSupported: Bool): Unit {
        var tempatomEnd = atomEnd
        var temphandler = handler
        var foundMetaBox = false
        var needToReset = false
        var reader = readerIn
        while (tempatomEnd == -1 || reader.getPosition() < tempatomEnd) {
            let box = CustomizeBox(reader)
            if (!foundMetaBox && !ACCEPTABLE_PRE_META_BOX_TYPES.contains(box.typeStr)) {
                needToReset = true
            }
            if (HeifContainerTypes.BOX_METADATA == box.typeStr) {
                foundMetaBox = true
            }
            temphandler = processBox(reader, box, temphandler)
        }
        if (needToReset && markSupported) {
            inputStream.seek(SeekPosition.Begin(0))
            reader = StreamReader(inputStream)
            processBoxes(reader, -1, temphandler)
        } else {
            if (needToReset) {
                let heifDirectory = temphandler.metadata.getFirstDirectoryOfType("HeifDirectory")
                if (let Some(v) <- heifDirectory) {
                    v.addError("Unable to extract Exif data because inputStream was not resettable and \'meta\' was not first box")
                }
            }
        }
    }

    private func processBoxes(reader: SequentialReader, atomEnd: Int64, handler: IheifHandler): IheifHandler {
        var tempatomEnd = atomEnd
        var temphandler = handler
        while (tempatomEnd == -1 || reader.getPosition() < tempatomEnd) {
            let box = CustomizeBox(reader)
            temphandler = processBox(reader, box, temphandler)
        }
        return temphandler
    }

    private func processBox(reader: SequentialReader, box: CustomizeBox, handlerIn: IheifHandler): IheifHandler {
        var handler = handlerIn
        if (handler.shouldAcceptContainer(box)) {
            handler.processContainer(box, reader)
            handler = processBoxes(reader, box.size + Int64(reader.getPosition()) - 8, handler)
        } else {
            if (handler.shouldAcceptBox(box)) {
                handler = handler.processBox(box, reader.getBytes(Int32(box.size) - 8))
            } else {
                if (box.size > 1) {
                    reader.skip(box.size - 8)
                }
            }
        }
        return handler
    }
}
