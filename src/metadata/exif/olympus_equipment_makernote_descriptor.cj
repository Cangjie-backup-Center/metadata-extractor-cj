/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusEquipmentMakernoteDescriptor <: TagDescriptor<OlympusEquipmentMakernoteDirectory> {
    
    private static let _class_Name = "OlympusEquipmentMakernoteDescriptor"

    public func getClassName():String {
        return _class_Name
    }
    
    public init(directory: OlympusEquipmentMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getEquipmentVersionDescription()
            case 0x0100 => return getCameraType2Description()
            case 0x0103 => return getFocalPlaneDiagonalDescription()
            case 0x0104 => return getBodyFirmwareVersionDescription()
            case 0x0201 => return getLensTypeDescription()
            case 0x0204 => return getLensFirmwareVersionDescription()
            case 0x0205 => return getMaxApertureAtMinFocalDescription()
            case 0x0206 => return getMaxApertureAtMaxFocalDescription()
            case 0x020A => return getMaxApertureDescription()
            case 0x020B => return getLensPropertiesDescription()
            case 0x0301 => return getExtenderDescription()
            case 0x1000 => return getFlashTypeDescription()
            case 0x1001 => return getFlashModelDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getEquipmentVersionDescription(): ?String {
        return getVersionBytesDescription(OlympusEquipmentMakernoteDirectory.TAG_EQUIPMENT_VERSION, 4)
    }

    public func getCameraType2Description(): ?String {
        if(let Some(cameratype) <- _directory.getString(OlympusEquipmentMakernoteDirectory.TAG_CAMERA_TYPE_2)){
            return OlympusMakernoteDirectory.OlympusCameraTypes.get(cameratype)  
        }
        return None
    }

    public func getFocalPlaneDiagonalDescription(): ?String {
        if(let Some(v) <- _directory.getString(OlympusEquipmentMakernoteDirectory.TAG_FOCAL_PLANE_DIAGONAL)){
            return "${v} mm"
        }
        return None
    }

    public func getBodyFirmwareVersionDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusEquipmentMakernoteDirectory.TAG_BODY_FIRMWARE_VERSION)){
            let hex = "${value.format("#4X").replace("X","0")}"
            return "${hex[0..hex.size-3]}.${hex[hex.size-3..]}"
        }
        return None
    }

    public func getLensTypeDescription(): ?String {
        if(let Some(str) <- _directory.getString(OlympusEquipmentMakernoteDirectory.TAG_LENS_TYPE)){
            let values = str.split(" ")
            if (Int64(values.size) < 6) {
                return None
            }
            try {
                let num1 = Int64.parse(values[0])
                let num2 = Int64.parse(values[2])
                let num3 = Int64.parse(values[3])
                return _olympusLensTypes.get("${num1.format("#X")} ${num2.format("#02X")} ${num3.format("#02X")}")
            } catch (e: IllegalArgumentException ) {
                return None
            }
        }
        return None
    }

    public func getLensFirmwareVersionDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusEquipmentMakernoteDirectory.TAG_LENS_FIRMWARE_VERSION)){
            let hex = "${value.format("#4x")}"
            return "${hex[0..hex.size-3]}.${hex[hex.size-3..]}"
        }
        return None
    }

    public func getMaxApertureAtMinFocalDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusEquipmentMakernoteDirectory.TAG_MAX_APERTURE_AT_MIN_FOCAL)){
            return OtherUtil.decimalFormat(Float64(value),"0.#")
        }
        return None
    }

    public func getMaxApertureAtMaxFocalDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusEquipmentMakernoteDirectory.TAG_MAX_APERTURE_AT_MAX_FOCAL)){
            return OtherUtil.decimalFormat(CalcMaxAperture(Int64(value)),"0.#")
        }
        return None
    }

    public func getMaxApertureDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusEquipmentMakernoteDirectory.TAG_MAX_APERTURE)){
            return OtherUtil.decimalFormat(CalcMaxAperture(Int64(value)),"0.#")
        }
        return None
    }

    private static func CalcMaxAperture(value: Int64): Float64 {
        return pow(Float64(sqrt(2.0)), Float64(value) / 256.0)
    }

    public func getLensPropertiesDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusEquipmentMakernoteDirectory.TAG_LENS_PROPERTIES)){
            return "${value.format("#4x")}"
        }
        return None
    }

    public func getExtenderDescription(): ?String {
        if(let Some(str) <- _directory.getString(OlympusEquipmentMakernoteDirectory.TAG_EXTENDER)){
            let values = str.split(" ")
            if (values.size < 6) {
                return None
            }
            try {
                let num1 = Int64.parse(values[0])
                let num2 = Int64.parse(values[2])
                let extenderType ="${num1.format("#X")} ${num2.format("#02X")}"
                return _olympusExtenderTypes.get(extenderType)
            } catch (e: IllegalArgumentException) {
                return None
            }
        }
        return None
    }

    public func getFlashTypeDescription(): ?String {
        return getIndexedDescription(OlympusEquipmentMakernoteDirectory.TAG_FLASH_TYPE, ["None", "Simple E-System", "E-System"])
    }

    public func getFlashModelDescription(): ?String {
        return getIndexedDescription(OlympusEquipmentMakernoteDirectory.TAG_FLASH_MODEL, ["None", "FL-20", "FL-50", "RF-11", "TF-22", "FL-36", "FL-50R", "FL-36R"])
    }

    private static let _olympusLensTypes = HashMap<String, String>()

    private static let _olympusExtenderTypes = HashMap<String, String>()

    static init(){
        _olympusLensTypes.add("0 00 00", "None")
        _olympusLensTypes.add("0 01 00", "Olympus Zuiko Digital ED 50mm F2.0 Macro")
        _olympusLensTypes.add("0 01 01", "Olympus Zuiko Digital 40-150mm F3.5-4.5")
        _olympusLensTypes.add("0 02 00", "Olympus Zuiko Digital ED 14-42mm F3.5-5.6")
        _olympusLensTypes.add("0 02 10", "Olympus M.Zuiko Digital 17mm F2.8 Pancake")
        _olympusLensTypes.add("0 03 00", "Olympus Zuiko Digital ED 300mm F2.8")
        _olympusLensTypes.add("0 03 10", "Olympus M.Zuiko Digital ED 14-150mm F4.0-5.6 [II]")
        _olympusLensTypes.add("0 04 10", "Olympus M.Zuiko Digital 9-18mm F4.0-5.6")
        _olympusLensTypes.add("0 05 00", "Olympus Zuiko Digital 150mm F2.8")
        _olympusLensTypes.add("0 05 01", "Olympus Zuiko Digital Pro ED 90-250mm F2.8")
        _olympusLensTypes.add("0 05 10", "Olympus M.Zuiko Digital ED 14-42mm F3.5-5.6 L")
        _olympusLensTypes.add("0 06 00", "Olympus Zuiko Digital ED 50-200mm F2.8-3.5")
        _olympusLensTypes.add("0 06 01", "Olympus Zuiko Digital ED 8mm F3.5 Fisheye")
        _olympusLensTypes.add("0 06 10", "Olympus M.Zuiko Digital ED 40-150mm F4.0-5.6")
        _olympusLensTypes.add("0 07 00", "Olympus Zuiko Digital 11-22mm F2.8-3.5")
        _olympusLensTypes.add("0 07 01", "Olympus Zuiko Digital 18-180mm F3.5-6.3")
        _olympusLensTypes.add("0 07 10", "Olympus M.Zuiko Digital ED 12mm F2.0")
        _olympusLensTypes.add("0 08 01", "Olympus Zuiko Digital 70-300mm F4.0-5.6")
        _olympusLensTypes.add("0 08 10", "Olympus M.Zuiko Digital ED 75-300mm F4.8-6.7")
        _olympusLensTypes.add("0 09 10", "Olympus M.Zuiko Digital 14-42mm F3.5-5.6 II")
        _olympusLensTypes.add("0 10 01", "Kenko Tokina Reflex 300mm F6.3 MF Macro")
        _olympusLensTypes.add("0 10 10", "Olympus M.Zuiko Digital ED 12-50mm F3.5-6.3 EZ")
        _olympusLensTypes.add("0 11 10", "Olympus M.Zuiko Digital 45mm F1.8")
        _olympusLensTypes.add("0 12 10", "Olympus M.Zuiko Digital 60mm F2.8 Macro")
        _olympusLensTypes.add("0 13 10", "Olympus M.Zuiko Digital 14-42mm F3.5-5.6 II R")
        _olympusLensTypes.add("0 14 10", "Olympus M.Zuiko Digital ED 40-150mm F4.0-5.6 R")
        _olympusLensTypes.add("0 15 00", "Olympus Zuiko Digital ED 7-14mm F4.0")
        _olympusLensTypes.add("0 15 10", "Olympus M.Zuiko Digital ED 75mm F1.8")
        _olympusLensTypes.add("0 16 10", "Olympus M.Zuiko Digital 17mm F1.8")
        _olympusLensTypes.add("0 17 00", "Olympus Zuiko Digital Pro ED 35-100mm F2.0")
        _olympusLensTypes.add("0 18 00", "Olympus Zuiko Digital 14-45mm F3.5-5.6")
        _olympusLensTypes.add("0 18 10", "Olympus M.Zuiko Digital ED 75-300mm F4.8-6.7 II")
        _olympusLensTypes.add("0 19 10", "Olympus M.Zuiko Digital ED 12-40mm F2.8 Pro")
        _olympusLensTypes.add("0 20 00", "Olympus Zuiko Digital 35mm F3.5 Macro")
        _olympusLensTypes.add("0 20 10", "Olympus M.Zuiko Digital 40-150mm F2.8 Pro")
        _olympusLensTypes.add("0 21 10", "Olympus M.Zuiko Digital ED 14-42mm F3.5-5.6 EZ")
        _olympusLensTypes.add("0 22 00", "Olympus Zuiko Digital 17.5-45mm F3.5-5.6")
        _olympusLensTypes.add("0 22 10", "Olympus M.Zuiko Digital 25mm F1.8")
        _olympusLensTypes.add("0 23 00", "Olympus Zuiko Digital ED 14-42mm F3.5-5.6")
        _olympusLensTypes.add("0 23 10", "Olympus M.Zuiko Digital ED 7-14mm F2.8 Pro")
        _olympusLensTypes.add("0 24 00", "Olympus Zuiko Digital ED 40-150mm F4.0-5.6")
        _olympusLensTypes.add("0 24 10", "Olympus M.Zuiko Digital ED 300mm F4.0 IS Pro")
        _olympusLensTypes.add("0 25 10", "Olympus M.Zuiko Digital ED 8mm F1.8 Fisheye Pro")
        _olympusLensTypes.add("0 30 00", "Olympus Zuiko Digital ED 50-200mm F2.8-3.5 SWD")
        _olympusLensTypes.add("0 31 00", "Olympus Zuiko Digital ED 12-60mm F2.8-4.0 SWD")
        _olympusLensTypes.add("0 32 00", "Olympus Zuiko Digital ED 14-35mm F2.0 SWD")
        _olympusLensTypes.add("0 33 00", "Olympus Zuiko Digital 25mm F2.8")
        _olympusLensTypes.add("0 34 00", "Olympus Zuiko Digital ED 9-18mm F4.0-5.6")
        _olympusLensTypes.add("0 35 00", "Olympus Zuiko Digital 14-54mm F2.8-3.5 II")
        _olympusLensTypes.add("1 01 00", "Sigma 18-50mm F3.5-5.6 DC")
        _olympusLensTypes.add("1 01 10", "Sigma 30mm F2.8 EX DN")
        _olympusLensTypes.add("1 02 00", "Sigma 55-200mm F4.0-5.6 DC")
        _olympusLensTypes.add("1 02 10", "Sigma 19mm F2.8 EX DN")
        _olympusLensTypes.add("1 03 00", "Sigma 18-125mm F3.5-5.6 DC")
        _olympusLensTypes.add("1 03 10", "Sigma 30mm F2.8 DN | A")
        _olympusLensTypes.add("1 04 00", "Sigma 18-125mm F3.5-5.6 DC")
        _olympusLensTypes.add("1 04 10", "Sigma 19mm F2.8 DN | A")
        _olympusLensTypes.add("1 05 00", "Sigma 30mm F1.4 EX DC HSM")
        _olympusLensTypes.add("1 05 10", "Sigma 60mm F2.8 DN | A")
        _olympusLensTypes.add("1 06 00", "Sigma APO 50-500mm F4.0-6.3 EX DG HSM")
        _olympusLensTypes.add("1 07 00", "Sigma Macro 105mm F2.8 EX DG")
        _olympusLensTypes.add("1 08 00", "Sigma APO Macro 150mm F2.8 EX DG HSM")
        _olympusLensTypes.add("1 09 00", "Sigma 18-50mm F2.8 EX DC Macro")
        _olympusLensTypes.add("1 10 00", "Sigma 24mm F1.8 EX DG Aspherical Macro")
        _olympusLensTypes.add("1 11 00", "Sigma APO 135-400mm F4.5-5.6 DG")
        _olympusLensTypes.add("1 12 00", "Sigma APO 300-800mm F5.6 EX DG HSM")
        _olympusLensTypes.add("1 13 00", "Sigma 30mm F1.4 EX DC HSM")
        _olympusLensTypes.add("1 14 00", "Sigma APO 50-500mm F4.0-6.3 EX DG HSM")
        _olympusLensTypes.add("1 15 00", "Sigma 10-20mm F4.0-5.6 EX DC HSM")
        _olympusLensTypes.add("1 16 00", "Sigma APO 70-200mm F2.8 II EX DG Macro HSM")
        _olympusLensTypes.add("1 17 00", "Sigma 50mm F1.4 EX DG HSM")
        _olympusLensTypes.add("2 01 00", "Leica D Vario Elmarit 14-50mm F2.8-3.5 Asph.")
        _olympusLensTypes.add("2 01 10", "Lumix G Vario 14-45mm F3.5-5.6 Asph. Mega OIS")
        _olympusLensTypes.add("2 02 00", "Leica D Summilux 25mm F1.4 Asph.")
        _olympusLensTypes.add("2 02 10", "Lumix G Vario 45-200mm F4.0-5.6 Mega OIS")
        _olympusLensTypes.add("2 03 00", "Leica D Vario Elmar 14-50mm F3.8-5.6 Asph. Mega OIS")
        _olympusLensTypes.add("2 03 01", "Leica D Vario Elmar 14-50mm F3.8-5.6 Asph.")
        _olympusLensTypes.add("2 03 10", "Lumix G Vario HD 14-140mm F4.0-5.8 Asph. Mega OIS")
        _olympusLensTypes.add("2 04 00", "Leica D Vario Elmar 14-150mm F3.5-5.6")
        _olympusLensTypes.add("2 04 10", "Lumix G Vario 7-14mm F4.0 Asph.")
        _olympusLensTypes.add("2 05 10", "Lumix G 20mm F1.7 Asph.")
        _olympusLensTypes.add("2 06 10", "Leica DG Macro-Elmarit 45mm F2.8 Asph. Mega OIS")
        _olympusLensTypes.add("2 07 10", "Lumix G Vario 14-42mm F3.5-5.6 Asph. Mega OIS")
        _olympusLensTypes.add("2 08 10", "Lumix G Fisheye 8mm F3.5")
        _olympusLensTypes.add("2 09 10", "Lumix G Vario 100-300mm F4.0-5.6 Mega OIS")
        _olympusLensTypes.add("2 10 10", "Lumix G 14mm F2.5 Asph.")
        _olympusLensTypes.add("2 11 10", "Lumix G 12.5mm F12 3D")
        _olympusLensTypes.add("2 12 10", "Leica DG Summilux 25mm F1.4 Asph.")
        _olympusLensTypes.add("2 13 10", "Lumix G X Vario PZ 45-175mm F4.0-5.6 Asph. Power OIS")
        _olympusLensTypes.add("2 14 10", "Lumix G X Vario PZ 14-42mm F3.5-5.6 Asph. Power OIS")
        _olympusLensTypes.add("2 15 10", "Lumix G X Vario 12-35mm F2.8 Asph. Power OIS")
        _olympusLensTypes.add("2 16 10", "Lumix G Vario 45-150mm F4.0-5.6 Asph. Mega OIS")
        _olympusLensTypes.add("2 17 10", "Lumix G X Vario 35-100mm F2.8 Power OIS")
        _olympusLensTypes.add("2 18 10", "Lumix G Vario 14-42mm F3.5-5.6 II Asph. Mega OIS")
        _olympusLensTypes.add("2 19 10", "Lumix G Vario 14-140mm F3.5-5.6 Asph. Power OIS")
        _olympusLensTypes.add("2 20 10", "Lumix G Vario 12-32mm F3.5-5.6 Asph. Mega OIS")
        _olympusLensTypes.add("2 21 10", "Leica DG Nocticron 42.5mm F1.2 Asph. Power OIS")
        _olympusLensTypes.add("2 22 10", "Leica DG Summilux 15mm F1.7 Asph.")
        _olympusLensTypes.add("2 23 10", "Lumix G Vario 35-100mm F4.0-5.6 Asph. Mega OIS")
        _olympusLensTypes.add("2 24 10", "Lumix G Macro 30mm F2.8 Asph. Mega OIS")
        _olympusLensTypes.add("2 25 10", "Lumix G 42.5mm F1.7 Asph. Power OIS")
        _olympusLensTypes.add("3 01 00", "Leica D Vario Elmarit 14-50mm F2.8-3.5 Asph.")
        _olympusLensTypes.add("3 02 00", "Leica D Summilux 25mm F1.4 Asph.")
        _olympusLensTypes.add("5 01 10", "Tamron 14-150mm F3.5-5.8 Di III")
        _olympusExtenderTypes.add("0 00", "None")
        _olympusExtenderTypes.add("0 04", "Olympus Zuiko Digital EC-14 1.4x Teleconverter")
        _olympusExtenderTypes.add("0 08", "Olympus EX-25 Extension Tube")
        _olympusExtenderTypes.add("0 10", "Olympus Zuiko Digital EC-20 2.0x Teleconverter")
    }
}