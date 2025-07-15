/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public class SamsungType2MakernoteDescriptor <: TagDescriptor<SamsungType2MakernoteDirectory> {
    public init(directory: SamsungType2MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x001 => return getMakernoteVersionDescription()
            case 0x0002 => return getDeviceTypeDescription()
            case 0x0003 => return getSamsungModelIdDescription()
            case 0x0040 => return getRawDataByteOrderDescription()
            case 0x0041 => return getWhiteBalanceSetupDescription()
            case 0x0043 => return getCameraTemperatureDescription()
            case 0x0050 => return getRawDataCFAPatternDescription()
            case 0x0100 => return getFaceDetectDescription()
            case 0x0120 => return getFaceRecognitionDescription()
            case 0xa003 => return getLensTypeDescription()
            case 0xa011 => return getColorSpaceDescription()
            case 0xa012 => return getSmartRangeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getMakernoteVersionDescription(): ?String {
        return getVersionBytesDescription(SamsungType2MakernoteDirectory.TagMakerNoteVersion, 2)
    }

    public func getDeviceTypeDescription(): ?String {
        let value = _directory.getInteger(SamsungType2MakernoteDirectory.TagDeviceType) ?? return None
        match (value) {
            case 0x1000 => return "Compact Digital Camera"
            case 0x2000 => return "High-end NX Camera"
            case 0x3000 => return "HXM Video Camera"
            case 0x12000 => return "Cell Phone"
            case 0x300000 => return "SMX Video Camera"
            case _ => return "Unknown (${value})"
        }
    }

    public func getSamsungModelIdDescription(): ?String {
        let value = _directory.getInteger(SamsungType2MakernoteDirectory.TagSamsungModelId) ?? return None
        match (value) {
            case 0x100101c => return "NX10"
            case 0x1001226 => return "HMX-S15BP"
            case 0x1001233 => return "HMX-Q10"
            case 0x1001234 => return "HMX-H304"
            case 0x100130c => return "NX100"
            case 0x1001327 => return "NX11"
            case 0x170104e => return "ES70, ES71 / VLUU ES70, ES71 / SL600"
            case 0x1701052 => return "ES73 / VLUU ES73 / SL605"
            case 0x1701300 => return "ES28 / VLUU ES28"
            case 0x1701303 => return "ES74,ES75,ES78 / VLUU ES75,ES78"
            case 0x2001046 => return "PL150 / VLUU PL150 / TL210 / PL151"
            case 0x2001311 => return "PL120,PL121 / VLUU PL120,PL121"
            case 0x2001315 => return "PL170,PL171 / VLUUPL170,PL171"
            case 0x200131e => return "PL210, PL211 / VLUU PL210, PL211"
            case 0x2701317 => return "PL20,PL21 / VLUU PL20,PL21"
            case 0x2a0001b => return "WP10 / VLUU WP10 / AQ100"
            case 0x3000000 => return "Various Models (0x3000000)"
            case 0x3a00018 => return "Various Models (0x3a00018)"
            case 0x400101f => return "ST1000 / ST1100 / VLUU ST1000 / CL65"
            case 0x4001022 => return "ST550 / VLUU ST550 / TL225"
            case 0x4001025 => return "Various Models (0x4001025)"
            case 0x400103e => return "VLUU ST5500, ST5500, CL80"
            case 0x4001041 => return "VLUU ST5000, ST5000, TL240"
            case 0x4001043 => return "ST70 / VLUU ST70 / ST71"
            case 0x400130a => return "Various Models (0x400130a)"
            case 0x400130e => return "ST90,ST91 / VLUU ST90,ST91"
            case 0x4001313 => return "VLUU ST95, ST95"
            case 0x4a00015 => return "VLUU ST60"
            case 0x4a0135b => return "ST30, ST65 / VLUU ST65 / ST67"
            case 0x5000000 => return "Various Models (0x5000000)"
            case 0x5001038 => return "Various Models (0x5001038)"
            case 0x500103a => return "WB650 / VLUU WB650 / WB660"
            case 0x500103c => return "WB600 / VLUU WB600 / WB610"
            case 0x500133e => return "WB150 / WB150F / WB152 / WB152F / WB151"
            case 0x5a0000f => return "WB5000 / HZ25W"
            case 0x6001036 => return "EX1"
            case 0x700131c => return "VLUU SH100, SH100"
            case 0x27127002 => return "SMX - C20N"
            case _ => return "Unknown (${value})"
        }
    }

    public func getRawDataByteOrderDescription(): ?String {
        return getIndexedDescription(SamsungType2MakernoteDirectory.TagRawDataByteOrder,
            ["Little-endian (Intel)", "Big-endian (Motorola)"])
    }

    public func getWhiteBalanceSetupDescription(): ?String {
        return getIndexedDescription(SamsungType2MakernoteDirectory.TagWhiteBalanceSetup, ["Auto", "Manual"])
    }

    public func getCameraTemperatureDescription(): ?String {
        return getFormattedInt(SamsungType2MakernoteDirectory.TagCameraTemperature, " C")
    }

    public func getRawDataCFAPatternDescription(): ?String {
        let value = _directory.getInteger(SamsungType2MakernoteDirectory.TagRawDataCFAPattern) ?? return None
        match (value) {
            case 0 => return "Unchanged"
            case 1 => return "Swap"
            case 65535 => return "Roll"
            case _ => return "Unknown (${value})"
        }
    }

    public func getFaceDetectDescription(): ?String {
        return getIndexedDescription(SamsungType2MakernoteDirectory.TagFaceDetect, ["Off", "On"])
    }

    public func getFaceRecognitionDescription(): ?String {
        return getIndexedDescription(SamsungType2MakernoteDirectory.TagFaceRecognition, ["Off", "On"])
    }

    public func getLensTypeDescription(): ?String {
        return getIndexedDescription(SamsungType2MakernoteDirectory.TagLensType,
            ["Built-in or Manual Lens", "Samsung NX 30mm F2 Pancake", "Samsung NX 18-55mm F3.5-5.6 OIS",
                "Samsung NX 50-200mm F4-5.6 ED OIS", "Samsung NX 20-50mm F3.5-5.6 ED", "Samsung NX 20mm F2.8 Pancake",
                "Samsung NX 18-200mm F3.5-6.3 ED OIS", "Samsung NX 60mm F2.8 Macro ED OIS SSA",
                "Samsung NX 16mm F2.4 Pancake", "Samsung NX 85mm F1.4 ED SSA", "Samsung NX 45mm F1.8",
                "Samsung NX 45mm F1.8 2D/3D", "Samsung NX 12-24mm F4-5.6 ED", "Samsung NX 16-50mm F2-2.8 S ED OIS",
                "Samsung NX 10mm F3.5 Fisheye", "Samsung NX 16-50mm F3.5-5.6 Power Zoom ED OIS", "null", "null", "null",
                "null", "Samsung NX 50-150mm F2.8 S ED OIS", "Samsung NX 300mm F2.8 ED OIS"])
    }

    public func getColorSpaceDescription(): ?String {
        return getIndexedDescription(SamsungType2MakernoteDirectory.TagColorSpace, ["sRGB", "Adobe RGB"])
    }

    public func getSmartRangeDescription(): ?String {
        return getIndexedDescription(SamsungType2MakernoteDirectory.TagSmartRange, ["Off", "On"])
    }
}
