/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

/**
 * @author Payton Garland
 */
public class HeifPictureHandler <: HeifHandler<HeifDirectory> {
    private static let boxesCanProcess: Set<String> = HashSet<String>([
        HeifBoxTypes.BOX_ITEM_PROTECTION, 
        HeifBoxTypes.BOX_PRIMARY_ITEM, 
        HeifBoxTypes.BOX_ITEM_INFO, 
        HeifBoxTypes.BOX_ITEM_LOCATION, 
        HeifBoxTypes.BOX_IMAGE_SPATIAL_EXTENTS, 
        HeifBoxTypes.BOX_AUXILIARY_TYPE_PROPERTY, 
        HeifBoxTypes.BOX_IMAGE_ROTATION, 
        HeifBoxTypes.BOX_COLOUR_INFO, 
        HeifBoxTypes.BOX_PIXEL_INFORMATION])

    private static let itemsCanProcess: Set<String> = HashSet<String>([HeifItemTypes.ITEM_EXIF])

    private static let containersCanProcess: Set<String> = HashSet<String>([
        HeifContainerTypes.BOX_IMAGE_PROPERTY, 
        HeifContainerTypes.BOX_ITEM_PROPERTY, 
        HeifContainerTypes.BOX_MEDIA_DATA])

    var itemProtectionBox: ItemProtectionBox = unsafe { zeroValue<ItemProtectionBox>()}

    var primaryItemBox: PrimaryItemBox = unsafe { zeroValue<PrimaryItemBox>()}

    var itemInfoBox: ItemInfoBox = unsafe { zeroValue<ItemInfoBox>()}

    var itemLocationBox: ItemLocationBox = unsafe { zeroValue<ItemLocationBox>()}

    public init(metadata: Metadata) {
        super(metadata)
        this.addDirectoryToMetadata(getDirectory())
    }

    protected override func getDirectory(): HeifDirectory {
        return HeifDirectory()
    }

    public override func shouldAcceptBox(box: CustomizeBox): Bool {
        return boxesCanProcess.contains(box.typeStr)
    }

    public override func shouldAcceptContainer(box: CustomizeBox): Bool {
        return containersCanProcess.contains(box.typeStr)
    }

    public override func processBox(box: CustomizeBox, payloadIn: ?Array<UInt8>): IheifHandler {
        if(let Some(payload) <- payloadIn){
            let reader: SequentialReader = SequentialByteArrayReader(payload)
            if (box.typeStr == HeifBoxTypes.BOX_ITEM_PROTECTION) {
                itemProtectionBox = ItemProtectionBox(reader, box)
            } else if (box.typeStr == HeifBoxTypes.BOX_PRIMARY_ITEM) {
                primaryItemBox = PrimaryItemBox(reader, box)
            } else if (box.typeStr == HeifBoxTypes.BOX_ITEM_INFO) {
                itemInfoBox = ItemInfoBox(reader, box)
                itemInfoBox.addMetadata(directory)
            } else if (box.typeStr == HeifBoxTypes.BOX_ITEM_LOCATION) {
                itemLocationBox = ItemLocationBox(reader, box)
            } else if (box.typeStr == HeifBoxTypes.BOX_IMAGE_SPATIAL_EXTENTS) {
                let imageSpatialExtentsProperty = ImageSpatialExtentsProperty(reader, box)
                imageSpatialExtentsProperty.addMetadata(directory)
            } else  if (box.typeStr == HeifBoxTypes.BOX_AUXILIARY_TYPE_PROPERTY) {
                let auxiliaryTypeProperty = AuxiliaryTypeProperty(reader, box)
            } else  if (box.typeStr == HeifBoxTypes.BOX_IMAGE_ROTATION) {
                let imageRotationBox = ImageRotationBox(reader, box)
                imageRotationBox.addMetadata(directory)
            } else  if (box.typeStr == HeifBoxTypes.BOX_COLOUR_INFO) {
                let colourInformationBox = ColourInformationBox(reader, box, metadata)
                colourInformationBox.addMetadata(directory)
            } else if (box.typeStr == HeifBoxTypes.BOX_PIXEL_INFORMATION) {
                let pixelInformationBox = PixelInformationBox(reader, box)
                pixelInformationBox.addMetadata(directory)
            }
        }
        return this
    }

    public override func processContainer(box: CustomizeBox, reader: SequentialReader): Unit {
        if (box.typeStr == HeifContainerTypes.BOX_MEDIA_DATA) {
            for (extent in itemLocationBox.getExtents()) {
                let infoEntry = itemInfoBox.getEntry(extent.getItemId())
                let bytesToSkip = Int64(extent.getOffset()) - reader.getPosition()
                if (bytesToSkip > 0) {
                    reader.skip(bytesToSkip)
                }
                if (let Some(w) <- infoEntry && shouldHandleItem(w)) {
                    handleItem(w, SequentialByteArrayReader(reader.getBytes(Int32(extent.getLength()))))
                }
            }
        }
    }

    private func shouldHandleItem(infoEntry: ItemInfoEntry): Bool {
        return itemsCanProcess.contains(infoEntry.getItemType())
    }

    private func handleItem(entry: ItemInfoEntry, payloadReader: SequentialByteArrayReader): Unit {
        if (entry.getItemType() == HeifItemTypes.ITEM_EXIF) {
            let tiffHeaderOffset = payloadReader.getUInt32()
            if (tiffHeaderOffset > Int64(payloadReader.available())) {
                return
            }
            payloadReader.skip(tiffHeaderOffset)
            let tiffStream = ByteBuffer(payloadReader.getBytes(payloadReader.available()))
            ExifReader().extract(RandomAccessStreamReader(tiffStream), metadata)
        }
    }
}
