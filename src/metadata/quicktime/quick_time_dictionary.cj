/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class QuickTimeDictionary {
    private static var _dictionary: HashMap<Int32, HashMap<String, String>> = HashMap<Int32, HashMap<String, String>>()

    private static var _majorBrands: HashMap<String, String> = HashMap<String, String>()

    private static var _videoCompressionTypes: HashMap<String, String> = HashMap<String, String>()

    private static var _soundAudioFormats: HashMap<String, String> = HashMap<String, String>()

    private static let _vendorIds: HashMap<String, String> = HashMap<String, String>()

    static init(){
        _dictionary.add(QuickTimeDirectory.TAG_MAJOR_BRAND, _majorBrands)
        _dictionary.add(QuickTimeVideoDirectory.TAG_COMPRESSION_TYPE, _videoCompressionTypes)
        _dictionary.add(QuickTimeSoundDirectory.TAG_AUDIO_FORMAT, _soundAudioFormats)
        _dictionary.add(QuickTimeVideoDirectory.TAG_VENDOR, _vendorIds)
        OtherUtil.initMajorBrandAndVideoAndSoundAndVendorIdMap(_majorBrands,_videoCompressionTypes,_soundAudioFormats,_vendorIds)
    }

    public static func lookup(scope: Int32, lookup: String): ?String {
        if (let Some(v) <- _dictionary.get(scope) && let Some(w) <- v.get(lookup)) {
            return w
        } else {
            return "Unknown"
        }
    }

    public static func setLookup(scope: Int32, lk: String, directory: Directory): Unit {
        if(let Some(v) <- lookup(scope, lk)){
            directory.setString(scope, v)
        }
    }

}
