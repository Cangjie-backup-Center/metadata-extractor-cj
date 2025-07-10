/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class LeicaType5MakernoteDescriptor <: TagDescriptor<LeicaType5MakernoteDirectory> {
    public init(directory: LeicaType5MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x040d => return getExposureModeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getExposureModeDescription(): ?String {
        let values = _directory.getByteArray(LeicaType5MakernoteDirectory.TagExposureMode) ?? return None
        if (values.size < 4) {
            return None
        }
        let join = "${values[0]} ${values[1]} ${values[2]} ${values[3]}"
        if (join == "0 0 0 0") {
            return "Program AE"
        } else if (join == "1 0 0 0") {
            return "Aperture-priority AE"
        } else if (join == "1 1 0 0") {
            return "Aperture-priority AE (1)"
        } else if (join == "2 0 0 0") {
            return "Shutter speed priority AE"
        } else if (join == "3 0 0 0") {
            return "Manual"
        } else {
            return "Unknown (${join})"
        } 
    }
}
