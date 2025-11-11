/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.icc
import metadata_extractor4cj.metadata.*
import std.collection.*


public class IccDirectory <: Directory {

    private static let _class_Name = "IccDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_PROFILE_BYTE_COUNT : Int32 = 0

    public static let TAG_CMM_TYPE : Int32 = 4

    public static let TAG_PROFILE_VERSION : Int32 = 8

    public static let TAG_PROFILE_CLASS : Int32 = 12

    public static let TAG_COLOR_SPACE : Int32 = 16

    public static let TAG_PROFILE_CONNECTION_SPACE : Int32 = 20

    public static let TAG_PROFILE_DATETIME : Int32 = 24

    public static let TAG_SIGNATURE : Int32 = 36

    public static let TAG_PLATFORM : Int32 = 40

    public static let TAG_CMM_FLAGS : Int32 = 44

    public static let TAG_DEVICE_MAKE : Int32 = 48

    public static let TAG_DEVICE_MODEL : Int32 = 52

    public static let TAG_DEVICE_ATTR : Int32 = 56

    public static let TAG_RENDERING_INTENT : Int32 = 64

    public static let TAG_XYZ_VALUES : Int32 = 68

    public static let TAG_PROFILE_CREATOR : Int32 = 80

    public static let TAG_TAG_COUNT : Int32 = 128

    public static let TAG_TAG_A2B0 : Int32 = 0x41324230

    public static let TAG_TAG_A2B1 : Int32 = 0x41324231

    public static let TAG_TAG_A2B2 : Int32 = 0x41324232

    public static let TAG_TAG_bXYZ : Int32 = 0x6258595A

    public static let TAG_TAG_bTRC : Int32 = 0x62545243

    public static let TAG_TAG_B2A0 : Int32 = 0x42324130

    public static let TAG_TAG_B2A1 : Int32 = 0x42324131

    public static let TAG_TAG_B2A2 : Int32 = 0x42324132

    public static let TAG_TAG_calt : Int32 = 0x63616C74

    public static let TAG_TAG_targ : Int32 = 0x74617267

    public static let TAG_TAG_chad : Int32 = 0x63686164

    public static let TAG_TAG_chrm : Int32 = 0x6368726D

    public static let TAG_TAG_cprt : Int32 = 0x63707274

    public static let TAG_TAG_crdi : Int32 = 0x63726469

    public static let TAG_TAG_dmnd : Int32 = 0x646D6E64

    public static let TAG_TAG_dmdd : Int32 = 0x646D6464

    public static let TAG_TAG_devs : Int32 = 0x64657673

    public static let TAG_TAG_gamt : Int32 = 0x67616D74

    public static let TAG_TAG_kTRC : Int32 = 0x6B545243

    public static let TAG_TAG_gXYZ : Int32 = 0x6758595A

    public static let TAG_TAG_gTRC : Int32 = 0x67545243

    public static let TAG_TAG_lumi : Int32 = 0x6C756D69

    public static let TAG_TAG_meas : Int32 = 0x6D656173

    public static let TAG_TAG_bkpt : Int32 = 0x626B7074

    public static let TAG_TAG_wtpt : Int32 = 0x77747074

    public static let TAG_TAG_ncol : Int32 = 0x6E636F6C

    public static let TAG_TAG_ncl2 : Int32 = 0x6E636C32

    public static let TAG_TAG_resp : Int32 = 0x72657370

    public static let TAG_TAG_pre0 : Int32 = 0x70726530

    public static let TAG_TAG_pre1 : Int32 = 0x70726531

    public static let TAG_TAG_pre2 : Int32 = 0x70726532

    public static let TAG_TAG_desc : Int32 = 0x64657363

    public static let TAG_TAG_pseq : Int32 = 0x70736571

    public static let TAG_TAG_psd0 : Int32 = 0x70736430

    public static let TAG_TAG_psd1 : Int32 = 0x70736431

    public static let TAG_TAG_psd2 : Int32 = 0x70736432

    public static let TAG_TAG_psd3 : Int32 = 0x70736433

    public static let TAG_TAG_ps2s : Int32 = 0x70733273

    public static let TAG_TAG_ps2i : Int32 = 0x70733269

    public static let TAG_TAG_rXYZ : Int32 = 0x7258595A

    public static let TAG_TAG_rTRC : Int32 = 0x72545243

    public static let TAG_TAG_scrd : Int32 = 0x73637264

    public static let TAG_TAG_scrn : Int32 = 0x7363726E

    public static let TAG_TAG_tech : Int32 = 0x74656368

    public static let TAG_TAG_bfd : Int32 = 0x62666420

    public static let TAG_TAG_vued : Int32 = 0x76756564

    public static let TAG_TAG_view : Int32 = 0x76696577

    public static let TAG_TAG_aabg : Int32 = 0x61616267

    public static let TAG_TAG_aagg : Int32 = 0x61616767

    public static let TAG_TAG_aarg : Int32 = 0x61617267

    public static let TAG_TAG_mmod : Int32 = 0x6D6D6F64

    public static let TAG_TAG_ndin : Int32 = 0x6E64696E

    public static let TAG_TAG_vcgt : Int32 = 0x76636774

    public static let TAG_APPLE_MULTI_LANGUAGE_PROFILE_NAME : Int32 = 0x6473636d

