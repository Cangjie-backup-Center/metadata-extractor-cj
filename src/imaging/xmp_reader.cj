/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


/**
 * Extracts XMP data from JPEG APP1 segments.
 */
public class XmpReader <: JpegSegmentMetadataReader {

    private static let XMP_JPEG_PREAMBLE = "http://ns.adobe.com/xap/1.0/"

    private static let XMP_EXTENSION_JPEG_PREAMBLE = "http://ns.adobe.com/xmp/extension/"

    private static let SCHEMA_XMP_NOTES = "http://ns.adobe.com/xmp/note/"

    private static let ATTRIBUTE_EXTENDED_XMP = "xmpNote:HasExtendedXMP"

    private static let EXTENDED_XMP_GUID_LENGTH = 32

    private static let EXTENDED_XMP_INT_LENGTH = 4

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.APP1]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        let preambleLength = XMP_JPEG_PREAMBLE.size
        let extensionPreambleLength = XMP_EXTENSION_JPEG_PREAMBLE.size
        var extendedXMPGUID: String
        var extendedXMPBuffer: Array<UInt8>
        for (segmentBytes in segments) {
            if (segmentBytes.size >= preambleLength) {
                var xmpPreamble : String = ""
                var xmpPrefix: String = ""
                try{
                    xmpPreamble = String.fromUtf8(segmentBytes[0..preambleLength])
                    xmpPrefix = String.fromUtf8(segmentBytes[0..3])
                }
                catch(e:IllegalArgumentException){

                }
                if (XMP_JPEG_PREAMBLE.equalsIgnoreAsciiCase(xmpPreamble) || "XMP".equalsIgnoreAsciiCase(xmpPrefix)) {
                    let xmlBytes = Array<UInt8>(segmentBytes.size - preambleLength) { _ => 0 }
                    segmentBytes.copyTo(xmlBytes, preambleLength, 0, xmlBytes.size)
                    extract(xmlBytes, metadata)
                }
            }
        }
    }

    /**
     * Performs the XMP data extraction, adding found values to the specified instance of {@link Metadata}.
     * <p>
     * The extraction is done with Adobe's XMPCore library.
     */
    public func extract(xmpBytes: Array<UInt8>, metadata: Metadata): Unit {
        extract(xmpBytes, metadata, None)
    }

    public func extract(xmpBytes: Array<UInt8>, metadata: Metadata, parentDirectory: ?Directory): Unit {
        extract(xmpBytes, 0, Int64(xmpBytes.size), metadata, parentDirectory)
    }

    public func extract(xmpBytes: Array<UInt8>, offset: Int64, length: Int64, metadata: Metadata, parentDirectory: ?Directory): Unit {
        let directory = XmpDirectory()
        if (let Some(w) <- parentDirectory) {
            directory.setParent(w)
        }
        try {
            let xmpMeta: XMPMeta
            if (offset == 0 && length == xmpBytes.size) {
                xmpMeta = XMPMetaFactory.parseFromBuffer(xmpBytes)
            } else {
                let buffer = ByteBuffer(xmpBytes[offset..(offset+length)])
                xmpMeta = XMPMetaFactory.parseFromBuffer(buffer.bytes())
            }
            directory.setXMPMeta(xmpMeta)
        } catch (e: XMPException) {
            directory.addError("Error processing XMP data: " + e.message)
        }
        if (!directory.isEmpty()) {
            metadata.addDirectory(directory)
        }
    }

    
    /**
     * Performs the XMP data extraction, adding found values to the specified instance of {@link Metadata}.
     * <p>
     * The extraction is done with Adobe's XMPCore library.
     */
    public func extract(xmpString:String, metadata:Metadata){
        extract(xmpString.toArray(), metadata, None);
    }

    
    /**
     * Performs the XMP data extraction, adding found values to the specified instance of {@link Metadata}.
     * <p>
     * The extraction is done with Adobe's XMPCore library.
     */
    public func extract(xmpString:StringValue, metadata:Metadata){
        extract(xmpString.getBytes(), metadata, None);
    }

        /**
     * Performs the XMP data extraction, adding found values to the specified instance of {@link Metadata}.
     * <p>
     * The extraction is done with Adobe's XMPCore library.
     */
    public func extract(xmpString:String, metadata:Metadata, parentDirectory:?Directory){
        var directory:XmpDirectory = XmpDirectory();

        if (let Some(w) <- parentDirectory){
            directory.setParent(w);
        }
        try {
            var xmpMeta:XMPMeta= XMPMetaFactory.parseFromBuffer(xmpString.toArray());
            directory.setXMPMeta(xmpMeta);
        } catch (e:XMPException) {
            directory.addError("Error processing XMP data: ${e.toString()}");
        }

        if (!directory.isEmpty()){
            metadata.addDirectory(directory)
        }
    }

}
