/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp3

import metadata_extractor4cj.lang.*

public class Mp3Reader {

    public func extract(inputStream: ByteBuffer, metadata: Metadata): Unit{
        var directory: Mp3Directory = Mp3Directory()
        metadata.addDirectory(directory)
        var reader = StreamReader(inputStream)
        process(reader,metadata)
    }

    public func extract(file: File, metadata: Metadata): Unit{
        var directory: Mp3Directory = Mp3Directory()
        metadata.addDirectory(directory)
        var reader = StreamReader(file)
        process(reader,metadata)
    }
    
    public func process(reader: StreamReader, metadata: Metadata): Unit {
        var directory: Mp3Directory = Mp3Directory()
        metadata.addDirectory(directory)
        try {
            var header: Int32 = reader.getInt32()
            // ID: MPEG-2.5, MPEG-2, or MPEG-1
            var id: Int32 = 0

            match ((header & 0x000180000) >> 19) {
                case 0 =>
                    throw ImageProcessingException("MPEG-2.5 not supported.")
                case 2 =>
                    directory.setString(Mp3Directory.TAG_ID, "MPEG-2")
                    id = 2
                case 3 =>
                    directory.setString(Mp3Directory.TAG_ID, "MPEG-1")
                    id = 1 
                case _ =>
                    ()
            }

            // Layer Type: 1, 2, 3, or not defined
            let layer: Int32 = ((header & 0x00060000) >> 17)
            match (layer) {
                case 0 =>
                    directory.setString(Mp3Directory.TAG_LAYER, "Not defined")
                case 1 =>
                    directory.setString(Mp3Directory.TAG_LAYER, "Layer III")
                case 2 =>
                    directory.setString(Mp3Directory.TAG_LAYER, "Layer II")
                case 3 =>
                    directory.setString(Mp3Directory.TAG_LAYER, "Layer I")
                case _ =>
                    ()
            }

            let protectionBit = ((header & 0x00010000) >> 16)

            // Bitrate: depends on ID and Layer
            let bitrate = ((header & 0x0000F000) >> 12)
            if (bitrate != 0 && bitrate != 15) {
                directory.setInt(Mp3Directory.TAG_BITRATE, setBitrate(bitrate, layer, id))
            }

            // Frequency: depends on ID
            var frequency = ((header & 0x00000C00) >> 10);
            var frequencyMapping: Array<Array<Int32>> = Array<Array<Int32>>(2, repeat: Array<Int32>(3, repeat: 0))
            frequencyMapping[0] = [44100, 48000, 32000]
            frequencyMapping[1] = [422050, 24000, 16000]
            if (frequency <= 2) {
                if (id == 2) {
                    directory.setInt(Mp3Directory.TAG_FREQUENCY, frequencyMapping[1][Int64(frequency)])
                    frequency = frequencyMapping[1][Int64(frequency)]
                } else if (id == 1) {
                    directory.setInt(Mp3Directory.TAG_FREQUENCY, frequencyMapping[0][Int64(frequency)])
                    frequency = frequencyMapping[0][Int64(frequency)]
                }
            } else {
                directory.addError("Invalid frequency index.")
                frequency = -1
            }

            let paddingBit = ((header & 0x00000200) >> 9)

            // Encoding type: Stereo, Joint Stereo, Dual Channel, or Mono
            let mode = ((header & 0x000000C0) >> 6)
            match (mode){
                case 0 =>
                    directory.setString(Mp3Directory.TAG_MODE, "Stereo")
                case 1 =>
                    directory.setString(Mp3Directory.TAG_MODE, "Joint stereo")
                case 2 =>
                    directory.setString(Mp3Directory.TAG_MODE, "Dual channel")
                case 3 =>
                    directory.setString(Mp3Directory.TAG_MODE, "Mono")
                case _ =>
                    ()
            }

            // Copyright boolean
            let copyright = ((header & 0x00000008) >> 3)
            match (copyright) {
                case 0 =>
                    directory.setString(Mp3Directory.TAG_COPYRIGHT, "False")
                case 1 =>
                    directory.setString(Mp3Directory.TAG_COPYRIGHT, "True")
                case _ =>
                    ()
            }

            let emphasis = (header & 0x00000003);
            match (emphasis) {
                case 0 =>
                    directory.setString(Mp3Directory.TAG_EMPHASIS, "none")
                case 1 =>
                    directory.setString(Mp3Directory.TAG_EMPHASIS, "50/15ms")
                case 3 =>
                    directory.setString(Mp3Directory.TAG_EMPHASIS, "CCITT j.17")
                case _ =>
                    ()
            }

            if (frequency != -1 && bitrate != 0 && bitrate != 15) {
                let frameSize = ((setBitrate(bitrate, layer, id) * 1000) * 144) / frequency
                directory.setString(Mp3Directory.TAG_FRAME_SIZE, "${frameSize}" + " bytes")
            }
        } catch (e: Exception) {
            directory.addError(e.message)
        } catch (e: ImageProcessingException) {
            directory.addError(e.message)
        }
    }

    private static func setBitrate(bitrate: Int32, layer: Int32, id: Int32): Int32 {
        var bitrateMapping: Array<Array<Int32>> = Array<Array<Int32>>(14, repeat: Array<Int32>(6, repeat: 0))
        bitrateMapping[0] = [32, 32, 32, 32, 32, 8]
        bitrateMapping[1] = [64, 48, 40, 64, 48, 16]
        bitrateMapping[2] = [96, 56, 48, 96, 56, 24]
        bitrateMapping[3] = [128, 64, 56, 128, 64, 32]
        bitrateMapping[4] = [160, 80, 64, 160, 80, 64]
        bitrateMapping[5] = [192, 96, 80, 192, 96, 80]
        bitrateMapping[6] = [224, 112, 96, 224, 112, 56]
        bitrateMapping[7] = [256, 128, 112, 256, 128, 64]
        bitrateMapping[8] = [288, 160, 128, 28, 160, 128]
        bitrateMapping[9] = [320, 192, 160, 320, 192, 160]
        bitrateMapping[10] = [352, 224, 192, 352, 224, 112]
        bitrateMapping[11] = [384, 256, 224, 384, 256, 128]
        bitrateMapping[12] = [416, 320, 256, 416, 320, 256]
        bitrateMapping[13] = [448, 384, 320, 448, 384, 320]

        var xPos = 0
        var yPos = bitrate - 1

        if (id == 2) {
            // MPEG-2
            match (layer) {
                case 1 =>
                    xPos = 5
                case 2 =>
                    xPos = 4
                case 3 =>
                    xPos = 3
                case _ =>
                    ()
            }
        } else if (id == 1) {
            // MPEG-1
            match (layer) {
                case 1 =>
                    xPos = 2
                case 2 =>
                    xPos = 1
                case 3 =>
                    xPos = 0
                case _ =>
                    ()
            }
        }

        return bitrateMapping[Int64(yPos)][Int64(xPos)]
    }
}