/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.riff

public class RiffTypeChecker <: TypeChecker {


    public func getByteCount(): Int64 {
        return 12
    }

    public func checkType(bytes: Array<Byte>): FileType {
        let firstFour = unsafe { String.fromUtf8Unchecked(bytes[0..4])}
        if (firstFour != ("RIFF")) {
            return FileType.Unknown
        }
        let fourCC = unsafe { String.fromUtf8Unchecked(bytes[8..12])}
        if (fourCC == ("WAVE")) {
            return FileType.Wav
        }
        if (fourCC == ("AVI ")) {
            return FileType.Avi
        }    
        if (fourCC == ("WEBP")) {
            return FileType.WebP
        }
        return FileType.Riff
    }
}