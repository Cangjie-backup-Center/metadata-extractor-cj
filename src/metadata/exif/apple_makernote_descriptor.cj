/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class AppleMakernoteDescriptor <: TagDescriptor<AppleMakernoteDirectory> {

    public init(directory: AppleMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x000a => return getHdrImageTypeDescription()
            case 0x0008 => return getAccelerationVectorDescription()
            case _ => return super.getDescription(tagType)
        }
    }

     public func getHdrImageTypeDescription(): ?String {
         return getIndexedDescription(AppleMakernoteDirectory.TAG_HDR_IMAGE_TYPE, 3, "HDR Image", "Original Image")
    }

    public func getAccelerationVectorDescription(): ?String {
        let valuess = _directory.getRationalArray(AppleMakernoteDirectory.TAG_ACCELERATION_VECTOR)
        if (valuess.isNone() || valuess.getOrThrow().size != 3) {
            return None
        }
        let values: Array<Rational> = valuess.getOrThrow()
        let s0 = if(values[0].isPositive()) {
            "left"
        } else {
            "right"
        }
        let s1 = if(values[1].isPositive()) {
            "down"
        } else {
            "up"
        }
        let s2 = if(values[2].isPositive()) {
            "forward"
        } else {
            "backward"
        }
        return "${values[0].getAbsolute().doubleValue().format("0.2")}g ${s0}, " + "${values[1].getAbsolute().doubleValue().format("0.2")}g ${s1}, " + "${values[2].getAbsolute().doubleValue().format("0.2")}g ${s2}"
    }
}
