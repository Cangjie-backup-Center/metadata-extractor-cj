/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.photoshop


public class PhotoshopDirectory <: Directory {

    private static let _class_Name = "PhotoshopDirectory"

    public func getClassName():String {
        return _class_Name
    }

    public static let TAG_CHANNELS_ROWS_COLUMNS_DEPTH_MODE                  : Int32 = 0x03E8;
    public static let TAG_MAC_PRINT_INFO                                    : Int32 = 0x03E9;
    public static let TAG_XML                                               : Int32 = 0x03EA;
    public static let TAG_INDEXED_COLOR_TABLE                               : Int32 = 0x03EB;
    public static let TAG_RESOLUTION_INFO                                   : Int32 = 0x03ED;
    public static let TAG_ALPHA_CHANNELS                                    : Int32 = 0x03EE;
    public static let TAG_DISPLAY_INFO_OBSOLETE                             : Int32 = 0x03EF;
    public static let TAG_CAPTION                                           : Int32 = 0x03F0;
    public static let TAG_BORDER_INFORMATION                                : Int32 = 0x03F1;
    public static let TAG_BACKGROUND_COLOR                                  : Int32 = 0x03F2;
    public static let TAG_PRINT_FLAGS                                       : Int32 = 0x03F3;
    public static let TAG_GRAYSCALE_AND_MULTICHANNEL_HALFTONING_INFORMATION : Int32 = 0x03F4;
    public static let TAG_COLOR_HALFTONING_INFORMATION                      : Int32 = 0x03F5;
    public static let TAG_DUOTONE_HALFTONING_INFORMATION                    : Int32 = 0x03F6;
    public static let TAG_GRAYSCALE_AND_MULTICHANNEL_TRANSFER_FUNCTION      : Int32 = 0x03F7;
    public static let TAG_COLOR_TRANSFER_FUNCTIONS                          : Int32 = 0x03F8;
    public static let TAG_DUOTONE_TRANSFER_FUNCTIONS                        : Int32 = 0x03F9;
    public static let TAG_DUOTONE_IMAGE_INFORMATION                         : Int32 = 0x03FA;
    public static let TAG_EFFECTIVE_BLACK_AND_WHITE_VALUES                  : Int32 = 0x03FB;
    // OBSOLETE                                                                     0x03FC
    public static let TAG_EPS_OPTIONS                                       : Int32 = 0x03FD;
    public static let TAG_QUICK_MASK_INFORMATION                            : Int32 = 0x03FE;
    // OBSOLETE                                                                     0x03FF
    public static let TAG_LAYER_STATE_INFORMATION                           : Int32 = 0x0400;
    // Working path (not saved)                                                     0x0401
    public static let TAG_LAYERS_GROUP_INFORMATION                          : Int32 = 0x0402;
    // OBSOLETE                                                                     0x0403
    public static let TAG_IPTC                                              : Int32 = 0x0404;
    public static let TAG_IMAGE_MODE_FOR_RAW_FORMAT_FILES                   : Int32 = 0x0405;
    public static let TAG_JPEG_QUALITY                                      : Int32 = 0x0406;
    public static let TAG_GRID_AND_GUIDES_INFORMATION                       : Int32 = 0x0408;
    public static let TAG_THUMBNAIL_OLD                                     : Int32 = 0x0409;
    public static let TAG_COPYRIGHT                                         : Int32 = 0x040A;
    public static let TAG_URL                                               : Int32 = 0x040B;
    public static let TAG_THUMBNAIL                                         : Int32 = 0x040C;
    public static let TAG_GLOBAL_ANGLE                                      : Int32 = 0x040D;
    // OBSOLETE                                                                     0x040E
    public static let TAG_ICC_PROFILE_BYTES                                 : Int32 = 0x040F;
    public static let TAG_WATERMARK                                         : Int32 = 0x0410;
    public static let TAG_ICC_UNTAGGED_PROFILE                              : Int32 = 0x0411;
    public static let TAG_EFFECTS_VISIBLE                                   : Int32 = 0x0412;
    public static let TAG_SPOT_HALFTONE                                     : Int32 = 0x0413;
    public static let TAG_SEED_NUMBER                                       : Int32 = 0x0414;
    public static let TAG_UNICODE_ALPHA_NAMES                               : Int32 = 0x0415;
    public static let TAG_INDEXED_COLOR_TABLE_COUNT                         : Int32 = 0x0416;
    public static let TAG_TRANSPARENCY_INDEX                                : Int32 = 0x0417;
    public static let TAG_GLOBAL_ALTITUDE                                   : Int32 = 0x0419;
    public static let TAG_SLICES                                            : Int32 = 0x041A;
    public static let TAG_WORKFLOW_URL                                      : Int32 = 0x041B;
    public static let TAG_JUMP_TO_XPEP                                      : Int32 = 0x041C;
    public static let TAG_ALPHA_IDENTIFIERS                                 : Int32 = 0x041D;
    public static let TAG_URL_LIST                                          : Int32 = 0x041E;
    public static let TAG_VERSION                                           : Int32 = 0x0421;
    public static let TAG_EXIF_DATA_1                                       : Int32 = 0x0422;
    public static let TAG_EXIF_DATA_3                                       : Int32 = 0x0423;
    public static let TAG_XMP_DATA                                          : Int32 = 0x0424;
    public static let TAG_CAPTION_DIGEST                                    : Int32 = 0x0425;
    public static let TAG_PRINT_SCALE                                       : Int32 = 0x0426;
    public static let TAG_PIXEL_ASPECT_RATIO                                : Int32 = 0x0428;
    public static let TAG_LAYER_COMPS                                       : Int32 = 0x0429;
    public static let TAG_ALTERNATE_DUOTONE_COLORS                          : Int32 = 0x042A;
    public static let TAG_ALTERNATE_SPOT_COLORS                             : Int32 = 0x042B;
    public static let TAG_LAYER_SELECTION_IDS                               : Int32 = 0x042D;
    public static let TAG_HDR_TONING_INFO                                   : Int32 = 0x042E;
    public static let TAG_PRINT_INFO                                        : Int32 = 0x042F;
    public static let TAG_LAYER_GROUPS_ENABLED_ID                           : Int32 = 0x0430;
    public static let TAG_COLOR_SAMPLERS                                    : Int32 = 0x0431;
    public static let TAG_MEASUREMENT_SCALE                                 : Int32 = 0x0432;
    public static let TAG_TIMELINE_INFORMATION                              : Int32 = 0x0433;
    public static let TAG_SHEET_DISCLOSURE                                  : Int32 = 0x0434;
    public static let TAG_DISPLAY_INFO                                      : Int32 = 0x0435;
    public static let TAG_ONION_SKINS                                       : Int32 = 0x0436;
    public static let TAG_COUNT_INFORMATION                                 : Int32 = 0x0438;
    public static let TAG_PRINT_INFO_2                                      : Int32 = 0x043A;
    public static let TAG_PRINT_STYLE                                       : Int32 = 0x043B;
    public static let TAG_MAC_NSPRINTINFO                                   : Int32 = 0x043C;
    public static let TAG_WIN_DEVMODE                                       : Int32 = 0x043D;
    public static let TAG_AUTO_SAVE_FILE_PATH                               : Int32 = 0x043E;
    public static let TAG_AUTO_SAVE_FORMAT                                  : Int32 = 0x043F;
    public static let TAG_PATH_SELECTION_STATE                              : Int32 = 0x0440;
    // PATH INFO                                                                    0x07D0 -> 0x0BB6
    public static let TAG_CLIPPING_PATH_NAME                                : Int32 = 0x0BB7;
    public static let TAG_ORIGIN_PATH_INFO                                  : Int32 = 0x0BB8;
    // PLUG IN RESOURCES                                                            0x0FA0 -> 0x1387
    public static let TAG_IMAGE_READY_VARIABLES_XML                         : Int32 = 0x1B58;
    public static let TAG_IMAGE_READY_DATA_SETS                             : Int32 = 0x1B59;
    public static let TAG_IMAGE_READY_SELECTED_STATE                        : Int32 = 0x1B5A;
    public static let TAG_IMAGE_READY_7_ROLLOVER                            : Int32 = 0x1B5B;
    public static let TAG_IMAGE_READY_ROLLOVER                              : Int32 = 0x1B5C;
    public static let TAG_IMAGE_READY_SAVE_LAYER_SETTINGS                   : Int32 = 0x1B5D;
    public static let TAG_IMAGE_READY_VERSION                               : Int32 = 0x1B5E;
    public static let TAG_LIGHTROOM_WORKFLOW                                : Int32 = 0x1F40;
    public static let TAG_PRINT_FLAGS_INFO                                  : Int32 = 0x2710;

   

