/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public class QuickTimeTypeChecker <: TypeChecker {

    private static let _ftypMap: HashMap<String, FileType> = HashMap<String, FileType>()

    static init(){
        _ftypMap.add("moov", FileType.QuickTime)
        _ftypMap.add("wide", FileType.QuickTime)
        _ftypMap.add("mdat", FileType.QuickTime)
        _ftypMap.add("free", FileType.QuickTime)
        _ftypMap.add("qt  ", FileType.QuickTime)
        _ftypMap.add("3g2a", FileType.QuickTime)
        _ftypMap.add("3gp5", FileType.Mp4)
        _ftypMap.add("avc1", FileType.Mp4)
        _ftypMap.add("iso2", FileType.Mp4)
        _ftypMap.add("isom", FileType.Mp4)
        _ftypMap.add("M4A ", FileType.Mp4)
        _ftypMap.add("M4B ", FileType.Mp4)
        _ftypMap.add("M4P ", FileType.Mp4)
        _ftypMap.add("M4V ", FileType.Mp4)
        _ftypMap.add("M4VH", FileType.Mp4)
        _ftypMap.add("M4VP", FileType.Mp4)
        _ftypMap.add("mmp4", FileType.Mp4)
        _ftypMap.add("mp41", FileType.Mp4)
        _ftypMap.add("mp42", FileType.Mp4)
        _ftypMap.add("mp71", FileType.Mp4)
        _ftypMap.add("MSNV", FileType.Mp4)
        _ftypMap.add("NDAS", FileType.Mp4)
        _ftypMap.add("NDSC", FileType.Mp4)
        _ftypMap.add("NDSH", FileType.Mp4)
        _ftypMap.add("NDSM", FileType.Mp4)
        _ftypMap.add("NDSP", FileType.Mp4)
        _ftypMap.add("NDSS", FileType.Mp4)
        _ftypMap.add("NDXC", FileType.Mp4)
        _ftypMap.add("NDXH", FileType.Mp4)
        _ftypMap.add("NDXM", FileType.Mp4)
        _ftypMap.add("NDXP", FileType.Mp4)
        _ftypMap.add("NDXS", FileType.Mp4)
        _ftypMap.add("nvr1", FileType.Mp4)
        _ftypMap.add("mif1", FileType.Heif)
        _ftypMap.add("msf1", FileType.Heif)
        _ftypMap.add("heic", FileType.Heif)
        _ftypMap.add("heix", FileType.Heif)
        _ftypMap.add("hevc", FileType.Heif)
        _ftypMap.add("hevx", FileType.Heif)
        _ftypMap.add("crx ", FileType.Crx)
    }

    public func getByteCount(): Int64 {
        return 12
    }

    public override func checkType(bytes: Array<UInt8>): FileType {
        if (bytes[4] == b'f' && 
            bytes[5] == b't' && 
            bytes[6] == b'y' && 
            bytes[7] == b'p') {
            let fourCC = String.fromUtf8(bytes[8..12])
            if(let Some(t) <- _ftypMap.get(fourCC)){
                return t
            }
            return FileType.QuickTime
        }
        return FileType.Unknown
    }
}
