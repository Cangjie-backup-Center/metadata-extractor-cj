/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.avi

public class AviDescriptor <: TagDescriptor<AviDirectory> {

    public AviDescriptor(directory: AviDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 6 => 
                return getSizeDescription(tagType)
            case 7 => 
                return getSizeDescription(tagType)
            case _ => 
                return super.getDescription(tagType)
        }
    }

    public func getSizeDescription(tagType: Int32): ?String {
        if(let Some(v) <- _directory.getString(tagType)){
            return v + " pixels"
        }
        return None  
    }
}