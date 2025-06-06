/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicRawIFD0Descriptor <: TagDescriptor<PanasonicRawIFD0Directory> {

    public init(directory: PanasonicRawIFD0Directory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0001 => return getVersionBytesDescription(PanasonicRawIFD0Directory.TagPanasonicRawVersion, 2)
            case 0x0112 => return getOrientationDescription(PanasonicRawIFD0Directory.TagOrientation)
            case _ => return super.getDescription(tagType)
        }
    }
}
