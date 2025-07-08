/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.adobe


public class AdobeJpegDescriptor <: TagDescriptor<AdobeJpegDirectory> {

    public init(directory: AdobeJpegDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 3 => return getColorTransformDescription()
            case 0 => return getDctEncodeVersionDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    private func getDctEncodeVersionDescription(): ?String {
        let value = _directory.getInteger(AdobeJpegDirectory.TAG_DCT_ENCODE_VERSION) ?? return None
        if (value == 0x64) { 
            return "100"
        } else { 
            return "${value}"
        } 
    }

    private func getColorTransformDescription(): ?String {
        return getIndexedDescription(AdobeJpegDirectory.TAG_COLOR_TRANSFORM, ["Unknown (RGB or CMYK)", "YCbCr", "YCCK"])
    }
}
