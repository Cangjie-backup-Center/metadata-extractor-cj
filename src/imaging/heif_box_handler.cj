/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


/**
 * 
 */
public class HeifBoxHandler <: HeifHandler<HeifDirectory> {

    var handlerBox: HandlerBox = unsafe { zeroValue<HandlerBox>() }

    public init(metadata: Metadata) {
        super(metadata)
        this.addDirectoryToMetadata(getDirectory())
    }

    protected override func getDirectory(): HeifDirectory {
        return HeifDirectory()
    }

    public override func shouldAcceptBox(box: CustomizeBox): Bool {
        let boxes = ArrayList<String>([HeifBoxTypes.BOX_FILE_TYPE, HeifBoxTypes.BOX_HANDLER, HeifBoxTypes.BOX_HVC1])
        return boxes.contains(box.typeStr)
    }

    public override func shouldAcceptContainer(box: CustomizeBox): Bool {
        return box.typeStr == HeifContainerTypes.BOX_METADATA || 
            box.typeStr == HeifContainerTypes.BOX_IMAGE_PROPERTY || 
            box.typeStr == HeifContainerTypes.BOX_ITEM_PROPERTY
    }

    public override func processBox(box: CustomizeBox, payloadIn: ?Array<UInt8>): IheifHandler {
        var handlerFactory: HeifHandlerFactory = HeifHandlerFactory(this)
        if (let Some(payload) <- payloadIn) {
            let reader: SequentialReader = SequentialByteArrayReader(payload)
            if (box.typeStr == HeifBoxTypes.BOX_FILE_TYPE) {
                processFileType(reader, box)
            } else if (box.typeStr == HeifBoxTypes.BOX_HANDLER) {
                handlerBox = HandlerBox(reader, box)
                return handlerFactory.getHandler(handlerBox, metadata)
            }
        }
        return this
    }

    public override func processContainer(box: CustomizeBox, reader: SequentialReader): Unit {
        if (box.typeStr == HeifContainerTypes.BOX_METADATA) {
            FullBox(reader, box)
        }
    }

    private func processFileType(reader: SequentialReader, box: CustomizeBox): Unit {
        let fileTypeBox = FileTypeBox(reader, box)
        fileTypeBox.addMetadata(directory)
        if (!fileTypeBox.getCompatibleBrands().contains("mif1")) {
            directory.addError("File Type Box does not contain required brand, mif1")
        }
    }
}