    private static let _tagNameMap:HashMap<Int32, String> = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_PROFILE_BYTE_COUNT, "Profile Size")
        _tagNameMap.add(TAG_CMM_TYPE, "CMM Type")
        _tagNameMap.add(TAG_PROFILE_VERSION, "Version")
        _tagNameMap.add(TAG_PROFILE_CLASS, "Class")
        _tagNameMap.add(TAG_COLOR_SPACE, "Color space")
        _tagNameMap.add(TAG_PROFILE_CONNECTION_SPACE, "Profile Connection Space")
        _tagNameMap.add(TAG_PROFILE_DATETIME, "Profile Date/Time")
        _tagNameMap.add(TAG_SIGNATURE, "Signature")
        _tagNameMap.add(TAG_PLATFORM, "Primary Platform")
        _tagNameMap.add(TAG_CMM_FLAGS, "CMM Flags")
        _tagNameMap.add(TAG_DEVICE_MAKE, "Device manufacturer")
        _tagNameMap.add(TAG_DEVICE_MODEL, "Device model")
        _tagNameMap.add(TAG_DEVICE_ATTR, "Device attributes")
        _tagNameMap.add(TAG_RENDERING_INTENT, "Rendering Intent")
        _tagNameMap.add(TAG_XYZ_VALUES, "XYZ values")
        _tagNameMap.add(TAG_PROFILE_CREATOR, "Profile Creator")
        _tagNameMap.add(TAG_TAG_COUNT, "Tag Count")
        _tagNameMap.add(TAG_TAG_A2B0, "AToB 0")
        _tagNameMap.add(TAG_TAG_A2B1, "AToB 1")
        _tagNameMap.add(TAG_TAG_A2B2, "AToB 2")
        _tagNameMap.add(TAG_TAG_bXYZ, "Blue Colorant")
        _tagNameMap.add(TAG_TAG_bTRC, "Blue TRC")
        _tagNameMap.add(TAG_TAG_B2A0, "BToA 0")
        _tagNameMap.add(TAG_TAG_B2A1, "BToA 1")
        _tagNameMap.add(TAG_TAG_B2A2, "BToA 2")
        _tagNameMap.add(TAG_TAG_calt, "Calibration Date/Time")
        _tagNameMap.add(TAG_TAG_targ, "Char Target")
        _tagNameMap.add(TAG_TAG_chad, "Chromatic Adaptation")
        _tagNameMap.add(TAG_TAG_chrm, "Chromaticity")
        _tagNameMap.add(TAG_TAG_cprt, "Profile Copyright")
        _tagNameMap.add(TAG_TAG_crdi, "CrdInfo")
        _tagNameMap.add(TAG_TAG_dmnd, "Device Mfg Description")
        _tagNameMap.add(TAG_TAG_dmdd, "Device Model Description")
        _tagNameMap.add(TAG_TAG_devs, "Device Settings")
        _tagNameMap.add(TAG_TAG_gamt, "Gamut")
        _tagNameMap.add(TAG_TAG_kTRC, "Gray TRC")
        _tagNameMap.add(TAG_TAG_gXYZ, "Green Colorant")
        _tagNameMap.add(TAG_TAG_gTRC, "Green TRC")
        _tagNameMap.add(TAG_TAG_lumi, "Luminance")
        _tagNameMap.add(TAG_TAG_meas, "Measurement")
        _tagNameMap.add(TAG_TAG_bkpt, "Media Black Point")
        _tagNameMap.add(TAG_TAG_wtpt, "Media White Point")
        _tagNameMap.add(TAG_TAG_ncol, "Named Color")
        _tagNameMap.add(TAG_TAG_ncl2, "Named Color 2")
        _tagNameMap.add(TAG_TAG_resp, "Output Response")
        _tagNameMap.add(TAG_TAG_pre0, "Preview 0")
        _tagNameMap.add(TAG_TAG_pre1, "Preview 1")
        _tagNameMap.add(TAG_TAG_pre2, "Preview 2")
        _tagNameMap.add(TAG_TAG_desc, "Profile Description")
        _tagNameMap.add(TAG_TAG_pseq, "Profile Sequence Description")
        _tagNameMap.add(TAG_TAG_psd0, "Ps2 CRD 0")
        _tagNameMap.add(TAG_TAG_psd1, "Ps2 CRD 1")
        _tagNameMap.add(TAG_TAG_psd2, "Ps2 CRD 2")
        _tagNameMap.add(TAG_TAG_psd3, "Ps2 CRD 3")
        _tagNameMap.add(TAG_TAG_ps2s, "Ps2 CSA")
        _tagNameMap.add(TAG_TAG_ps2i, "Ps2 Rendering Intent")
        _tagNameMap.add(TAG_TAG_rXYZ, "Red Colorant")
        _tagNameMap.add(TAG_TAG_rTRC, "Red TRC")
        _tagNameMap.add(TAG_TAG_scrd, "Screening Desc")
        _tagNameMap.add(TAG_TAG_scrn, "Screening")
        _tagNameMap.add(TAG_TAG_tech, "Technology")
        _tagNameMap.add(TAG_TAG_bfd, "Ucrbg")
        _tagNameMap.add(TAG_TAG_vued, "Viewing Conditions Description")
        _tagNameMap.add(TAG_TAG_view, "Viewing Conditions")
        _tagNameMap.add(TAG_TAG_aabg, "Blue Parametric TRC")
        _tagNameMap.add(TAG_TAG_aagg, "Green Parametric TRC")
        _tagNameMap.add(TAG_TAG_aarg, "Red Parametric TRC")
        _tagNameMap.add(TAG_TAG_mmod, "Make And Model")
        _tagNameMap.add(TAG_TAG_ndin, "Native Display Information")
        _tagNameMap.add(TAG_TAG_vcgt, "Video Card Gamma")
        _tagNameMap.add(TAG_APPLE_MULTI_LANGUAGE_PROFILE_NAME, "Apple Multi-language Profile Name")
    }

    public init() {
        super()
        this.setDescriptor(IccDescriptor(this))
    }

    public override func getName(): String {
        return "ICC Profile"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
