/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


public class FileTypeDetector {
    private static let _root: ByteTrie<FileType>

    private static let _fixedCheckers: Array<TypeChecker>

    private static let _bytesNeeded: Int64

    static init(){
        _fixedCheckers = [RiffTypeChecker(),MpegAudioTypeChecker(),QuickTimeTypeChecker()]
        _root = ByteTrie()
        _root.setDefaultValue(FileType.Unknown)
        _root.addPath(FileType.Jpeg, [UInt8(0xff), UInt8(0xd8)])
        _root.addPath(FileType.Png, [137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82])
        _root.addPath(FileType.Mp3, [255])
        _root.addPath(FileType.Bmp, "BM".toArray())
        _root.addPath(FileType.Bmp, "BA".toArray())
        _root.addPath(FileType.Bmp, "CI".toArray())
        _root.addPath(FileType.Bmp, "CP".toArray())
        _root.addPath(FileType.Bmp, "IC".toArray())
        _root.addPath(FileType.Bmp, "PT".toArray())
        _root.addPath(FileType.Gif, "GIF87a".toArray())
        _root.addPath(FileType.Gif, "GIF89a".toArray())
        _root.addPath(FileType.Ico, [0x00, 0x00, 0x01, 0x00])
        _root.addPath(FileType.Pcx, [0x0A, 0x00, 0x01])
        _root.addPath(FileType.Pcx, [0x0A, 0x02, 0x01])
        _root.addPath(FileType.Pcx, [0x0A, 0x03, 0x01])
        _root.addPath(FileType.Pcx, [0x0A, 0x05, 0x01])
        _root.addPath(FileType.Eps, "%!PS".toArray())
        _root.addPath(FileType.Eps, [0xC5, 0xD0, 0xD3, 0xC6])
        _root.addPath(FileType.Psd, "8BPS".toArray())
        _root.addPath(FileType.Raf, "FUJIFILMCCD-RAW".toArray())
        _root.addPath(FileType.Tiff, ["II".toArray(),[0x2a, 0x00]])
        _root.addPath(FileType.Tiff, ["MM".toArray(),[0x00, 0x2a]])
        _root.addPath(FileType.Arw, ["II".toArray(),[0x2a, 0x00, 0x08, 0x00]])
        _root.addPath(FileType.Crw, ["II".toArray(),[0x1a, 0x00, 0x00, 0x00],"HEAPCCDR".toArray()])
        _root.addPath(FileType.Cr2, ["II".toArray(),[0x2a, 0x00, 0x10, 0x00, 0x00, 0x00, 0x43, 0x52]])
        _root.addPath(FileType.Orf, ["IIRO".toArray(),[0x08, 0x00]])
        _root.addPath(FileType.Orf, ["MMOR".toArray(),[0x00, 0x00]])
        _root.addPath(FileType.Orf, ["IIRS".toArray(),[0x08, 0x00]])
        _root.addPath(FileType.Rw2, ["II".toArray(),[0x08, 0x00]])


        var bytesNeeded = _root.getMaxDepth()
        for (fixedChecker in _fixedCheckers) {
            if (fixedChecker.getByteCount() > bytesNeeded) {
                bytesNeeded = fixedChecker.getByteCount()
            }
        }
        _bytesNeeded = bytesNeeded
    }

    public init() {
        throw Exception("Not intended for instantiation")
    }

    public static func detectFileType(byteBuffer: ByteBuffer): FileType {
        let bytes = Array<UInt8>(_bytesNeeded, repeat: 0)
        var offset = 0
        var count = _bytesNeeded
        while (count != 0) {
            let bytesRead = byteBuffer.read(bytes)
            if (bytesRead == 0) {
                break
            }
            count -= bytesRead
            offset += bytesRead
        }
        byteBuffer.seek(SeekPosition.Begin(0))
        var fileType = _root.find(bytes, 0, offset)
        if(!refEq(fileType, FileType.Unknown)){
            return fileType
        }

        for(checker in _fixedCheckers){
            fileType = checker.checkType(bytes)
            if(!refEq(fileType, FileType.Unknown)){
                return fileType
            }
        }
        return FileType.Unknown
    }

    public static func detectFileType(byteBuffer: File): FileType {
        let bytes = Array<UInt8>(_bytesNeeded, repeat: 0)
        var offset = 0
        var count = _bytesNeeded
        while (count != 0) {
            let bytesRead = byteBuffer.read(bytes)
            if (bytesRead == 0) {
                break
            }
            count -= bytesRead
            offset += bytesRead
        }
        byteBuffer.seek(SeekPosition.Begin(0))
        var fileType = _root.find(bytes, 0, offset)
        if(!refEq(fileType, FileType.Unknown)){
            return fileType
        }

        for(checker in _fixedCheckers){
            fileType = checker.checkType(bytes)
            if(!refEq(fileType, FileType.Unknown)){
                return fileType
            }
        }
        return FileType.Unknown
    }
}
