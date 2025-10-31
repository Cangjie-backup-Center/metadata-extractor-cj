/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


/**
 * Reads file passed in through SequentialReader and parses encountered data:
 * <ul>
 *     <li>Basic EPS Comments</li>
 *     <li>EXIF</li>
 *     <li>Photoshop</li>
 *     <li>IPTC</li>
 *     <li>ICC Profile</li>
 *     <li>XMP</li>
 * </ul>
 * EPS comments are retrieved from EPS directory.  Photoshop, ICC Profile, and XMP processing
 * is passed to their respective reader.
 * <p/>
 * <ul>
 *     <li>Max line length is 255 characters</li>
 *     <li>Lines end with a CR(0xD) or LF(0xA) character (or both, in practice)</li>
 *     <li>':' separates keywords (considered part of the keyword)</li>
 *     <li>Whitespace is either a space(0x20) or tab(0x9)</li>
 *     <li>If there is more than one header, the 1st is truth</li>
 * </ul>
 *
 */
public class EpsReader {

    private var _previousTag: Int32 = 0

    /**
     * Filter method that determines if file will contain an EPS Header.  If it does, it will read the necessary
     * data and then set the position to the beginning of the PostScript data.  If it does not, the position will not
     * be changed.  After both scenarios, the main extract method is called.
     *
     * @param inputStream InputStream containing file
     * @param metadata Metadata to add directory to and extracted data
     */
     @OverflowWrapping
    public func extract(inputStream: ByteBuffer, metadata: Metadata): Unit {
        let reader = RandomAccessStreamReader(inputStream)
        let directory = EpsDirectory()
        metadata.addDirectory(directory)
        match (reader.getInt32(0)) {
            case -976170042 =>
                reader.setMotorolaByteOrder(false)
                let postScriptOffset = reader.getInt32(4)
                let postScriptLength = reader.getInt32(8)
                let wmfOffset = reader.getInt32(12)
                let wmfSize = reader.getInt32(16)
                let tifOffset = reader.getInt32(20)
                let tifSize = reader.getInt32(24)
                if (tifSize != 0) {
                    directory.setInt(EpsDirectory.TAG_TIFF_PREVIEW_SIZE, tifSize)
                    directory.setInt(EpsDirectory.TAG_TIFF_PREVIEW_OFFSET, tifOffset)
                    try {
                        let byteArrayReader = ByteArrayReader(reader.getBytes(tifOffset, tifSize))
                        TiffReader().processTiff(byteArrayReader, PhotoshopTiffHandler(metadata, None), 0)
                    } catch (ex: TiffProcessingException) {
                        directory.addError("Unable to process TIFF data: " + ex.message)
                    }
                } else {
                    if (wmfSize != 0) {
                        directory.setInt(EpsDirectory.TAG_WMF_PREVIEW_SIZE, wmfSize)
                        directory.setInt(EpsDirectory.TAG_WMF_PREVIEW_OFFSET, wmfOffset)
                    }
                }
                extract(directory, metadata, SequentialByteArrayReader(reader.getBytes(postScriptOffset, postScriptLength)))
            case 622940243 => 
                inputStream.seek(SeekPosition.Begin(0))
                extract(directory, metadata, StreamReader(inputStream))
            case _ => directory.addError("File type not supported.")
        }
    }

    @OverflowWrapping
    public func extract(file: File, metadata: Metadata): Unit {
        let reader = RandomAccessStreamReader(file)
        let directory = EpsDirectory()
        metadata.addDirectory(directory)
        match (reader.getInt32(0)) {
            case -976170042 =>
                reader.setMotorolaByteOrder(false)
                let postScriptOffset = reader.getInt32(4)
                let postScriptLength = reader.getInt32(8)
                let wmfOffset = reader.getInt32(12)
                let wmfSize = reader.getInt32(16)
                let tifOffset = reader.getInt32(20)
                let tifSize = reader.getInt32(24)
                if (tifSize != 0) {
                    directory.setInt(EpsDirectory.TAG_TIFF_PREVIEW_SIZE, tifSize)
                    directory.setInt(EpsDirectory.TAG_TIFF_PREVIEW_OFFSET, tifOffset)
                    try {
                        let byteArrayReader = ByteArrayReader(reader.getBytes(tifOffset, tifSize))
                        TiffReader().processTiff(byteArrayReader, PhotoshopTiffHandler(metadata, None), 0)
                    } catch (ex: TiffProcessingException) {
                        directory.addError("Unable to process TIFF data: " + ex.message)
                    }
                } else {
                    if (wmfSize != 0) {
                        directory.setInt(EpsDirectory.TAG_WMF_PREVIEW_SIZE, wmfSize)
                        directory.setInt(EpsDirectory.TAG_WMF_PREVIEW_OFFSET, wmfOffset)
                    }
                }
                extract(directory, metadata, SequentialByteArrayReader(reader.getBytes(postScriptOffset, postScriptLength)))
            case 622940243 => 
                file.seek(SeekPosition.Begin(0))
                extract(directory, metadata, StreamReader(file))
            case _ => directory.addError("File type not supported.")
        }
    }

