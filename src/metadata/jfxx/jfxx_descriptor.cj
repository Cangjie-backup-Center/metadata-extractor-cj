/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jfxx

public class JfxxDescriptor <: TagDescriptor<JfxxDirectory> {

    public init(directory: JfxxDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 5 => return getExtensionCodeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getExtensionCodeDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(JfxxDirectory.TAG_EXTENSION_CODE)){
            match (value) {
            case 0x10 => return "Thumbnail coded using JPEG"
            case 0x11 => return "Thumbnail stored using 1 byte/pixel"
            case 0x13 => return "Thumbnail stored using 3 bytes/pixel"
            case _ => return "Unknown extension code ${value}"
            }
        }
        return None
    }
}
