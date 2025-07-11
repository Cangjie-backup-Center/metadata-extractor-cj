/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class SigmaMakernoteDescriptor <: TagDescriptor<SigmaMakernoteDirectory> {

    public init(directory: SigmaMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x8 => return getExposureModeDescription()
            case 0x9 => return getMeteringModeDescription()
            case _ => ()
        }
        return super.getDescription(tagType)
    }

    private func getMeteringModeDescription(): ?String {
        let value = _directory.getString(SigmaMakernoteDirectory.TAG_METERING_MODE) ?? return None
        if (value.size == 0) {
            return None
        }
        match (value[0]) {
            case b'8' => return "Multi Segment"
            case b'A' => return "Average"
            case b'C' => return "Center Weighted Average"
            case _ =>  return value
        }
    }

    private func getExposureModeDescription(): ?String {
        let value = _directory.getString(SigmaMakernoteDirectory.TAG_EXPOSURE_MODE) ?? return None
        if (value.size == 0) {
            return None
        }
        match (value[0]) {
            case b'A' => return "Aperture Priority AE"
            case b'M' => return "Manual"
            case b'P' => return "Program AE"
            case b'S' => return "Shutter Speed Priority AE"
            case _ =>  return value
        }
    }
}