    /**
     * Main method that parses all comments and then distributes data extraction among other methods that parse the
     * rest of file and store encountered data in metadata (if there exists an entry in EpsDirectory
     * for the found data).  Reads until a begin data/binary comment is found or _reader's estimated
     * available data has run out (or AI09 End Private Data).  Will extract data from normal EPS comments, Photoshop, ICC, and XMP.
     *
     * @param metadata Metadata to add directory to and extracted data
     */
    private func extract(directory: EpsDirectory, metadata: Metadata, reader: SequentialReader): Unit {
        let line = StringBuilder()
        while (true) {
            line.reset()
            while (true) {
                let c = Rune(reader.getByte())
                if (c == r'\r' || c == r'\n') {
                    break
                }
                line.append(c)
            }
            if (line.size != 0 && line.toString()[0] != b'%') {
                break
            }
            var name: String = ""
            var lineStr:String = line.toString()
            if(let Some(colonIndex) <- lineStr.indexOf(":")){
                if (colonIndex != -1) {
                    name = lineStr[0..colonIndex].trimAscii()
                    let value = lineStr[(colonIndex + 1)..].trimAscii()
                    addToDirectory(directory, name, value)
                } else {
                    name = lineStr.trimAscii()
                }
            }
            if (name == "%BeginPhotoshop") {
                extractPhotoshopData(metadata, reader)
            } else if (name == "%%BeginICCProfile") {
                extractIccData(metadata, reader)
            } else if (name == "%begin_xml_packet"){
                extractXmpData(metadata, reader) 
            }
        }
    }

    /**
     * Parses <code>%ImageData</code> comment which holds several values including width in px,
     * height in px and color type.
     */
    private func addToDirectory(directory: EpsDirectory, name: String, value: String): Unit {
        if(let Some(tag) <- EpsDirectory._tagIntegerMap.get(name)){
            match (tag) {
                case 8 =>
                    extractImageData(directory, value)
                case 36 =>
                    if(let Some(v) <- directory.getString(_previousTag)){
                        directory.setString(_previousTag,  "${v} value")
                    }else{
                        directory.setString(_previousTag,  "null value")
                    }
                    
                case _ =>
                    if (EpsDirectory._tagNameMap.contains(tag) && !directory.containsTag(tag)) {
                        directory.setString(tag, value)
                        _previousTag = tag
                    } else {
                        _previousTag = 0
                    }
            }
            _previousTag = tag
        }
        return 
    }

    /**
     * Parses <code>%ImageData</code> comment which holds several values including width in px,
     * height in px and color type.
     */
    private static func extractImageData(directory: EpsDirectory, imageData: String): Unit {
        directory.setString(EpsDirectory.TAG_IMAGE_DATA, imageData.trimAscii())
        let imageDataParts : Array<String> = imageData.split(" ")
        let width = Int32.parse(imageDataParts[0])
        let height = Int32.parse(imageDataParts[1])
        let colorType = Int32.parse(imageDataParts[3])
        if (!directory.containsTag(EpsDirectory.TAG_IMAGE_WIDTH)) {
            directory.setInt(EpsDirectory.TAG_IMAGE_WIDTH, width)
        }
        if (!directory.containsTag(EpsDirectory.TAG_IMAGE_HEIGHT)) {
            directory.setInt(EpsDirectory.TAG_IMAGE_HEIGHT, height)
        }
        if (!directory.containsTag(EpsDirectory.TAG_COLOR_TYPE)) {
            directory.setInt(EpsDirectory.TAG_COLOR_TYPE, colorType)
        }
        if (!directory.containsTag(EpsDirectory.TAG_RAM_SIZE)) {
            var bytesPerPixel : Int32 = 0
            if (colorType == 1) {
                bytesPerPixel = 1
            } else if (colorType == 2 || colorType == 3) {
                bytesPerPixel = 3
            } else if (colorType == 4) {
                bytesPerPixel = 3
            } 
            if (bytesPerPixel != 0) {
                directory.setInt(EpsDirectory.TAG_RAM_SIZE, bytesPerPixel * width * height)
            }
        }
    }

