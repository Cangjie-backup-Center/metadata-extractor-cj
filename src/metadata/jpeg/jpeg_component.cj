/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg


/**
 * Stores information about a JPEG image component such as the component id, horiz/vert sampling factor and
 * quantization table number.
 *
 * 
 */
public class JpegComponent {
    private static let serialVersionUID = 61121257899091914

    private let _componentId: Int32

    private let _samplingFactorByte: Int32

    private let _quantizationTableNumber: Int32

    public init(componentId: Int32, samplingFactorByte: Int32, quantizationTableNumber: Int32) {
        _componentId = componentId
        _samplingFactorByte = samplingFactorByte
        _quantizationTableNumber = quantizationTableNumber
    }

    public func getComponentId(): Int32 {
        return _componentId
    }

    public func getComponentName(): String {
        match (_componentId) {
            case 1 => return "Y"
            case 2 => return "Cb"
            case 3 => return "Cr"
            case 4 => return "I"
            case 5 => return "Q"
            case _ => return "Unknown (${_componentId})"
        }
        
    }

    public func getQuantizationTableNumber(): Int32 {
        return _quantizationTableNumber
    }

    public func getHorizontalSamplingFactor(): Int32 {
        return (_samplingFactorByte >> 4) & 0x0F
    }

    public func getVerticalSamplingFactor(): Int32 {
        return _samplingFactorByte & 0x0F
    }

    public func toString(): String {
        return "Quantization table ${_quantizationTableNumber}, Sampling factors ${getHorizontalSamplingFactor()} horiz/${getVerticalSamplingFactor()} vert"
    }
}
