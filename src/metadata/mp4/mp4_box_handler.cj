/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*
import charset4cj.charset.*
import charset4cj.charset.encoding.*
import std.math.*
import std.collection.*
import std.regex.*
import std.convert.*

public class Mp4BoxHandler <: Mp4Handler<Mp4Directory> {

    public init(metadata: Metadata) {
        super(metadata)
        this.addDirectoryToMetadata(this.getDirectory())
    }

    protected override func getDirectory(): Mp4Directory {
        var directory = Mp4Directory()
        directory.setDescriptor()
        return directory
    }

    public override func shouldAcceptBox(Type: String): Bool {
        return  Type == Mp4BoxTypes.BOX_FILE_TYPE || 
                Type == Mp4BoxTypes.BOX_MOVIE_HEADER || 
                Type == Mp4BoxTypes.BOX_HANDLER || 
                Type == Mp4BoxTypes.BOX_MEDIA_HEADER || 
                Type == Mp4BoxTypes.BOX_TRACK_HEADER || 
                Type == Mp4BoxTypes.BOX_USER_DATA || 
                Type == Mp4BoxTypes.BOX_USER_DEFINED
    }

    public override func shouldAcceptContainer(Type: String): Bool {
        return  Type == Mp4ContainerTypes.BOX_TRACK || 
                Type == Mp4ContainerTypes.BOX_METADATA || 
                Type == Mp4ContainerTypes.BOX_MOVIE || 
                Type == Mp4ContainerTypes.BOX_MEDIA
    }

    public override func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler {
        if (let Some(v) <- payload) {
            let reader: SequentialReader = SequentialByteArrayReader(v)
            if (Type == Mp4BoxTypes.BOX_MOVIE_HEADER) {
                processMovieHeader(reader)
            } else if (Type == Mp4BoxTypes.BOX_FILE_TYPE && let Some(v) <- boxSize) {
                processFileType(reader, v)
            } else { 
                if (Type == Mp4BoxTypes.BOX_HANDLER && let Some(v) <- boxSize) {
                        reader.skip(4)
                        reader.skip(4)
                        let handlerType = reader.getString(4)
                        reader.skip(12)
                        let name = reader.getNullTerminatedString(Int32(v) - 32, Charsets.forName("utf-8").getOrThrow(),false)
                        let HANDLER_SOUND_MEDIA = "soun"
                        let HANDLER_VIDEO_MEDIA = "vide"
                        let HANDLER_HINT_MEDIA = "hint"
                        let HANDLER_TEXT_MEDIA = "text"
                        let HANDLER_META_MEDIA = "meta"
                        if (handlerType == HANDLER_SOUND_MEDIA) {
                            return Mp4SoundHandler(metadata, context)
                        }
                        if (handlerType == HANDLER_VIDEO_MEDIA) {
                            return Mp4VideoHandler(metadata, context)
                        }
                        if (handlerType == HANDLER_HINT_MEDIA) {
                            return Mp4HintHandler(metadata, context)
                        }
                        if (handlerType == HANDLER_TEXT_MEDIA) {
                            return Mp4TextHandler(metadata, context)
                        }
                        if (handlerType == HANDLER_META_MEDIA) {
                            return Mp4MetaHandler(metadata, context)
                        }
                        return this
                } 
                if (Type == Mp4BoxTypes.BOX_MEDIA_HEADER) {
                    processMediaHeader(reader, context)
                }else if (Type == Mp4BoxTypes.BOX_TRACK_HEADER) {
                    processTrackHeader(reader)
                }else if (Type == Mp4BoxTypes.BOX_USER_DEFINED) {
                    let userBoxHandler = Mp4UuidBoxHandler(metadata)
                    userBoxHandler.processBox(Type, payload, boxSize, context)
                }else if (Type == Mp4BoxTypes.BOX_USER_DATA) {
                    processUserData(reader, Int32(v.size))
                }
            } 
        }
        if (Type == Mp4ContainerTypes.BOX_COMPRESSED_MOVIE) {
            directory.addError("Compressed MP4 movies not supported")
        }
        return this
    }

    private static let COORDINATE_PATTERN = Regex("([+-]\\d+\\.\\d+) ([+-]\\d+\\.\\d+)")

    private func processUserData(reader: SequentialReader, length: Int32): Unit {
        let LOCATION_CODE = 0xA978797A  // "©xyz"
        var coordinateString: ?String = None
        while (reader.getPosition() < Int64(length)) {
            let size = reader.getUInt32()
            if (size <= 4) {
                break
            }
            let kind = reader.getUInt32()
            if (kind == LOCATION_CODE) {
                let xyzLength = reader.getUInt16()
                reader.skip(2)
                coordinateString = reader.getString(xyzLength, "UTF-8")
            } else {
                if (size >= 8) {
                    reader.skip(size - 8)
                } else {
                    return
                }
            }
        }
        if (let Some(v) <- coordinateString) {
            match (COORDINATE_PATTERN.find(v)) {
                case Some(v) =>
                    let matchCoordinateString = v.matchString()
                    let strArray = matchCoordinateString.split(" ")
                    let latitude = Float64.parse(strArray[0])
                    let longitude = Float64.parse(strArray[1])
                    directory.setDouble(Mp4Directory.TAG_LATITUDE, latitude)
                    directory.setDouble(Mp4Directory.TAG_LONGITUDE, longitude)
                case _ => println("processUserData no match")
            }
        }
    }

