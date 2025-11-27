/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.metadata.jpeg.*
import metadata_extractor4cj.metadata.file.*
import metadata_extractor4cj.metadata.png.*
import metadata_extractor4cj.metadata.mp3.*
import metadata_extractor4cj.metadata.bmp.*
import metadata_extractor4cj.metadata.gif.*
import metadata_extractor4cj.metadata.mp4.*
import metadata_extractor4cj.metadata.avi.*
import metadata_extractor4cj.metadata.pcx.*
import metadata_extractor4cj.metadata.webp.*
import metadata_extractor4cj.metadata.ico.*
import std.fs.*
import std.io.*
import std.collection.*


public class ImageMetadataReader {
    /**
     * Reads {@link Metadata} from a {@link File} object.
     *
     * @param file a file from which the image data may be read.
     * @return a populated {@link Metadata} object containing directories of tags with values and any processing errors.
     * @throws ImageProcessingException for general processing errors.
     */
    public static func readMetadata(file: File): Metadata {
        let fileType = FileTypeDetector.detectFileType(file)
        var metadata: Metadata = Metadata()
        try {
            var fileTypeName = fileType.getName()
            match (fileTypeName) {
                case "JPEG" => metadata = JpegMetadataReader.readMetadata(file)
                case "PNG" => metadata = PngMetadataReader.readMetadata(file)
                case "MP3" => metadata = Mp3MetadataReader.readMetadata(file)
                case "BMP" => metadata = BmpMetadataReader.readMetadata(file)
                case "GIF" => metadata = GifMetadataReader.readMetadata(file)
                case "MP4" => metadata = Mp4MetadataReader.readMetadata(file)
                case "AVI" => metadata = AviMetadataReader.readMetadata(file)
                case "PCX" => metadata = PcxMetadataReader.readMetadata(file)
                case "WebP" => metadata = WebpMetadataReader.readMetadata(file) 
                case "ICO" => metadata = IcoMetadataReader.readMetadata(file)
                case "Psd" => metadata = PsdMetadataReader.readMetadata(file)
                case "EPS" => metadata = EpsMetadataReader.readMetadata(file)
                case "MOV" => metadata = QuickTimeMetadataReader.readMetadata(file)
                case "Raf" => metadata = RafMetadataReader.readMetadata(file)
                case "HEIF" => metadata = HeifMetadataReader.readMetadata(file)
                case "Tiff" | "Arw" | "Cr2" | "Nef" | "Orf" | "Rw2"
                    => metadata =  TiffMetadataReader.readMetadata(RandomAccessStreamReader(file, RandomAccessStreamReader.DEFAULT_CHUNK_LENGTH, file.length))
                case "Wav" => metadata =  WavMetadataReader.readMetadata(file)
                case "Unknown" => throw ImageProcessingException("File format could not be determined")
                case _ => return Metadata()
            }
        metadata.addDirectory(FileTypeDirectory(fileType))
        return metadata
        }catch(e:Exception){
            throw MetadataException("metadata processing failed")
        } finally {
            if(!file.isClosed()){
                file.close()
            }
        }
    }
    /**
     * Reads metadata from an {@link InputStream}.
     *
     * @param inputStream a stream from which the file data may be read.  The stream must be positioned at the
     *                    beginning of the file's data.
     * @return a populated {@link Metadata} object containing directories of tags with values and any processing errors.
     * @throws ImageProcessingException if the file type is unknown, or for general processing errors.
     */
    public static func readMetadata(byteBuffer: ByteBuffer): Metadata {
        return readMetadata(byteBuffer, -1)
    }

    /**
     * Reads metadata from an {@link InputStream} of known length.
     *
     * @param inputStream a stream from which the file data may be read.  The stream must be positioned at the
     *                    beginning of the file's data.
     * @param streamLength the length of the stream, if known, otherwise -1.
     * @return a populated {@link Metadata} object containing directories of tags with values and any processing errors.
     * @throws ImageProcessingException if the file type is unknown, or for general processing errors.
     */
    public static func readMetadata(byteBuffer: ByteBuffer,streamLength: Int64): Metadata {
        let fileType = FileTypeDetector.detectFileType(byteBuffer)
        let metadata = readMetadata(byteBuffer, streamLength, fileType)
        metadata.addDirectory(FileTypeDirectory(fileType))
        return metadata
    }

    /**
     * Reads metadata from an {@link InputStream} of known length and file type.
     *
     * @param inputStream a stream from which the file data may be read.  The stream must be positioned at the
     *                    beginning of the file's data.
     * @param streamLength the length of the stream, if known, otherwise -1.
     * @param fileType the file type of the data stream.
     * @return a populated {@link Metadata} object containing directories of tags with values and any processing errors.
     * @throws ImageProcessingException if the file type is unknown, or for general processing errors.
     */
    public static func readMetadata(byteBuffer: ByteBuffer,streamLength: Int64,fileType: FileType): Metadata {
        var fileTypeName = fileType.getName()
        match (fileTypeName) {
            case "JPEG" => return JpegMetadataReader.readMetadata(byteBuffer)
            case "PNG" => return PngMetadataReader.readMetadata(byteBuffer)
            case "MP3" => return Mp3MetadataReader.readMetadata(byteBuffer)
            case "BMP" => return BmpMetadataReader.readMetadata(byteBuffer)
            case "GIF" => return GifMetadataReader.readMetadata(byteBuffer)
            case "MP4" => return Mp4MetadataReader.readMetadata(byteBuffer)
            case "AVI" => return AviMetadataReader.readMetadata(byteBuffer)
            case "PCX" => return PcxMetadataReader.readMetadata(byteBuffer)
            case "WebP" => return WebpMetadataReader.readMetadata(byteBuffer)
            case "ICO" => return IcoMetadataReader.readMetadata(byteBuffer)
            case "Psd" => return PsdMetadataReader.readMetadata(byteBuffer)
            case "EPS" => return EpsMetadataReader.readMetadata(byteBuffer)
            case "MOV" => return QuickTimeMetadataReader.readMetadata(byteBuffer)
            case "Raf" => return RafMetadataReader.readMetadata(byteBuffer)
            case "HEIF" => return HeifMetadataReader.readMetadata(byteBuffer)
            case "Tiff" | "Arw" | "Cr2" | "Nef" | "Orf" | "Rw2"
                => TiffMetadataReader.readMetadata(RandomAccessStreamReader(byteBuffer, RandomAccessStreamReader.DEFAULT_CHUNK_LENGTH, streamLength))
            case "Wav" => return WavMetadataReader.readMetadata(byteBuffer)
            case "Unknown" => throw ImageProcessingException("File format could not be determined")
            case _ => return Metadata()
        }
    }

    private init() {
        throw Exception("Not intended for instantiation")
    }
}
