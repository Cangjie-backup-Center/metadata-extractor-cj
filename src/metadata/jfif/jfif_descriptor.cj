/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jfif

public class JfifDescriptor <: TagDescriptor<JfifDirectory> {

    public init(directory: JfifDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 8 => return getImageResXDescription()
            case 10 => return getImageResYDescription()
            case 5 => return getImageVersionDescription()
            case 7 => return getImageResUnitsDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getImageVersionDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(JfifDirectory.TAG_VERSION)){
            return "${(value & 0xFF00) >> 8}.${value & 0xFF}"
        }
        return None
    }

    public func getImageResYDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(JfifDirectory.TAG_RESY)){
            if(value == 1){
                return "${value} dot"
            }
            return "${value} dots"
        }
        return None
    }

    public func getImageResXDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(JfifDirectory.TAG_RESX)){
            if(value == 1){
                return "${value} dot"
            }
            return "${value} dots"
        }
        return None
    }

    public func getImageResUnitsDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(JfifDirectory.TAG_UNITS)){
            match (value) {
                case 0 => return "none"
                case 1 => return "inch"
                case 2 => return "centimetre"
                case _ => return "unit"
            }
        }
        return None
    }
}