    private func processFileType(reader: SequentialReader, boxSize: Int64): Unit {
        let majorBrand = reader.getString(4)
        let minorVersion = reader.getUInt32()
        let compatibleBrands = ArrayList<String>()
        var i:Int64 = 16
        while (i < boxSize) {
            compatibleBrands.add(reader.getString(4))
            i = i + 4
        }
        directory.setString(Mp4Directory.TAG_MAJOR_BRAND, majorBrand)
        directory.setLong(Mp4Directory.TAG_MINOR_VERSION, minorVersion)
        directory.setStringArray(Mp4Directory.TAG_COMPATIBLE_BRANDS, compatibleBrands.toArray())
    }

    private func processMovieHeader(reader: SequentialReader): Unit {
        let version:Int16 = reader.getUInt8()
        reader.skip(3)
        let creationTime: Int64
        let modificationTime: Int64
        let timescale: Int64
        let duration: Int64
        if (Int64(version) == 1) {
            creationTime = reader.getInt64()
            modificationTime = reader.getInt64()
            timescale = reader.getUInt32()
            duration = reader.getInt64()
        } else {
            creationTime = reader.getUInt32()
            modificationTime = reader.getUInt32()
            timescale = reader.getUInt32()
            duration = reader.getUInt32()
        }
        let rate = reader.getInt32()
        let volume = reader.getInt16()
        reader.skip(2)
        reader.skip(8)
        let matrix:Array<Int32> = [
             reader.getInt32(),
             reader.getInt32(), 
             reader.getInt32(), 
             reader.getInt32(), 
             reader.getInt32(), 
             reader.getInt32(), 
             reader.getInt32(), 
             reader.getInt32(), 
             reader.getInt32()]
        reader.skip(24)
        let nextTrackID = reader.getUInt32()
        directory.setDate(Mp4Directory.TAG_CREATION_TIME, DateUtil.get1Jan1904EpochDate(creationTime))
        directory.setDate(Mp4Directory.TAG_MODIFICATION_TIME, DateUtil.get1Jan1904EpochDate(modificationTime))
        directory.setLong(Mp4Directory.TAG_DURATION, duration)
        directory.setLong(Mp4Directory.TAG_TIME_SCALE, timescale)
        directory.setRational(Mp4Directory.TAG_DURATION_SECONDS, Rational(duration, timescale))
        directory.setIntArray(Mp4Directory.TAG_TRANSFORMATION_MATRIX, matrix)
        let preferredRateInteger =  Float64((Int64(rate) & 0xFFFF0000) >> 16)
        let preferredRateFraction = Float64((Int64(rate) & 0x0000FFFF)) / pow(2.0, 4)
        directory.setDouble(Mp4Directory.TAG_PREFERRED_RATE, preferredRateInteger + preferredRateFraction)
        let preferredVolumeInteger = Float64((Int32(volume) & 0xFF00) >> 8)
        let preferredVolumeFraction = Float64(Int32(volume) & 0x00FF) / pow(2.0, 2)
        directory.setDouble(Mp4Directory.TAG_PREFERRED_VOLUME, preferredVolumeInteger + preferredVolumeFraction)
        directory.setLong(Mp4Directory.TAG_NEXT_TRACK_ID, nextTrackID)
    }

    private func processMediaHeader(reader: SequentialReader, context: Mp4Context): Unit {
        let version = reader.getUInt8()
        reader.skip(3)
        if (Int64(version) == 1) {
            context.creationTime = reader.getInt64()
            context.modificationTime = reader.getInt64()
            context.timeScale = Int64(reader.getInt32())
            context.duration = reader.getInt64()
        } else {
            context.creationTime = reader.getUInt32()
            context.modificationTime = reader.getUInt32()
            context.timeScale = reader.getUInt32()
            context.duration = reader.getUInt32()
        }
        let languageBits = reader.getInt16()
        context.language = String.fromUtf8([
                            UInt8(((Int32(languageBits) & 0x7C00) >> 10) + 0x60), 
                            UInt8(((Int32(languageBits) & 0x03E0 )>> 5) + 0x60), 
                            UInt8((Int32(languageBits) & 0x001F) + 0x60)
                            ])
    }

    private func processTrackHeader(reader: SequentialReader): Unit {
        let version = reader.getUInt8()
        reader.skip(3)
        let creationTime: Int64
        let modificationTime: Int64
        let trackID: Int64
        let duration: Int64
        if (Int64(version) == 1) {
            creationTime = reader.getInt64()
            modificationTime = reader.getInt64()
            trackID = Int64(reader.getInt32())
            reader.skip(4)
            duration = reader.getInt64()
        } else {
            creationTime = reader.getUInt32()
            modificationTime = reader.getUInt32()
            trackID = reader.getUInt32()
            reader.skip(4)
            duration = reader.getUInt32()
        }
        reader.skip(8)
        let layer = reader.getInt16()
        let alternateGroup = reader.getInt16()
        let volume = reader.getInt16()
        reader.skip(2)
        let matrix = Array<Int32>(9) { _ => 0 }
        for (i in 0..9) {
            matrix[i] = reader.getInt32()
        }
        let width = reader.getInt32()
        let height = reader.getInt32()
        if (width != 0 && height != 0) {
            let x = matrix[1] + matrix[4]
            let y = matrix[0] + matrix[3]
            let theta = atan(Float64(y) / Float64(x))
            var degree = theta * 180.0 / Float64.GetPI()
            degree -= 45.0
            directory.setDouble(Mp4Directory.TAG_ROTATION, degree)
        }
    }
}
