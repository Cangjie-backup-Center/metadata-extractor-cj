/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class NikonPictureControl2Descriptor <: TagDescriptor<NikonPictureControl2Directory> {

    public init(directory: NikonPictureControl2Directory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 48 => return getPictureControlAdjustDescription()
            case 63 => return getFilterEffectDescription()
            case 64 => return getToningEffectDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getPictureControlAdjustDescription(): ?String {
        return getIndexedDescription(NikonPictureControl2Directory.TAG_PICTURE_CONTROL_ADJUST, ["Default Settings", "Quick Adjust", "Full Control"])
    }

    public func getFilterEffectDescription(): ?String {
        let values = _directory.getByteArray(NikonPictureControl2Directory.TAG_FILTER_EFFECT)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value[0]) {
            case 0x80 =>
                return "Off"
            case 0x81 =>
                return "Yellow"
            case 0x82 =>
                return "Orange"
            case 0x83 =>
                return "Red"
            case 0x84 =>
                return "Green"
            case 0xFF =>
                return "N/A"
            case _ => return super.getDescription(NikonPictureControl2Directory.TAG_FILTER_EFFECT)
        }
    }

    public func getToningEffectDescription(): ?String {
        let values = _directory.getByteArray(NikonPictureControl2Directory.TAG_TONING_EFFECT)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value[0]) {
            case 0x80 =>
                return "B&W"
            case 0x81 =>
                return "Sepia"
            case 0x82 =>
                return "Cyanotype"
            case 0x83 =>
                return "Red"
            case 0x84 =>
                return "Yellow"
            case 0x85 =>
                return "Green"
            case 0x86 =>
                return "Blue-green"
            case 0x87 =>
                return "Blue"
            case 0x88 =>
                return "Purple-blue"
            case 0x89 =>
                return "Red-purple"
            case 0xFF =>
                return "N/A"
            case _ => return super.getDescription(NikonPictureControl2Directory.TAG_TONING_EFFECT)
        }
    }
}
