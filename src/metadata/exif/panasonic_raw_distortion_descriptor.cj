/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicRawDistortionDescriptor <: TagDescriptor<PanasonicRawDistortionDirectory> {

    public init(directory: PanasonicRawDistortionDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 2 => return getDistortionParam02Description()
            case 4 => return getDistortionParam04Description()
            case 5 => return getDistortionScaleDescription()
            case 7 => return getDistortionCorrectionDescription()
            case 8 => return getDistortionParam08Description()
            case 9 => return getDistortionParam09Description()
            case 11 => return getDistortionParam11Description()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getDistortionParam02Description(): ?String {
        let value = _directory.getInteger(PanasonicRawDistortionDirectory.TagDistortionParam02) ?? return None
        return Rational(Int64(value), 32678).toString()
    }

    public func getDistortionParam04Description(): ?String {
        let value = _directory.getInteger(PanasonicRawDistortionDirectory.TagDistortionParam04) ?? return None
        return Rational(Int64(value), 32678).toString()
    }

    public func getDistortionScaleDescription(): ?String {
        let value = _directory.getInteger(PanasonicRawDistortionDirectory.TagDistortionScale) ?? return None
        return  "${1 / (1 + value / 32768)}"
    }

    public func getDistortionCorrectionDescription(): ?String {
        let value = _directory.getInteger(PanasonicRawDistortionDirectory.TagDistortionCorrection) ?? return None
        let mask: Int32 = 15
        match (value & mask) {
            case 0 => return "Off"
            case 1 => return "On"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getDistortionParam08Description(): ?String {
        let value = _directory.getInteger(PanasonicRawDistortionDirectory.TagDistortionParam08) ?? return None
        return Rational(Int64(value), 32678).toString()
    }

    public func getDistortionParam09Description(): ?String {
        let value = _directory.getInteger(PanasonicRawDistortionDirectory.TagDistortionParam09) ?? return None
        return Rational(Int64(value), 32678).toString()
    }

    public func getDistortionParam11Description(): ?String {
        let value = _directory.getInteger(PanasonicRawDistortionDirectory.TagDistortionParam11) ?? return None
        return Rational(Int64(value), 32678).toString()
    }
}
