/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.wav

/**
 * Implementation of {@link RiffHandler} specialising in Wav support.
 *
 * Extracts data from chunk/list types:
 *
 * <ul>
 *     <li><code>"INFO"</code>: artist, title, product, track number, date created, genre, comments, copyright, software, duration</li>
 *     <li><code>"fmt "</code>: format, channels, samples/second, bytes/second, block alignment, bits/sample</li>
 *     <li><code>"data"</code>: duration</li>
 * </ul>
 *
 * Sources: http://www.neurophys.wisc.edu/auditory/riff-format.txt
 *          http://www-mmsp.ece.mcgill.ca/Documents/AudioFormats/WAVE/WAVE.html
 *          http://wiki.audacityteam.org/wiki/WAV
 *
 */
public class WavRiffHandler <: RiffHandler {
    private let _directory: WavDirectory

    private var _currentList: String = ""

    public init(metadata: Metadata) {
        _directory = WavDirectory()
        metadata.addDirectory(_directory)
    }

    public func shouldAcceptRiffIdentifier(identifier: String): Bool {
        return identifier == WavDirectory.FORMAT
    }

    public func shouldAcceptChunk(fourCC: String): Bool {
        return fourCC == WavDirectory.CHUNK_FORMAT || 
        (_currentList == WavDirectory.LIST_INFO && WavDirectory._tagIntegerMap.contains(fourCC)) || 
        fourCC == WavDirectory.CHUNK_DATA
    }

    public override func shouldAcceptList(fourCC: String): Bool {
        if (fourCC == WavDirectory.LIST_INFO) {
            _currentList = WavDirectory.LIST_INFO
            return true
        } else {
            _currentList = ""
            return false
        }
    }

    public func processChunk(fourCC: String, payload: Array<UInt8>): Unit {
        try {
            if (fourCC == WavDirectory.CHUNK_FORMAT) {
                let reader = ByteArrayReader(payload)
                reader.setMotorolaByteOrder(false)
                let wFormatTag : Int32 = Int32(reader.getInt16(0))
                let wChannels : Int32 = Int32(reader.getInt16(2))
                let dwSamplesPerSec : Int32 = reader.getInt32(4)
                let dwAvgBytesPerSec  : Int32 = reader.getInt32(8)
                let wBlockAlign  : Int32 = Int32(reader.getInt16(12))
                match (wFormatTag) {
                    case 0x0001 => 
                        let wBitsPerSample : Int32  = Int32(reader.getInt16(14))
                        _directory.setInt(WavDirectory.TAG_BITS_PER_SAMPLE, wBitsPerSample)
                        if(let Some(w) <- WavDirectory._audioEncodingMap.get(wFormatTag)){
                            _directory.setString(WavDirectory.TAG_FORMAT, w)
                        }
                    case _ => if (WavDirectory._audioEncodingMap.contains(wFormatTag)) {
                        if(let Some(w) <- WavDirectory._audioEncodingMap.get(wFormatTag)){
                            _directory.setString(WavDirectory.TAG_FORMAT,w)
                        }
                    } else {
                        _directory.setString(WavDirectory.TAG_FORMAT, "Unknown")
                    }
                }
                _directory.setInt(WavDirectory.TAG_CHANNELS, wChannels)
                _directory.setInt(WavDirectory.TAG_SAMPLES_PER_SEC, dwSamplesPerSec)
                _directory.setInt(WavDirectory.TAG_BYTES_PER_SEC, dwAvgBytesPerSec)
                _directory.setInt(WavDirectory.TAG_BLOCK_ALIGNMENT, wBlockAlign)
            } else if (fourCC == WavDirectory.CHUNK_DATA) {
                try {
                    if (_directory.containsTag(WavDirectory.TAG_BYTES_PER_SEC) && let Some(d) <- _directory.getInt(WavDirectory.TAG_BYTES_PER_SEC)) {
                        let duration : Float64 = Float64(payload.size) / Float64(d)
                        let hours : Int64 = Int64(duration) / Int64(pow(60.0, 2))
                        let minutes : Int64 = Int64(duration) / Int64(pow(60.0, 1))- (hours * 60)
                        let seconds : Int64 = Int64(round((duration / Float64(pow(60.0, 0))) - (Float64(minutes * 60))))
                        let time = "${OtherUtil.timeTo24Hour(hours)}:${OtherUtil.timeTo24Hour(minutes)}:${OtherUtil.timeTo24Hour(seconds)}"
                        _directory.setString(WavDirectory.TAG_DURATION, time)
                    }
                } catch (ex: MetadataException) {
                    _directory.addError("Error calculating duration: bytes per second not found")
                }
            } else if (let Some(w) <- WavDirectory._tagIntegerMap.get(fourCC)) {
                _directory.setString(w, String.fromUtf8(payload[0..payload.size - 1]))
            }
        } catch (ex: IOException) {
            _directory.addError(ex.message)
        }
    }

    public override func addError(message: String): Unit {
        _directory.addError(message)
    }
}