    public static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_CHANNELS_ROWS_COLUMNS_DEPTH_MODE, "Channels, Rows, Columns, Depth, Mode")
        _tagNameMap.add(TAG_MAC_PRINT_INFO, "Mac Print Info")
        _tagNameMap.add(TAG_XML, "XML Data")
        _tagNameMap.add(TAG_INDEXED_COLOR_TABLE, "Indexed Color Table")
        _tagNameMap.add(TAG_RESOLUTION_INFO, "Resolution Info")
        _tagNameMap.add(TAG_ALPHA_CHANNELS, "Alpha Channels")
        _tagNameMap.add(TAG_DISPLAY_INFO_OBSOLETE, "Display Info (Obsolete)")
        _tagNameMap.add(TAG_CAPTION, "Caption")
        _tagNameMap.add(TAG_BORDER_INFORMATION, "Border Information")
        _tagNameMap.add(TAG_BACKGROUND_COLOR, "Background Color")
        _tagNameMap.add(TAG_PRINT_FLAGS, "Print Flags")
        _tagNameMap.add(TAG_GRAYSCALE_AND_MULTICHANNEL_HALFTONING_INFORMATION, "Grayscale and Multichannel Halftoning Information")
        _tagNameMap.add(TAG_COLOR_HALFTONING_INFORMATION, "Color Halftoning Information")
        _tagNameMap.add(TAG_DUOTONE_HALFTONING_INFORMATION, "Duotone Halftoning Information")
        _tagNameMap.add(TAG_GRAYSCALE_AND_MULTICHANNEL_TRANSFER_FUNCTION, "Grayscale and Multichannel Transfer Function")
        _tagNameMap.add(TAG_COLOR_TRANSFER_FUNCTIONS, "Color Transfer Functions")
        _tagNameMap.add(TAG_DUOTONE_TRANSFER_FUNCTIONS, "Duotone Transfer Functions")
        _tagNameMap.add(TAG_DUOTONE_IMAGE_INFORMATION, "Duotone Image Information")
        _tagNameMap.add(TAG_EFFECTIVE_BLACK_AND_WHITE_VALUES, "Effective Black and White Values")
        _tagNameMap.add(TAG_EPS_OPTIONS, "EPS Options")
        _tagNameMap.add(TAG_QUICK_MASK_INFORMATION, "Quick Mask Information")
        _tagNameMap.add(TAG_LAYER_STATE_INFORMATION, "Layer State Information")
        _tagNameMap.add(TAG_LAYERS_GROUP_INFORMATION, "Layers Group Information")
        _tagNameMap.add(TAG_IPTC, "IPTC-NAA Record")
        _tagNameMap.add(TAG_IMAGE_MODE_FOR_RAW_FORMAT_FILES, "Image Mode for Raw Format Files")
        _tagNameMap.add(TAG_JPEG_QUALITY, "JPEG Quality")
        _tagNameMap.add(TAG_GRID_AND_GUIDES_INFORMATION, "Grid and Guides Information")
        _tagNameMap.add(TAG_THUMBNAIL_OLD, "Photoshop 4.0 Thumbnail")
        _tagNameMap.add(TAG_COPYRIGHT, "Copyright Flag")
        _tagNameMap.add(TAG_URL, "URL")
        _tagNameMap.add(TAG_THUMBNAIL, "Thumbnail Data")
        _tagNameMap.add(TAG_GLOBAL_ANGLE, "Global Angle")
        _tagNameMap.add(TAG_ICC_PROFILE_BYTES, "ICC Profile Bytes")
        _tagNameMap.add(TAG_WATERMARK, "Watermark")
        _tagNameMap.add(TAG_ICC_UNTAGGED_PROFILE, "ICC Untagged Profile")
        _tagNameMap.add(TAG_EFFECTS_VISIBLE, "Effects Visible")
        _tagNameMap.add(TAG_SPOT_HALFTONE, "Spot Halftone")
        _tagNameMap.add(TAG_SEED_NUMBER, "Seed Number")
        _tagNameMap.add(TAG_UNICODE_ALPHA_NAMES, "Unicode Alpha Names")
        _tagNameMap.add(TAG_INDEXED_COLOR_TABLE_COUNT, "Indexed Color Table Count")
        _tagNameMap.add(TAG_TRANSPARENCY_INDEX, "Transparency Index")
        _tagNameMap.add(TAG_GLOBAL_ALTITUDE, "Global Altitude")
        _tagNameMap.add(TAG_SLICES, "Slices")
        _tagNameMap.add(TAG_WORKFLOW_URL, "Workflow URL")
        _tagNameMap.add(TAG_JUMP_TO_XPEP, "Jump To XPEP")
        _tagNameMap.add(TAG_ALPHA_IDENTIFIERS, "Alpha Identifiers")
        _tagNameMap.add(TAG_URL_LIST, "URL List")
        _tagNameMap.add(TAG_VERSION, "Version Info")
        _tagNameMap.add(TAG_EXIF_DATA_1, "EXIF Data 1")
        _tagNameMap.add(TAG_EXIF_DATA_3, "EXIF Data 3")
        _tagNameMap.add(TAG_XMP_DATA, "XMP Data")
        _tagNameMap.add(TAG_CAPTION_DIGEST, "Caption Digest")
        _tagNameMap.add(TAG_PRINT_SCALE, "Print Scale")
        _tagNameMap.add(TAG_PIXEL_ASPECT_RATIO, "Pixel Aspect Ratio")
        _tagNameMap.add(TAG_LAYER_COMPS, "Layer Comps")
        _tagNameMap.add(TAG_ALTERNATE_DUOTONE_COLORS, "Alternate Duotone Colors")
        _tagNameMap.add(TAG_ALTERNATE_SPOT_COLORS, "Alternate Spot Colors")
        _tagNameMap.add(TAG_LAYER_SELECTION_IDS, "Layer Selection IDs")
        _tagNameMap.add(TAG_HDR_TONING_INFO, "HDR Toning Info")
        _tagNameMap.add(TAG_PRINT_INFO, "Print Info")
        _tagNameMap.add(TAG_LAYER_GROUPS_ENABLED_ID, "Layer Groups Enabled ID")
        _tagNameMap.add(TAG_COLOR_SAMPLERS, "Color Samplers")
        _tagNameMap.add(TAG_MEASUREMENT_SCALE, "Measurement Scale")
        _tagNameMap.add(TAG_TIMELINE_INFORMATION, "Timeline Information")
        _tagNameMap.add(TAG_SHEET_DISCLOSURE, "Sheet Disclosure")
        _tagNameMap.add(TAG_DISPLAY_INFO, "Display Info")
        _tagNameMap.add(TAG_ONION_SKINS, "Onion Skins")
        _tagNameMap.add(TAG_COUNT_INFORMATION, "Count information")
        _tagNameMap.add(TAG_PRINT_INFO_2, "Print Info 2")
        _tagNameMap.add(TAG_PRINT_STYLE, "Print Style")
        _tagNameMap.add(TAG_MAC_NSPRINTINFO, "Mac NSPrintInfo")
        _tagNameMap.add(TAG_WIN_DEVMODE, "Win DEVMODE")
        _tagNameMap.add(TAG_AUTO_SAVE_FILE_PATH, "Auto Save File Subpath")
        _tagNameMap.add(TAG_AUTO_SAVE_FORMAT, "Auto Save Format")
        _tagNameMap.add(TAG_PATH_SELECTION_STATE, "Subpath Selection State")
        _tagNameMap.add(TAG_CLIPPING_PATH_NAME, "Clipping Path Name")
        _tagNameMap.add(TAG_ORIGIN_PATH_INFO, "Origin Subpath Info")
        _tagNameMap.add(TAG_IMAGE_READY_VARIABLES_XML, "Image Ready Variables XML")
        _tagNameMap.add(TAG_IMAGE_READY_DATA_SETS, "Image Ready Data Sets")
        _tagNameMap.add(TAG_IMAGE_READY_SELECTED_STATE, "Image Ready Selected State")
        _tagNameMap.add(TAG_IMAGE_READY_7_ROLLOVER, "Image Ready 7 Rollover Expanded State")
        _tagNameMap.add(TAG_IMAGE_READY_ROLLOVER, "Image Ready Rollover Expanded State")
        _tagNameMap.add(TAG_IMAGE_READY_SAVE_LAYER_SETTINGS, "Image Ready Save Layer Settings")
        _tagNameMap.add(TAG_IMAGE_READY_VERSION, "Image Ready Version")
        _tagNameMap.add(TAG_LIGHTROOM_WORKFLOW, "Lightroom Workflow")
        _tagNameMap.add(TAG_PRINT_FLAGS_INFO, "Print Flags Information")
    }

    public init() {
        super()
        this.setDescriptor(PhotoshopDescriptor(this))
    }

    public override func getName(): String {
        return "Photoshop"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public func getThumbnailBytes(): ?Array<UInt8> {
        var storedBytes = getByteArray(PhotoshopDirectory.TAG_THUMBNAIL)
        if (storedBytes.isNone()) {
            storedBytes = getByteArray(PhotoshopDirectory.TAG_THUMBNAIL_OLD)
        }

        if (storedBytes.isNone()) {
            return None
        }
        if(let Some(v) <- storedBytes && v.size <= 28){
            if(v.size <= 28){
                return None
            }
            let thumbSize = v.size - 28
            var thumbBytes = Array<UInt8>(thumbSize) { _ => 0 }
            v.copyTo(thumbBytes, 28, 0, thumbSize)
            return thumbBytes
        }
        return None 
    }
}
