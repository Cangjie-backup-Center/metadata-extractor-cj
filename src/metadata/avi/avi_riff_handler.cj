/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.avi

public class AviRiffHandler <: RiffHandler {

    private let _directory: AviDirectory

    public init(metadata: Metadata) {
        this._directory = AviDirectory()
        metadata.addDirectory(_directory)
    }

    public func shouldAcceptRiffIdentifier(identifier: String): Bool {
        return identifier == AviDirectory.FORMAT
    }

    public func shouldAcceptChunk(fourCC: String): Bool {
        return fourCC == AviDirectory.CHUNK_STREAM_HEADER
            || fourCC == AviDirectory.CHUNK_MAIN_HEADER
            || fourCC == AviDirectory.CHUNK_DATETIME_ORIGINAL
    }

    public func shouldAcceptList(fourCC: String): Bool {
        return fourCC == AviDirectory.LIST_HEADER
            || fourCC == AviDirectory.LIST_STREAM_HEADER
            || fourCC == AviDirectory.FORMAT
    }

    public func processChunk(fourCC: String, payload: Array<Byte>): Unit {
        try {
            if (fourCC == AviDirectory.CHUNK_STREAM_HEADER) {
                var reader = ByteArrayReader(payload)
                reader.setMotorolaByteOrder(false)
                let fccType = String.fromUtf8(reader.getBytes(0, 4))
                let fccHandler = String.fromUtf8(reader.getBytes(4, 4))

                let dwScale = Float32(reader.getInt32(20))
                let dwRate = Float32(reader.getInt32(24))
                let dwLength = reader.getInt32(32)

                if (fccType == "vids") {
                    if (!_directory.containsTag(AviDirectory.TAG_FRAMES_PER_SECOND)) {
                        _directory.setDouble(AviDirectory.TAG_FRAMES_PER_SECOND, Float64(dwRate / dwScale))

                        let duration = Float32(dwLength) / (dwRate / dwScale)
                        let hours = Int32(duration) / Int32(pow(60.0, 2))
                        let minutes = (Int32(duration) / Int32(pow(60.0, 1))) - (hours * 60)
                        let seconds = Int32(round((duration / (pow(60.0, 0))) - Float32(minutes * 60)))
                        let time = "${OtherUtil.timeTo24Hour(Int64(hours))}:${OtherUtil.timeTo24Hour(Int64(minutes))}:${OtherUtil.timeTo24Hour(Int64(seconds))}"
                        _directory.setString(AviDirectory.TAG_DURATION, time)
                        _directory.setString(AviDirectory.TAG_VIDEO_CODEC, fccHandler)
                    }
                } else if (fccType == "auds") {
                    if (!_directory.containsTag(AviDirectory.TAG_SAMPLES_PER_SECOND)) {
                        _directory.setDouble(AviDirectory.TAG_SAMPLES_PER_SECOND, Float64(dwRate / dwScale))
                    }
                }
            } else if (fourCC == AviDirectory.CHUNK_MAIN_HEADER) {
                let reader = ByteArrayReader(payload)
                reader.setMotorolaByteOrder(false)

                let dwStreams = reader.getInt32(24)
                let dwWidth = reader.getInt32(32)
                let dwHeight = reader.getInt32(36)

                _directory.setInt(AviDirectory.TAG_WIDTH, dwWidth)
                _directory.setInt(AviDirectory.TAG_HEIGHT, dwHeight)
                _directory.setInt(AviDirectory.TAG_STREAMS, dwStreams)
            } else if (fourCC == AviDirectory.CHUNK_DATETIME_ORIGINAL) {
                let reader =  ByteArrayReader(payload)
                var str = reader.getString(0, Int32(payload.size))

                if (str.size == 26 && str.endsWith(String([r'\n',r'\0']))) {
                    // ?0A 00? "New Line" + padded to nearest WORD boundary  
                    str = str[0..24]
                }
                _directory.setString(AviDirectory.TAG_DATETIME_ORIGINAL, str)
            }
        } catch (e: Exception) {
            _directory.addError(e.message)
        }
    }

    public override func addError(message: String): Unit {
        _directory.addError(message)
    }
}