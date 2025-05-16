/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.gif


public class GifAnimationDescriptor <: TagDescriptor<GifAnimationDirectory> {

    public init(directory: GifAnimationDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 1 => return getIterationCountDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getIterationCountDescription(): ?String {
        if(let Some(count) <- _directory.getInteger(1)){
            if (count == 0) { 
                return "Infinite"
            } else { 
                if (count == 1) {
                    return "Once" 
                } else { 
                    if (count == 2) { 
                        return "Twice" 
                    } else { 
                        return "${count} times" 
                    } 
                } 
            }
        }
        return None
    }
}
