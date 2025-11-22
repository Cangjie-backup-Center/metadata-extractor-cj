/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

/**
 * Provides human-readable string representations of tag values stored
 *
 */
public class PrintIMDescriptor <: TagDescriptor<PrintIMDirectory> {
    
    public init(directory: PrintIMDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return super.getDescription(tagType)
            case _ => 
                if(let Some(value) <- _directory.getInteger(tagType)){
                    return "${OtherUtil.hexadecimalFormat(value,8)}"
                }
                return None
        }
    }
}
