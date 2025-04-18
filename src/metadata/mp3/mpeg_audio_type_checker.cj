/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp3


public class MpegAudioTypeChecker<: TypeChecker {

    public MpegAudioTypeChecker() {}

    public override func getByteCount(): Int64 {
        return 3
    }

    public override func checkType(bytes: Array<Byte>): FileType {
        if (Int64(bytes[0]) == 255 && (bytes[1] & 224) == 224) {
            let version = bytes[1] >> 3 & 3
            if (version == 1) {
                return FileType.Unknown
            } else {
                let layerDescription = bytes[1] >> 1 & 3
                if (layerDescription == 0) {
                    return FileType.Unknown
                } else {
                    let bitrateIndex = bytes[2] >> 4
                    if (bitrateIndex == 15) {
                        return FileType.Unknown
                    } else {
                        return FileType.Mp3
                    }
                }
            }
        } else {
            return FileType.Unknown
        }
    }
}