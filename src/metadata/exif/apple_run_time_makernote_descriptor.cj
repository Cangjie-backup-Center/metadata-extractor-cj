/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class AppleRunTimeMakernoteDescriptor <: TagDescriptor<AppleRunTimeMakernoteDirectory> {

    public init(directory: AppleRunTimeMakernoteDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 1 => return getFlagsDescription()
            case 4 => return getValueDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getFlagsDescription(): ?String {
        try {
            let values = _directory.getInt(AppleRunTimeMakernoteDirectory.CMTimeFlags)
            if (values.isSome()) {
                return None
            }
            let value = values.getOrThrow()
            let sb = StringBuilder()
            if ((value & 0x1) == 1) {
                sb.append("Valid")
            } else {
                sb.append("Invalid")
            }
            if ((value & 0x2) != 0) {
                sb.append(", rounded")
            }
            if ((value & 0x4) != 0) {
                sb.append(", positive infinity")
            }
            if ((value & 0x8) != 0) {
                sb.append(", negative infinity")
            }
            if ((value & 0x10) != 0) {
                sb.append(", indefinite")
            }
            return sb.toString()
        } catch (ignored: MetadataException) {
            return None
        }
    }

    public func getValueDescription(): ?String {
        try {
            let values = _directory.getLong(AppleRunTimeMakernoteDirectory.CMTimeValue)
            if (values.isSome()) {
                return None
            }
            let value = values.getOrThrow()
            let scale = _directory.getLong(AppleRunTimeMakernoteDirectory.CMTimeScale)
            return "${(value / scale.getOrThrow())} seconds"
        } catch (ignored: MetadataException) {
            return None
        }
    }
}
