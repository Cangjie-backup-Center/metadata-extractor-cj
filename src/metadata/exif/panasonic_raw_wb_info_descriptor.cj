/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicRawWbInfoDescriptor <: TagDescriptor<PanasonicRawWbInfoDirectory> {
    public init(directory: PanasonicRawWbInfoDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 1 | 4 | 7 | 10 | 13 | 16 | 19 => return getWbTypeDescription(tagType)
            case _ => return super.getDescription(tagType)
        }
    }

    public func getWbTypeDescription(tagType: Int32): ?String {
        let value = _directory.getInteger(tagType) ?? return None
        return ExifDescriptorBase<Directory>.getWhiteBalanceDescriptions(value)
    }
}