    /**
     * Decodes a commented hex section, and uses {@link PhotoshopReader} to decode the resulting data.
     */
    private static func extractPhotoshopData(metadata: Metadata, reader: SequentialReader): Unit {
        if(let Some(buffer) <- decodeHexCommentBlock(reader)){
            PhotoshopReader().extract(SequentialByteArrayReader(buffer), buffer.size, metadata)
        }
    }

    /**
     * Decodes a commented hex section, and uses {@link IccReader} to decode the resulting data.
     */
    private static func extractIccData(metadata: Metadata, reader: SequentialReader): Unit {
        if(let Some(buffer) <- decodeHexCommentBlock(reader)){
            IccReader().extract(ByteArrayReader(buffer), metadata)
        }
    }

    /**
     * Extracts an XMP xpacket, and uses {@link XmpReader} to decode the resulting data.
     */
    private static func extractXmpData(metadata: Metadata, reader: SequentialReader): Unit {
        let bytes = readUntil(reader, "<<?xpacket end=\"w\"?>>".toArray())
        let xmp = String.fromUtf8(bytes)
        XmpReader().extract(xmp, metadata)
    }

    /**
     * Reads all bytes until the given sentinel is observed.
     * The sentinel will be included in the returned bytes.
     */
    private static func readUntil(reader: SequentialReader, sentinel: Array<UInt8>): Array<UInt8> {
        let bytes = ByteBuffer()
        let length = sentinel.size
        var depth = 0
        while (depth != length) {
            let b = reader.getByte()
            if (b == sentinel[depth]) {
                depth++
            } else {
                depth = 0
            }
            bytes.write(b)
        }
        return bytes.bytes()
    }

    /**
     * EPS files can contain hexadecimal-encoded ASCII blocks, each prefixed with <c>"% "</c>.
     * This method reads such a block and returns a byte[] of the decoded contents.
     * Reading stops at the first invalid line, which is discarded (it's a terminator anyway).
     * <p/>
     * For example:
     * <pre><code>
     * %BeginPhotoshop: 9564
     * % 3842494D040400000000005D1C015A00031B25471C0200000200041C02780004
     * % 6E756C6C1C027A00046E756C6C1C025000046E756C6C1C023700083230313630
     * % 3331311C023C000B3131343335362B303030301C023E00083230313630333131
     * % 48000000010000003842494D03FD0000000000080101000000000000
     * %EndPhotoshop
     * </code></pre>
     * When calling this method, the reader must be positioned at the start of the first line containing
     * hex data, not at the introductory line.
     *
     * @return The decoded bytes, or <code>null</code> if decoding failed.
     */
    private static func decodeHexCommentBlock(reader: SequentialReader): ?Array<UInt8> {
        let bytes = ByteBuffer()
        let AwaitingPercent : Int32 = 0
        let AwaitingSpace : Int32  = 1
        let AwaitingHex1 : Int32  = 2
        let AwaitingHex2 : Int32  = 3
        var state = AwaitingPercent
        var carry : Int32  = 0
        var done : Bool  = false
        var b: UInt8 = 0
        while (!done) {
            b = reader.getByte()
            match (state) {
                case 0 =>
                    match (b) {
                        case b'\r' | b'\n' | b' ' => () 
                        case b'%' => state = AwaitingSpace
                        case _ => return None
                    }
                case 1 =>
                    match (b) {
                        case b' ' => 
                            state = AwaitingHex1
                        case _ => 
                            done = true    
                    }
                case 2 =>
                    let i = tryHexToInt(b)
                    if (i != -1) {
                        carry = Int32(i * 16)
                        state = AwaitingHex2
                    } else if (b == b'\r' || b== b'\n') {
                        state = AwaitingPercent
                    } else {
                        return None
                    }
                case 3 =>
                    let i = tryHexToInt(b)
                    if (i == -1) {
                        return None
                    }
                    bytes.write(UInt8(carry + Int32(i)))
                    state = AwaitingHex1
                case _ => ()
            }
        }
        while (b != b'\n') {
            b = reader.getByte()
        }
        return bytes.bytes()
    }

    /**
     * Treats a byte as an ASCII character, and returns it's numerical value in hexadecimal.
     * If conversion is not possible, returns -1.
     */
    private static func tryHexToInt(b: UInt8): Int64 {
        if (b >= b'0' && b <= b'9') {
            return Int64(b - b'0')
        }
        if (b >= b'A' && b <= b'F') {
            return Int64(b - b'A' + 10)
        }
        if (b >= b'a' && b <= b'f') {
            return Int64(b - b'a' + 10)
        }
        return -1
    }
}
