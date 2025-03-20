/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.metadata.*


public class JpegDescriptor <: TagDescriptor<JpegDirectory> {

    public init(directory: JpegDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): String {
        match (tagType) {
            case -3 => return getImageCompressionTypeDescription()
            case 6 => return getComponentDataDescription(0)
            case 7 => return getComponentDataDescription(1)
            case 8 => return getComponentDataDescription(2)
            case 9 => return getComponentDataDescription(3)
            case 0 => return getDataPrecisionDescription()
            case 1 => return getImageHeightDescription()
            case 3 => return getImageWidthDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getImageCompressionTypeDescription(): String {
        return getIndexedDescription(JpegDirectory.TAG_COMPRESSION_TYPE, [
                "Baseline", 
                "Extended sequential, Huffman", 
                "Progressive, Huffman", 
                "Lossless, Huffman", 
                "null", 
                "Differential sequential, Huffman", 
                "Differential progressive, Huffman", 
                "Differential lossless, Huffman", 
                "Reserved for JPEG extensions", 
                "Extended sequential, arithmetic", 
                "Progressive, arithmetic", 
                "Lossless, arithmetic", 
                "null", 
                "Differential sequential, arithmetic", 
                "Differential progressive, arithmetic", 
                "Differential lossless, arithmetic"])
    }

    public func getImageWidthDescription(): String {
        let value = _directory.getString(JpegDirectory.TAG_IMAGE_WIDTH)
        if (Some(value).isNone()) {
            return ""
        }
        return (value) + " pixels"
    }

    public func getImageHeightDescription(): String {
        let value = _directory.getString(JpegDirectory.TAG_IMAGE_HEIGHT)
        if (Some(value).isNone()) {
            return ""
        }
        return (value) + " pixels"
    }

    public func getDataPrecisionDescription(): String {
        let value = _directory.getString(JpegDirectory.TAG_DATA_PRECISION)
        if (Some(value).isNone()) {
            return ""
        }
        return (value) + " bits"
    }

    public func getComponentDataDescription(componentNumber: Int32): String {
        let value = (_directory as JpegDirectory).getOrThrow().getComponent(componentNumber)
        if (Some(value).isNone()) {
            return ""
        }
        return (value.getComponentName()) + " component: " + value.toString()
    }
}
