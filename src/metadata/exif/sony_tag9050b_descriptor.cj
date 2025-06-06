/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class SonyTag9050bDescriptor <: TagDescriptor<SonyTag9050bDirectory> {

    public init(directory: SonyTag9050bDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0039 => return getFlashStatusDescription()
            case 0x0046 => return getSonyExposureTimeDescription()
            case 0x0088 => return getInternalSerialNumberDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getInternalSerialNumberDescription(): ?String {
        let valuees = _directory.getIntArray(SonyTag9050bDirectory.TAG_INTERNAL_SERIAL_NUMBER)
        if (valuees.isNone()) {
            return None
        }
        let values = valuees.getOrThrow()
        let sn = StringBuilder()
        for (value in values) {
            sn.append(value.format("x"))
        }
        return sn.toString()
    }

    public func getSonyExposureTimeDescription(): ?String {
        let values = _directory.getFloatObject(SonyTag9050bDirectory.TAG_SONY_EXPOSURE_TIME)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value == 0.0) {
            return "0"
        }
        return "1/${Int32(0.5 + (1.0 / value))}"
    }

    public func getFlashStatusDescription(): ?String {
        let values = _directory.getInteger(SonyTag9050bDirectory.TAG_FLASH_STATUS)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x00 => return "No flash present"
            case 0x02 => return "Flash inhibited"
            case 0x40 => return "Built-in flash present"
            case 0x41 => return "Built-in flash fired"
            case 0x42 => return "Built-in flash inhibited"
            case 0x80 => return "External flash present"
            case 0x81 => return "External flash fired"
            case _ => return "Unknown (" + value.toString() + ")"
        }
    }
}
