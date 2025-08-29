/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import std.collection.*
import metadata_extractor4cj.tools.*


public class Mp4Dictionary {

    private static var _dictionary: HashMap<Int32, HashMap<String, String>> = HashMap<Int32, HashMap<String, String>>()

    private static var _majorBrands: HashMap<String, String> = HashMap<String, String>()

    private static var _videoCompressionTypes: HashMap<String, String> = HashMap<String, String>()

    private static var _soundAudioFormats: HashMap<String, String> = HashMap<String, String>()

    private static var _vendorIds: HashMap<String, String> = HashMap<String, String>()

    static init(){
        _dictionary.add(Mp4Directory.TAG_MAJOR_BRAND, _majorBrands)
        _dictionary.add(Mp4VideoDirectory.TAG_COMPRESSION_TYPE, _videoCompressionTypes)
        _dictionary.add(Mp4SoundDirectory.TAG_AUDIO_FORMAT, _soundAudioFormats)
        _dictionary.add(Mp4VideoDirectory.TAG_VENDOR, _vendorIds)
        OtherUtil.initMajorBrandAndVideoAndSoundAndVendorIdMap(_majorBrands,_videoCompressionTypes,_soundAudioFormats,_vendorIds)
    }

    public static func lookup(scope: Int32, lk: String): String {
        if(let Some(s) <- _dictionary.get(scope) && let Some(v) <- s.get(lk)){
            return v
        }else{
            "Unknown"
        }
    }

    public static func setLookup(scope: Int32, lk: String, directory: Mp4Directory): Unit {
        let results = lookup(scope, lk)
        directory.setString(scope, results)
    }
}