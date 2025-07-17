# metadata-extractor-cj 库

## 介绍

metadata-extractor-cj 用于从媒体文件中读取元数据。它可以处理多种文件格式，如 JPEG、TIFF、GIF、BMP 和 RAW（CRW/CR2/NEF/RW2/ORF）等，并提取这些文件中包含的各种元数据信息


前置条件：NA 

场景：
1. 支持JPEG元数据提取功能
2. 支持PNG元数据提取功能
3. 支持Mp4元数据提取功能
4. 支持BMP元数据提取功能
5. 支持AVI元数据提取功能
6. 支持MP3元数据提取功能
7. 支持GIF元数据提取功能
8. 支持ICO元数据提取
9. 支持WEBP元数据提取
10. 支持PCX元数据提取
11. 支持PSD元数据提取
12. 支持QuickTime元数据提取
13. 支持Heif元数据提取

约束：
1. 全部类型不支持xmp元数据
2. PNG类型icc元数据部分已支持（以invalid-iCCP-missing-adler32-checksum.png为例，和Java对标库比较，会多提取Red TRC，Green TRC，Blue TRC三个无效字段）

性能： NA 
  
可靠性： NA 


### 1.1 支持JPEG元数据提取功能

#### 1.1.1 主要接口

```cangjie
/*
 * 类名 - ImageMetadataReader
 * 功能 - 支持从任何支持的文件格式中读取元数据，此类是围绕其他特定元数据处理器的轻量级包装器，在提取期间，文件类型由文件头确认好后，然后将解析委托给其中一个，当前支持的类型有JpegMetadataReader（for JPEG files），PngMetadataReader（for PNG files），如果知道正在使用的类型，可以直接使用处理器，在大多数场景下，建议使用此类，更简单，更方便，更健壮。
 */
public class ImageMetadataReader {

    /**
     * 从File对象读取元数据。
     *
     * 参数 file - 可以从中读取图像数据的文件。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(file: File): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(in: InputStream): Metadata    
}
/*
 * 类名 - Metadata
 * 功能 - 保存从图像中提取的元数据值的顶级对象，元数据对象可以包含零个或多个Directory对象，每个Directory可以包含零个或多个Tag对象
 */
public class Metadata {
    /**
     * 从Metadata中获取所有包含的Directory对象的可迭代集。
     *
     * 
     * 返回值 此元数据集合中包含的Directory对象的可迭代集
     */
    public func getDirectories(): Iterable<Directory>
    
    /**
     * 从Metadata中根据元数据类型获取所有的Directory对象的可迭代集。
     *
     * 参数 Type - String 传入Directory子类型的类名字符串,例如("PngDirectory"，"FileSystemDirectory")
     * 返回值 Collection<T>
     */
    public func getDirectoriesOfType<T>(Type: String): Collection<T> where T <: Directory
    /**
     * 返回此Metadata集合中的目录计数。
     *
     *  
     * 返回值 Int64 - 解析数据集合中的目录计数
     */
    public func getDirectoryCount(): Int64
    /**
     * 从Metadata中根据元数据类型获取第一个Directory对象。
     *
     * 参数 Type - String 传入Directory子类型的类名字符串,例如("PngDirectory"，"FileSystemDirectory")
     * 返回值 T 
     */
    public func getFirstDirectoryOfType<T>(Type: String): ?T where T <: Directory
    /**
     * 判断此元数据对象中是否存在给定目录类型的对象。
     * 参数 Type - String 传入Directory子类型的类名字符串,例如("PngDirectory"，"FileSystemDirectory")
     * 返回值 Bool - 如果存在当前类型的对象返回true，反之则是false
     */
    public func containsDirectoryOfType(Type: String): Bool
    /**
     * 读取元数据值期间是否报告了任何错误。
     *
     *  
     * 返回值 Bool - 如果读取元数据值期间存在任何错误返回true，反之则是false 
     */
    public func hasErrors(): Bool
}
/*
 * 类名 - Tag
 * 功能 - 元数据的最小颗粒对象，标记Directory目录对象，提供获取该值的方法
 */
public class Tag {
    /**
     * 获取Tag类型的Int32数值。
     * 
     * 返回值 Int32
     */
    public func getTagType(): Int32
    /**
     * 获取Tag类型的Int32数值格式化后的字符穿串
     * 
     * 返回值 String
     */
    public func getTagTypeHex(): String
    /**
     * 获取TagType对应的解析出数据
     *
     * 返回值 String
     */
    public func getDescription(): String
    /**
     * 判断Directory是否有Tag名字。
     * 
     * 返回值 Bool - 如果存在Tag名字则为true,反之是false
     */
    public func hasTagName(): Bool
    /**
     * 获取Tag名称
     *
     * 返回值 String
     */
    public func getTagName(): String
    /**
     * 获取Directory名称。
     *
     * 返回值 String
     */
    public func getDirectoryName(): String
    /**
     * 获取Directory名称（Directory）+tag名称（TagName）+目录标签值（Descriptor）。
     *
     * 返回值 String
     */
    public func toString(): String

}
/*
 * 类名 - FileSystemDescriptor
 * 功能 - 文件系统描述符
 */
public class FileSystemDescriptor <: TagDescriptor<FileSystemDirectory> {

    /**
     * FileSystemDescriptor 构造器
     * 参数 directory - FileSystemDirectory类型
     */
    public init(directory: FileSystemDirectory)

    /**
     * 获取FileSystemDescriptor文件描述
     * 
     * 参数 tagType - tagType类型
     * 返回值 String 
     */
    public func getDescription(tagType: Int32): String
}
/*
 * 类名 - FileSystemDirectory
 * 功能 - 文件系统目录
 */
public class FileSystemDirectory <: Directory {

    /**
     * FileSystemDirectory 构造器
     */
    public init()

    /**
     * 获取FileSystemDirectory对象名称
     * 
     * 返回值 String 
     */
    public func getName(): String
}
/*
 * 类名 - FileSystemMetadataReader
 * 功能 - 文件系统数据读取器    
 */
public class FileSystemMetadataReader{

    /**
     * 数据读取器读取文件
     * 
     * 参数 file - File文件
     * 参数 metadata - Metadata类型
     */
    public func read(file: File, metadata: Metadata): Unit
}
/*
 * 类名 - FileTypeDescriptor
 * 功能 - 文件类型的标识符   
 */
public class FileTypeDescriptor <: TagDescriptor<FileTypeDirectory> {
    /**
     * FileSystemDirectory 构造器
     * 参数 directory - FileTypeDirectory类型
     */
    public init(directory: FileTypeDirectory)
}
/*
 * 类名 - FileTypeDirectory
 * 功能 - 文件类型的目录
 */
public class FileTypeDirectory <: Directory {
    /**
     * FileTypeDirectory 构造器
     * 参数 fileType - FileType类型
     */
    public init(fileType: FileType)

    /**
     * 获取FileTypeDirectory对象名称
     * 
     * 返回值 String 
     */
    public override func getName(): String
}
/*
 * 类名 - IccDescriptor
 * 功能 - 用于描述 ‌ICC 配置文件‌的元数据
 */
public class IccDescriptor <: TagDescriptor<IccDirectory> {

    /**
     * IccDescriptor 构造器
     * 参数 directory - IccDirectory类型
     */
    public init(directory: IccDirectory)

    /**
     * 获取IccDescriptor文件描述
     * 
     * 参数 tagType - tagType类型
     * 返回值 String 
     */
    public override func getDescription(tagType: Int32): String

    /**
     * 将Float64格式化成字符串
     * 
     * 参数 value - Float64类型
     * 参数 precision - Int64类型
     * 参数 zeroes - Bool类型，zeroes = true‌保留末尾零，zeroes = false，去除末尾零
     * 返回值 String 
     */
    public static func formatDoubleAsString(value: Float64, precision: Int64, zeroes: Bool): String
}
/*
 * 类名 - IccDirectory
 * 功能 - Icc文件类型的目录
 */
public class IccDirectory <: Directory {

    /**
     * IccDirectory 构造器
     */
    public init()

    /**
     * 获取IccDirectory对象名称
     * 
     * 返回值 String 
     */
    public override func getName(): String
}
/*
 * 类名 - IccReader
 * 功能 - Icc文件读取
 */
public class IccReader <: JpegSegmentMetadataReader & MetadataReader {
    
    /**
     * 获取检测的类型标识
     * 
     * 返回值 Iterable<JpegSegmentType> 
     */
    public func getSegmentTypes(): Iterable<JpegSegmentType>

    /**
     * 读取Jpeg方法解析
     * 
     * 参数 segments - Iterable<Array<UInt8>>
     * 参数 metadata - Metadata类型
     * 参数 segmentType - JpegSegmentType类型
     */
    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit

    /**
     * 对元数据解析
     * 参数 reader - RandomAccessReader对象
     * 参数 metadata - Metadata类型
     * 
     */
    public func extract(reader: RandomAccessReader, metadata: Metadata): Unit

    /**
     * 对元数据解析
     * 参数 reader - RandomAccessReader对象
     * 参数 metadata - Metadata类型
     * 参数 parentDirectory - Directory类型
     * 
     */
    public func extract(reader: RandomAccessReader, metadata: Metadata, parentDirectory: Directory): Unit

    /**
     * 将32位整数转换为由4个字节组成的字符串
     * 参数 d - Int32类型
     * 
     * 返回值 String
     */
    public static func getStringFromInt32(d: Int32): String
}
/*
 * 类名 - ExifReader
 * 功能 - Exchangeable Image File Format Reader（可交换图像文件解析器）
 */
public class  ExifReader <: JpegSegmentMetadataReader {

    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;metadata: 元数据模型 ;segmentType: Jpeg段类型
     * 
     * 返回值：Unit
     */
    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit
    /**
     * 功能：判断输入流是否为JpegExif
     * 参数：bytes: 输入流
     * 
     * 返回值：Bool
     */
    public static func startsWithJpegExifPreamble(bytes: Array<UInt8>): Bool
    /**
     * 功能：读取指定的TIFF格式的Exif数据
     * 参数：reader: 输入码流, metadata: 元数据模型, readerOffset: 解析器偏移量
     * 
     * 返回值：Unit
     */
    public func extract(reader: RandomAccessReader, metadata: Metadata, readerOffset: Int32): Unit
    /**
     * 功能：读取指定的TIFF格式的Exif数据
     * 参数：reader: 输入码流, metadata: 元数据模型, readerOffset: 解析器偏移量, parentDirectory:父目录
     * 
     * 返回值：Unit
     */
    public func extract(reader: RandomAccessReader, metadata: Metadata, readerOffset: Int32, parentDirectory: ?Directory): Unit
}
/*
 * 类名 - ExifTiffHandler
 * 功能 - ExifTiff处理器
 */
public class  ExifTiffHandler <: DirectoryTiffHandler {
    /**
     * 功能：构造函数
     * 参数：metadata: 元数据模型, parentDirectory: 父目录, exifStartOffset: 解析器偏移量
     * 
     * 返回值：ExifTiffHandler对象
     */
    public init(metadata: Metadata, parentDirectory: ?Directory, exifStartOffset: Int32)
    /**
     * 功能：根据不同的 TIFF 标记类型创建对应的目录（Directory）对象
     * 参数：marker:  TIFF 标记类型
     * 
     * 返回值：Unit
     */
    public func setTiffMarker(marker: Int32): Unit 
    /**
     * 功能：根据TagId尝试进入子Image File Directory
     * 参数：tagId: TagId
     * 
     * 返回值：Bool
     */
    public func tryEnterSubIfd(tagId: Int32): Bool 
    /**
     * 功能：判断是否有待处理Image File Directory
     * 
     * 返回值：Bool
     */
    public func hasFollowerIfd(): Bool
    /**
    * 功能：根据传入的格式代码（formatCode）和组件数量（componentCount）计算并返回一个整数值
    * 参数：tagId: Int32, formatCode: 格式代码, componentCount: 组件数量
    * 返回值：?Int64
    */  
    public func tryCustomProcessFormat(tagId: Int32, formatCode: Int32, componentCount: Int64): ?Int64
}

/*
 * 类名 - TiffReader
 * 功能 - Tiff处理器
 */
public class  TiffReader {
    /**
    * 功能：处理TIFF数据序列
    * 参数：reader: 输入流, handler: 接收和分发码流处理器, tiffHeaderOffset: TIFF标头开始的偏移量
    * 返回值：Unit
    */ 
    public func processTiff(reader: RandomAccessReader, handler: TiffHandler, tiffHeaderOffset: Int32): Unit
    /**
    * 功能：处理TIFF IFD
    * 参数：handler: 接收和分发码流处理器, reader: 输入流, processedIfdOffsets: 访问的IFD偏移集，可以避免在递归循环中重新访问同一IFD, ifdOffset: IFD偏移IFD数据开始的偏移量, tiffHeaderOffset: TIFF标头开始的偏移量
    * 返回值：Unit
    */ 
    public static func processIfd(handler: TiffHandler, reader: RandomAccessReader, processedIfdOffsets: Set<Int32>, ifdOffset: Int32, tiffHeaderOffset: Int32): Unit
}
/*
 * 类名 - ExifDescriptorBase
 * 功能 - ExifDescriptor基类
 */
public abstract class ExifDescriptorBase<Directory> <: TagDescriptor<Directory>{
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getInteropIndexDescription():?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getInteropVersionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getNewSubfileTypeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSubfileTypeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getImageWidthDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getImageHeightDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getBitsPerSampleDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getCompressionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getPhotometricInterpretationDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getThresholdingDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFillOrderDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getOrientationDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSamplesPerPixelDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getRowsPerStripDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getStripByteCountsDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getXResolutionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getYResolutionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getPlanarConfigurationDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getResolutionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getJpegProcDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getYCbCrSubsamplingDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getYCbCrPositioningDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getReferenceBlackWhiteDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getCfaPattern2Description(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getExposureTimeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFNumberDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getExposureProgramDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getIsoEquivalentDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSensitivityTypeRangeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getExifVersionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getComponentConfigurationDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getCompressedAverageBitsPerPixelDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getShutterSpeedDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getApertureValueDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getBrightnessValueDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getExposureBiasDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getMaxApertureValueDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSubjectDistanceDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getMeteringModeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getWhiteBalanceDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFlashDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFocalLengthDescriptionDe():?String{
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFocalLengthDescriptionIn(mm:Float64): String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getUserCommentDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getTemperatureDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getHumidityDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getPressureDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getWaterDepthDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getAccelerationDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getCameraElevationAngleDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getWindowsTitleDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getWindowsCommentDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getWindowsAuthorDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getWindowsKeywordsDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getWindowsSubjectDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFlashPixVersionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getColorSpaceDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getExifImageWidthDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getExifImageHeightDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFocalPlaneXResolutionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFocalPlaneYResolutionDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFocalPlaneResolutionUnitDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSensingMethodDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getFileSourceDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSceneTypeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getCfaPatternDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getCustomRenderedDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getExposureModeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getWhiteBalanceModeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getDigitalZoomRatioDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func get35mmFilmEquivFocalLengthDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSceneCaptureTypeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getGainControlDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getContrastDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSaturationDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSharpnessDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSubjectDistanceRangeDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getLensSpecificationDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getExtraSamplesDescription(): ?String
    /**
     * 功能：获取指定的Descriptor对象
     * 返回值 ?String
     */
    public func getSampleFormatDescription(): ?String
}
/*
 * 类名 - ExifIFD0Descriptor
 * 功能 - ExifIFD0Descriptor
 */
public class ExifIFD0Descriptor <: ExifDescriptorBase<ExifIFD0Directory>{
      /**
     * 构造方法
     * 参数 ExifIFD0Directory
     */
    public init(directory: ExifIFD0Directory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - ExifImageDescriptor
 * 功能 - ExifImageDescriptor
 */
public class ExifImageDescriptor <: ExifDescriptorBase<ExifImageDirectory>{
      /**
     * 构造方法
     * 参数 ExifImageDirectory
     */
    public init(directory: ExifImageDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - ExifInteropDescriptor
 * 功能 - ExifInteropDescriptor
 */
public class ExifInteropDescriptor <: ExifDescriptorBase<ExifInteropDirectory>{
      /**
     * 构造方法
     * 参数 ExifInteropDirectory
     */
    public init(directory: ExifInteropDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - ExifSubIFDDescriptor
 * 功能 - ExifSubIFDDescriptor
 */
public class ExifSubIFDDescriptor <: ExifDescriptorBase<ExifSubIFDDirectory> {
      /**
     * 构造方法
     * 参数 ExifSubIFDDirectory
     */
    public init(directory: ExifSubIFDDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - ExifThumbnailDescriptor
 * 功能 - ExifThumbnailDescriptor
 */
public class ExifThumbnailDescriptor <: ExifDescriptorBase<ExifThumbnailDirectory> {
      /**
     * 构造方法
     * 参数 ExifThumbnailDirectory
     */
    public init(directory: ExifThumbnailDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String


}

/*
 * 类名 - ExifDirectoryBase
 * 功能 - ExifDirectory基类
 */
public abstract class ExifDirectoryBase <: Directory{
    /**
     * 构造方法
     */
    public init()
}

/*
 * 类名 - ExifIFD0Directory
 * 功能 - ExifIFD0Directory
 */
public class ExifIFD0Directory <: ExifDirectoryBase{
    /**
     * 构造方法
     */
    public init()
    /**
     * 功能：获取类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagName
     * 返回值 TagName
     */
    public override func getName():String
}

/*
 * 类名 - ExifImageDirectory
 * 功能 - ExifImageDirectory
 */
public class ExifImageDirectory <: ExifDirectoryBase{
    /**
     * 构造方法
     */
    public init()
    /**
     * 功能：获取类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagName
     * 返回值 TagName
     */
    public override func getName():String
}

/*
 * 类名 - ExifInteropDirectory
 * 功能 - ExifInteropDirectory
 */
public class ExifInteropDirectory <: ExifDirectoryBase{
    /**
     * 构造方法
     */
    public init()
    /**
     * 功能：获取类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagName
     * 返回值 TagName
     */
    public override func getName():String
}

/*
 * 类名 - ExifSubIFDDirectory
 * 功能 - ExifSubIFDDirectory
 */
public class ExifSubIFDDirectory <: ExifDirectoryBase{
    /**
     * 构造方法
     */
    public init()
    /**
     * 功能：获取类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagName
     * 返回值 TagName
     */
    public override func getName():String
}

/*
 * 类名 - ExifThumbnailDirectory
 * 功能 - ExifThumbnailDirectory
 */
public class ExifThumbnailDirectory <: ExifDirectoryBase{
    /**
     * 构造方法
     */
    public init()
    /**
     * 构造方法
     * 参数：exifStartOffset EXIF元数据在文件中的起始偏移量
     */
    public init(exifStartOffset: Int32)
    /**
     * 功能：获取类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagName
     * 返回值 TagName
     */
    public override func getName():String
    /**
     * 功能：获取Exif元数据在文件中的起始偏移量
     * 返回值 Int32
     */
    public func getExifStartOffset(): Int32
    public override func getName():String
    /**
     * 功能：获取最外层数据流中缩略图数据的偏移量
     * 返回值 Int32
     */
    public func getAdjustedThumbnailOffset(): ?Int32
}
/*
 * 类名 - AppleMakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class AppleMakernoteDescriptor <: TagDescriptor<AppleMakernoteDirectory> {
    
    /**
     * AppleMakernoteDescriptor 构造器
     * 参数 directory - AppleMakernoteDirectory 对象
     */
    public init(directory: AppleMakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取Hdr图像类型描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getHdrImageTypeDescription(): ?String

    /**
     * 获取加速矢量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getAccelerationVectorDescription(): ?String 

}
/*
 * 类名 - AppleMakernoteDirectory
 * 功能 - AppleMakernote格式目录
 */
public class AppleMakernoteDirectory <: Directory {
    
    /**
     * AppleMakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - AppleMakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - AppleRunTimeMakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class AppleRunTimeMakernoteDescriptor <: TagDescriptor<AppleRunTimeMakernoteDirectory> {
    
    /**
     * AppleRunTimeMakernoteDescriptor 构造器
     * 参数 directory - AppleRunTimeMakernoteDirectory 对象
     */
    public init(directory: AppleRunTimeMakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取标志描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlagsDescription(): ?String

    /**
     * 获取值描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getValueDescription(): ?String

}
/*
 * 类名 - AppleRunTimeMakernoteDirectory
 * 功能 - AppleRunTimeMakernote 格式目录
 */
public class AppleRunTimeMakernoteDirectory <: Directory {
    
    /**
     * AppleRunTimeMakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - AppleRunTimeMakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - CanonMakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class CanonMakernoteDescriptor <: TagDescriptor<CanonMakernoteDirectory> {
    
    /**
     * CanonMakernoteDescriptor 构造器
     * 参数 directory - CanonMakernoteDirectory 对象
     */
    public init(directory: CanonMakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * getSerialNumberDescription
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSerialNumberDescription(): ?String

    /**
     * 获取闪光偏差描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashBiasDescription(): ?String

    /**
     * 获取AfPoint使用说明描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getAfPointUsedDescription(): ?String

    /**
     * 获取标签焦点描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getTagAfPointsInFocus(): ?String

    /**
     * 获取白平衡描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getWhiteBalanceDescription(): ?String

    /**
     * 获取焦点模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusMode2Description(): ?String

    /**
     * 获取Flash详细信息描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashDetailsDescription(): ?String

    /**
     * 获取每毫米焦单位描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocalUnitsPerMillimetreDescription(): ?String

    /**
     * 获取短焦长度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getShortFocalLengthDescription(): ?String

    /**
     * 获取长焦长度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getLongFocalLengthDescription(): ?String

    /**
     * 获取曝光模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getExposureModeDescription(): ?String

    /**
     * 获取镜头类型描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getLensTypeDescription(): ?String

    /**
     * 获取最大光圈描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getMaxApertureDescription(): ?String

    /**
     * 获取最小光圈描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getMinApertureDescription(): ?String

    /**
     * 获取AfPoint选定描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getAfPointSelectedDescription(): ?String

    /**
     * 获取计量模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getMeteringModeDescription(): ?String

    /**
     * 获取Iso描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getIsoDescription(): ?String

    /**
     * 获取锐度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSharpnessDescription(): ?String

    /**
     * 获取饱和度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSaturationDescription(): ?String

    /**
     * 获取对比度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getContrastDescription(): ?String

    /**
     * 获取拍摄模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getEasyShootingModeDescription(): ?String

    /**
     * 获取图像大小描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getImageSizeDescription(): ?String

    /**
     * 获取焦点模式1描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusMode1Description(): ?String

    /**
     * 获取连续模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getContinuousDriveModeDescription(): ?String

    /**
     * 获取闪光模式说明
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashModeDescription(): ?String

    /**
     * 获取自定时器延迟描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSelfTimerDelayDescription(): ?String

    /**
     * 获取宏模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getMacroModeDescription(): ?String

    /**
     * 获取质量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getQualityDescription(): ?String

    /**
     * 获取数字变焦描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getDigitalZoomDescription(): ?String

    /**
     * 获取录制模式说明
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getRecordModeDescription(): ?String

    /**
     * 获取焦点类型描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusTypeDescription(): ?String

    /**
     * 获取Flash活动描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashActivityDescription(): ?String 

    /**
     * 获取焦点连续描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusContinuousDescription(): ?String

    /**
     * 获取AES设置描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getAESettingDescription(): ?String

    /**
     * 获取显示光圈描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getDisplayApertureDescription(): ?String

    /**
     * 获取点测光模式说明
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSpotMeteringModeDescription(): ?String
    
    /**
     * 获取照片效果描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getPhotoEffectDescription(): ?String

    /**
     * 获取手动闪光输出描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getManualFlashOutputDescription(): ?String

    /**
     * 获取色调描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getColorToneDescription(): ?String

    /**
     * 获取SRaw质量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSRawQualityDescription(): ?String
}
/*
 * 类名 - CanonMakernoteDirectory
 * 功能 - CanonMakernote 格式目录
 */
public class CanonMakernoteDirectory <: Directory {
    
    /**
     * CanonMakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - CanonMakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - CasioType1MakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class CasioType1MakernoteDescriptor <: TagDescriptor<CasioType1MakernoteDirectory> {
    
    /**
     * CasioType1MakernoteDescriptor 构造器
     * 参数 directory - CasioType1MakernoteDirectory 对象
     */
    public init(directory: CasioType1MakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取录制模式说明
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getRecordingModeDescription(): ?String

    /**
     * 获取质量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getQualityDescription(): ?String 

    /**
     * 获取聚焦模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusingModeDescription(): ?String

    /**
     * 获取闪光模式说明
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashModeDescription(): ?String 

    /**
     * 获取闪光强度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashIntensityDescription(): ?String

    /**
     * 获取对象距离描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getObjectDistanceDescription(): ?String 

    /**
     * 获取Hdr图像类型描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getWhiteBalanceDescription(): ?String

    /**
     * 获取加速矢量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getDigitalZoomDescription(): ?String 

    /**
     * 获取Hdr图像类型描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSharpnessDescription(): ?String

    /**
     * 获取加速矢量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getContrastDescription(): ?String 

    /**
     * 获取饱和度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSaturationDescription(): ?String

    /**
     * 获取Ccd灵敏度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getCcdSensitivityDescription(): ?String 

}
/*
 * 类名 - CasioType1MakernoteDirectory
 * 功能 - CasioType1Makernote 格式目录
 */
public class CasioType1MakernoteDirectory <: Directory {
    
    /**
     * CasioType1MakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - CasioType1MakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - CasioType2MakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class CasioType2MakernoteDescriptor <: TagDescriptor<CasioType2MakernoteDirectory> {
    
    /**
     * CasioType2MakernoteDescriptor 构造器
     * 参数 directory - CasioType2MakernoteDirectory 对象
     */
    public init(directory: CasioType2MakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取缩略图尺寸描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getThumbnailDimensionsDescription(): ?String

    /**
     * 获取缩略图大小描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getThumbnailSizeDescription(): ?String

    /**
     * 获取缩略图偏移描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getThumbnailOffsetDescription(): ?String

    /**
     * 获取质量模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getQualityModeDescription(): ?String

    /**
     * 获取图像大小描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getImageSizeDescription(): ?String

    /**
     * 获取焦点模式1说明
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusMode1Description(): ?String

    /**
     * 获取灵敏度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getIsoSensitivityDescription(): ?String

    /**
     * 获取白平衡1描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getWhiteBalance1Description(): ?String

    /**
     * 获取焦长描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocalLengthDescriptions(): ?String

    /**
     * 获取饱和度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSaturationDescription(): ?String

    /**
     * 获取对比度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getContrastDescription(): ?String

    /**
     * 获取锐度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSharpnessDescription(): ?String

    /**
     * 获取卡西欧预览缩略图描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getCasioPreviewThumbnailDescription(): ?String

    /**
     * 获取白平衡偏差描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getWhiteBalanceBiasDescription(): ?String

    /**
     * 获取白平衡2描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getWhiteBalance2Description(): ?String

    /**
     * 获取对象距离描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getObjectDistanceDescription(): ?String

    /**
     * 获取闪光距离描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashDistanceDescription(): ?String

    /**
     * 获取录制模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getRecordModeDescription(): ?String

    /**
     * 获取自拍定时器描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSelfTimerDescription(): ?String

    /**
     * 获取质量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getQualityDescription(): ?String

    /**
     * 获取焦点模式2说明
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusMode2Description(): ?String

    /**
     * 获取时区描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getTimeZoneDescription(): ?String

    /**
     * 获取CcdIso灵敏度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getCcdIsoSensitivityDescription(): ?String

    /**
     * 获取颜色模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getColourModeDescription(): ?String

    /**
     * 获取增强描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getEnhancementDescription(): ?String

    /**
     * 获取筛选器描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFilterDescription(): ?String
}

/*
 * 类名 - CasioType2MakernoteDirectory
 * 功能 - CasioType2Makernote格式目录
 */
public class CasioType2MakernoteDirectory <: Directory {
    
    /**
     * CasioType2MakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - CasioType2MakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - FujifilmMakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class FujifilmMakernoteDescriptor <: TagDescriptor<FujifilmMakernoteDirectory> {
    
    /**
     * FujifilmMakernoteDescriptor 构造器
     * 参数 directory - FujifilmMakernoteDirectory 对象
     */
    public init(directory: FujifilmMakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取Makernote版本描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getMakernoteVersionDescription(): ?String

    /**
     * 获取清晰度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSharpnessDescription(): ?String 

    /**
     * 获取白平衡描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getWhiteBalanceDescription(): ?String

    /**
     * 获取颜色饱和度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getColorSaturationDescription(): ?String 

    /**
     * 获取音调描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getToneDescription(): ?String

    /**
     * 获取对比度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getContrastDescription(): ?String 

    /**
     * 获取降噪描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getNoiseReductionDescription(): ?String

    /**
     * 获取HighIso降噪描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getHighIsoNoiseReductionDescription(): ?String 

    /**
     * 获取闪光模式说明描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashModeDescription(): ?String

    /**
     * 获取闪光曝光值描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashExposureValueDescription(): ?String 

    /**
     * 获取宏描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getMacroDescription(): ?String

    /**
     * 获取聚焦模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusModeDescription(): ?String 

    /**
     * 获取慢同步描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSlowSyncDescription(): ?String

    /**
     * 获取图片模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getPictureModeDescription(): ?String 

    /**
     * 获取Exr自动描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getExrAutoDescription(): ?String

    /**
     * 获取Exr模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getExrModeDescription(): ?String

    /**
     * 获取自动支撑描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getAutoBracketingDescription(): ?String 

    /**
     * 获取精细像素颜色描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFinePixColorDescription(): ?String 

    /**
     * 获取模糊警告说明描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getBlurWarningDescription(): ?String 

    /**
     * 获取焦点警告说明描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusWarningDescription(): ?String 

    /**
     * 获取自动曝光警告描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getAutoExposureWarningDescription(): ?String 

    /**
     * 获取动态范围描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getDynamicRangeDescription(): ?String 

    /**
     * 获取Film模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFilmModeDescription(): ?String 

    /**
     * 获取动态范围设置说明描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getDynamicRangeSettingDescription(): ?String 

}
/*
 * 类名 - FujifilmMakernoteDirectory
 * 功能 - FujifilmMakernote格式目录
 */
public class FujifilmMakernoteDirectory <: Directory {
    
    /**
     * FujifilmMakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - FujifilmMakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - KodakMakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class KodakMakernoteDescriptor <: TagDescriptor<KodakMakernoteDirectory> {
    
    /**
     * KodakMakernoteDescriptor 构造器
     * 参数 directory - KodakMakernoteDirectory 对象
     */
    public init(directory: KodakMakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取质量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getQualityDescription(): ?String

    /**
     * 获取突发模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getBurstModeDescription(): ?String

    /**
     * 获取快门模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getShutterModeDescription(): ?String

    /**
     * 获取焦点模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusModeDescription(): ?String

    /**
     * 获取白平衡描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getWhiteBalanceDescription(): ?String

    /**
     * 获取FlashMode描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashModeDescription(): ?String

    /**
     * 获取Flash触发描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFlashFiredDescription(): ?String

    /**
     * 获取颜色模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getColorModeDescription(): ?String

    /**
     * 获取清晰度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getSharpnessDescription(): ?String

}

/*
 * 类名 - KodakMakernoteDirectory
 * 功能 - KodakMakernote格式目录
 */
public class KodakMakernoteDirectory <: Directory {
    
    /**
     * KodakMakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - KodakMakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - NikonPictureControl1Descriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class NikonPictureControl1Descriptor <: TagDescriptor<NikonPictureControl1Directory> {
    
    /**
     * NikonPictureControl1Descriptor 构造器
     * 参数 directory - NikonPictureControl1Directory 对象
     */
    public init(directory: NikonPictureControl1Directory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取图片控制调整描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getPictureControlAdjustDescription(): ?String

    /**
     * 获取过滤器效果描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFilterEffectDescription(): ?String 

    /**
     * 获取调色效果描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getToningEffectDescription(): ?String 

}
/*
 * 类名 - NikonPictureControl1Directory
 * 功能 - NikonPictureControl1格式目录
 */
public class NikonPictureControl1Directory <: Directory {
    
    /**
     * NikonPictureControl1Directory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - NikonPictureControl1Directory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String

    /**
     * 读取字节数组，构建NikonPictureControl1Directory对象
     * 参数 bytes - Array<UInt8>类型数据
     * 返回值 NikonPictureControl1Directory - NikonPictureControl1Directory对象
     */
    public static func read(bytes: Array<UInt8>): NikonPictureControl1Directory
}
/*
 * 类名 - NikonPictureControl2Descriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class NikonPictureControl2Descriptor <: TagDescriptor<NikonPictureControl2Directory> {
    
    /**
     * NikonPictureControl2Descriptor 构造器
     * 参数 directory - NikonPictureControl2Directory 对象
     */
    public init(directory: NikonPictureControl2Directory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取图片控制调整描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getPictureControlAdjustDescription(): ?String

    /**
     * 获取过滤器效果描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFilterEffectDescription(): ?String

    /**
     * 获取调色效果描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getToningEffectDescription(): ?String

}
/*
 * 类名 - NikonPictureControl2Directory
 * 功能 - NikonPictureControl2格式目录
 */
public class NikonPictureControl2Directory <: Directory {
    
    /**
     * NikonPictureControl2Directory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - NikonPictureControl2Directory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String

    /**
     * 读取字节数组，构建NikonPictureControl2Directory对象
     * 参数 bytes - Array<UInt8>类型数据
     * 返回值 NikonPictureControl2Directory - NikonPictureControl2Directory对象
     */
    public static func read(bytes: Array<UInt8>): NikonPictureControl2Directory
}
/*
 * 类名 - NikonType1MakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class NikonType1MakernoteDescriptor <: TagDescriptor<NikonType1MakernoteDirectory> {
    
    /**
     * NikonType1MakernoteDescriptor 构造器
     * 参数 directory - NikonType1MakernoteDirectory 对象
     */
    public init(directory: NikonType1MakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取质量描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getQualityDescription(): ?String

    /**
     * 获取颜色模式描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getColorModeDescription(): ?String

    /**
     * 获取图像调整描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getImageAdjustmentDescription(): ?String

    /**
     * 获取Ccd灵敏度描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getCcdSensitivityDescription(): ?String

    /**
     * 获取白平衡描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getWhiteBalanceDescription(): ?String

    /**
     * 获取焦点描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getFocusDescription(): ?String

    /**
     * 获取数字变焦描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getDigitalZoomDescription(): ?String

    /**
     * 获取转换器描述
     * 返回值 ?String - 获取对应的Descriptor对象
     */
    public func getConverterDescription(): ?String

}
/*
 * 类名 - NikonType1MakernoteDirectory
 * 功能 - NikonType1Makernote格式目录
 */
public class NikonType1MakernoteDirectory <: Directory {
    
    /**
     * NikonType1MakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - NikonType1MakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - KyoceraMakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class KyoceraMakernoteDescriptor <: TagDescriptor<KyoceraMakernoteDirectory> {
    
    /**
     * KyoceraMakernoteDescriptor 构造器
     * 参数 directory - KyoceraMakernoteDirectory 对象
     */
    public init(directory: KyoceraMakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取专有缩略图数据描述
     * 返回值 ?String - 获取专有缩略图数据描述
     */
    public func getProprietaryThumbnailDataDescription(): ?String

}
/*
 * 类名 - KyoceraMakernoteDirectory
 * 功能 - KyoceraMakernote格式目录
 */
public class KyoceraMakernoteDirectory <: Directory {
    
    /**
     * KyoceraMakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - KyoceraMakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - NikonType2MakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class NikonType2MakernoteDescriptor <: TagDescriptor<NikonType2MakernoteDirectory> {
    
    /**
     * NikonType2MakernoteDescriptor 构造器
     * 参数 directory - NikonType2MakernoteDirectory 对象
     */
    public init(directory: NikonType2MakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取程序移位描述
     * 返回值 ?String - 获取程序移位描述
     */
    public func getProgramShiftDescription(): ?String

    /**
     * 获取曝光差异描述
     * 返回值 ?String - 获取曝光差异描述
     */
    public func getExposureDifferenceDescription(): ?String

    /**
     * 获取镜头描述
     * 返回值 ?String - 获取镜头描述
     */
    public func getLensDescription(): ?String

    /**
     * 获取色调调整描述
     * 返回值 ?String - 获取色调调整描述
     */
    public func getHueAdjustmentDescription(): ?String

    /**
     * 获取颜色模式描述
     * 返回值 ?String - 获取颜色模式描述
     */
    public func getColorModeDescription(): ?String

    /**
     * 获取自动闪光补偿描述
     * 返回值 ?String - 获取自动闪光补偿描述
     */
    public func getAutoFlashCompensationDescription(): ?String

    /**
     * 获取闪光曝光补偿描述
     * 返回值 ?String - 获取闪光曝光补偿描述
     */
    public func getFlashExposureCompensationDescription(): ?String

    /**
     * 获取闪光灯支架补偿描述
     * 返回值 ?String - 获取闪光灯支架补偿描述
     */
    public func getFlashBracketCompensationDescription(): ?String

    /**
     * 获取曝光调整说明描述
     * 返回值 ?String - 获取曝光调整说明描述
     */
    public func getExposureTuningDescription(): ?String

    /**
     * 获取镜头光圈描述
     * 返回值 ?String - 获取镜头光圈描述
     */
    public func getLensStopsDescription(): ?String

    /**
     * 获取颜色空间描述
     * 返回值 ?String - 获取颜色空间描述
     */
    public func getColorSpaceDescription(): ?String

    /**
     * 获取活动照明描述
     * 返回值 ?String - 获取活动照明描述
     */
    public func getActiveDLightingDescription(): ?String

    /**
     * 获取VignetteControl描述
     * 返回值 ?String - 获取VignetteControl描述
     */
    public func getVignetteControlDescription(): ?String

    /**
     * 获取Iso设置描述
     * 返回值 ?String - 获取Iso设置描述
     */
    public func getIsoSettingDescription(): ?String

    /**
     * 获取数字变焦描述
     * 返回值 ?String - 获取数字变焦描述
     */
    public func getDigitalZoomDescription(): ?String

    /**
     * 获取Flash使用描述
     * 返回值 ?String - 获取Flash使用描述
     */
    public func getFlashUsedDescription(): ?String

    /**
     * 获取自动对焦位置描述
     * 返回值 ?String - 获取自动对焦位置描述
     */
    public func getAutoFocusPositionDescription(): ?String

    /**
     * 获取固件版本描述
     * 返回值 ?String - 获取固件版本描述
     */
    public func getFirmwareVersionDescription(): ?String

    /**
     * 获取镜头类型描述
     * 返回值 ?String - 获取镜头类型描述
     */
    public func getLensTypeDescription(): ?String

    /**
     * 获取拍摄模式描述
     * 返回值 ?String - 获取拍摄模式描述
     */
    public func getShootingModeDescription(): ?String

    /**
     * 获取NEF压缩描述
     * 返回值 ?String - 获取NEF压缩描述
     */
    public func getNEFCompressionDescription(): ?String

    /**
     * 获得高噪声降低描述
     * 返回值 ?String - 获得高噪声降低描述
     */
    public func getHighISONoiseReductionDescription(): ?String

    /**
     * 获取通电时间描述
     * 返回值 ?String - 获取通电时间描述
     */
    public func getPowerUpTimeDescription(): ?String

}
/*
 * 类名 - NikonType2MakernoteDirectory
 * 功能 - NikonType2Makernote格式目录
 */
public class NikonType2MakernoteDirectory <: Directory {
    
    /**
     * NikonType2MakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - NikonType2MakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String

    /**
     * 获取TagType对应的解密的Array<Int32>数据
     * 参数 tagType - Int32类型
     * 返回值 ?Array<Int32> - 获取TagType对应的Array<Int32>数据
     */
    public func getDecryptedIntArray(tagType: Int32): ?Array<Int32>
}
/*
 * 类名 - SonyTag9050bDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class SonyTag9050bDescriptor <: TagDescriptor<SonyTag9050bDirectory> {
    
    /**
     * SonyTag9050bDescriptor 构造器
     * 参数 directory - SonyTag9050bDirectory 对象
     */
    public init(directory: SonyTag9050bDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取Flash状态描述
     * 返回值 ?String - 获取Flash状态描述
     */
    public func getFlashStatusDescription(): ?String

    /**
     * 获取索尼曝光时间描述
     * 返回值 ?String - 获取索尼曝光时间描述
     */
    public func getSonyExposureTimeDescription(): ?String

    /**
     * 获取内部序列号描述
     * 返回值 ?String - 获取内部序列号描述
     */
    public func getInternalSerialNumberDescription(): ?String

}
/*
 * 类名 - SonyTag9050bDirectory
 * 功能 - SonyTag9050b格式目录
 */
public class SonyTag9050bDirectory <: Directory {
    
    /**
     * SonyTag9050bDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - SonyTag9050bDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String

    /**
     * 读取字节数组，构建SonyTag9050bDirectory对象
     * 参数 bytes - Array<UInt8>数据
     * 返回值 SonyTag9050bDirectory - SonyTag9050bDirectory对象
     */
    public static func read(bytes: Array<UInt8>): SonyTag9050bDirectory
}
/*
 * 类名 - SonyType1MakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class SonyType1MakernoteDescriptor <: TagDescriptor<SonyType1MakernoteDirectory> {
    
    /**
     * SonyType1MakernoteDescriptor 构造器
     * 参数 directory - SonyType1MakernoteDirectory 对象
     */
    public init(directory: SonyType1MakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取Flash状态描述
     * 返回值 ?String - 获取Flash状态描述
     */
    public func getImageQualityDescription(): ?String

    /**
     * 获取索尼曝光时间描述
     * 返回值 ?String - 获取索尼曝光时间描述
     */
    public func getFlashExposureCompensationDescription(): ?String

    /**
     * 获取遥控转换器描述
     * 返回值 ?String - 获取遥控转换器描述
     */
    public func getTeleconverterDescription(): ?String

    /**
     * 获取白平衡描述
     * 返回值 ?String - 获取白平衡描述
     */
    public func getWhiteBalanceDescription(): ?String

    /**
     * 获取色温描述
     * 返回值 ?String - 获取色温描述
     */
    public func getColorTemperatureDescription(): ?String

    /**
     * 获取场景模式描述
     * 返回值 ?String - 获取场景模式描述
     */
    public func getSceneModeDescription(): ?String

    /**
     * 获取区域匹配描述
     * 返回值 ?String - 获取区域匹配描述
     */
    public func getZoneMatchingDescription(): ?String

    /**
     * 获取动态范围优化器描述
     * 返回值 ?String - 获取动态范围优化器描述
     */
    public func getDynamicRangeOptimizerDescription(): ?String

    /**
     * 获取图像稳定描述
     * 返回值 ?String - 获取图像稳定描述
     */
    public func getImageStabilizationDescription(): ?String

    /**
     * 获取颜色模式描述
     * 返回值 ?String - 获取颜色模式描述
     */
    public func getColorModeDescription(): ?String

    /**
     * 获取宏描述
     * 返回值 ?String - 获取宏描述
     */
    public func getMacroDescription(): ?String

    /**
     * 获取曝光模式描述
     * 返回值 ?String - 获取曝光模式描述
     */
    public func getExposureModeDescription(): ?String

    /**
     * 获取Jpeg质量描述
     * 返回值 ?String - 获取Jpeg质量描述
     */
    public func getJpegQualityDescription(): ?String

    /**
     * 获取Ant模糊描述
     * 返回值 ?String - 获取Ant模糊描述
     */
    public func getAntiBlurDescription(): ?String

    /**
     * 获取长时间曝光降噪描述
     * 返回值 ?String - 获取长时间曝光降噪描述
     */
    public func getLongExposureNoiseReductionDescription(): ?String

    /**
     * 获得高Iso降噪描述
     * 返回值 ?String - 获得高Iso降噪描述
     */
    public func getHighIsoNoiseReductionDescription(): ?String

    /**
     * 获取图片效果描述
     * 返回值 ?String - 获取图片效果描述
     */
    public func getPictureEffectDescription(): ?String

    /**
     * 获取柔肤效果描述
     * 返回值 ?String - 获取柔肤效果描述
     */
    public func getSoftSkinEffectDescription(): ?String

    /**
     * 获取渐晕校正描述
     * 返回值 ?String - 获取渐晕校正描述
     */
    public func getVignettingCorrectionDescription(): ?String

    /**
     * 获取横向色差描述
     * 返回值 ?String - 获取横向色差描述
     */
    public func getLateralChromaticAberrationDescription(): ?String

    /**
     * 获取失真校正描述
     * 返回值 ?String - 获取失真校正描述
     */
    public func getDistortionCorrectionDescription(): ?String

    /**
     * 获取自动肖像框架描述
     * 返回值 ?String - 获取自动肖像框架描述
     */
    public func getAutoPortraitFramedDescription(): ?String

    /**
     * 获取聚焦模式描述
     * 返回值 ?String - 获取聚焦模式描述
     */
    public func getFocusModeDescription(): ?String

    /**
     * 获取AF点选定描述
     * 返回值 ?String - 获取AF点选定描述
     */
    public func getAFPointSelectedDescription(): ?String

    /**
     * 获取索尼型号ID描述
     * 返回值 ?String - 获取索尼型号ID描述
     */
    public func getSonyModelIdDescription(): ?String

    /**
     * 获取AF模式描述
     * 返回值 ?String - 获取AF模式描述
     */
    public func getAFModeDescription(): ?String

    /**
     * 获取AF照明器描述
     * 返回值 ?String - 获取AF照明器描述
     */
    public func getAFIlluminatorDescription(): ?String

    /**
     * 获取Flash级别描述
     * 返回值 ?String - 获取Flash级别描述
     */
    public func getFlashLevelDescription(): ?String

    /**
     * 获取发布模式描述
     * 返回值 ?String - 获取发布模式描述
     */
    public func getReleaseModeDescription(): ?String

    /**
     * 获取序列号描述
     * 返回值 ?String - 获取序列号描述
     */
    public func getSequenceNumberDescription(): ?String

}
/*
 * 类名 - SonyType1MakernoteDirectory
 * 功能 - SonyType1Makernote格式目录
 */
public class SonyType1MakernoteDirectory <: Directory {
    
    /**
     * SonyType1MakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - SonyType1MakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - SonyType6MakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class SonyType6MakernoteDescriptor <: TagDescriptor<SonyType6MakernoteDirectory> {

    /**
     * SonyType6MakernoteDescriptor 构造器
     * 参数 directory - SonyType6MakernoteDirectory 对象
     */
    public init(directory: SonyType6MakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取Makernote标签中的缩略图版本描述
     * 返回值 ?String - 获取Makernote标签中的缩略图版本描述
     */
    public func getMakernoteThumbVersionDescription(): ?String
}
/*
 * 类名 - SonyType6MakernoteDirectory
 * 功能 - SonyType6Makernote格式目录
 */
public class SonyType6MakernoteDirectory <: Directory {
    
    /**
     * SonyType6MakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - SonyType6MakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - SonyEncodedDataDirectoryBase
 * 功能 - SonyEncodedData索尼编码数据目录库
 */
public abstract open class SonyEncodedDataDirectoryBase <: Directory {

}
/*
 * 类名 - PanasonicMakernoteDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class PanasonicMakernoteDescriptor <: TagDescriptor<PanasonicMakernoteDirectory> {

    /**
     * PanasonicMakernoteDescriptor 构造器
     * 参数 directory - PanasonicMakernoteDirectory 对象
     */
    public init(directory: PanasonicMakernoteDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取质量模式描述
     * 返回值 ?String - 获取质量模式描述
     */
    public func getQualityModeDescription(): ?String

    /**
     * 获取版本描述
     * 返回值 ?String - 获取版本描述
     */
    public func getVersionDescription(): ?String

    /**
     * 获取白平衡描述
     * 返回值 ?String - 获取白平衡描述
     */
    public func getWhiteBalanceDescription(): ?String

    /**
     * 获取聚焦模式描述
     * 返回值 ?String - 获取聚焦模式描述
     */
    public func getFocusModeDescription(): ?String

    /**
     * 获取Af区域模式描述
     * 返回值 ?String - 获取Af区域模式描述
     */
    public func getAfAreaModeDescription(): ?String

    /**
     * 获取图像稳定描述
     * 返回值 ?String - 获取图像稳定描述
     */
    public func getImageStabilizationDescription(): ?String

    /**
     * 获取宏模式描述
     * 返回值 ?String - 获取宏模式描述
     */
    public func getMacroModeDescription(): ?String

    /**
     * 获取录制模式描述
     * 返回值 ?String - 获取录制模式描述
     */
    public func getRecordModeDescription(): ?String

    /**
     * 获取音频描述
     * 返回值 ?String - 获取音频描述
     */
    public func getAudioDescription(): ?String

    /**
     * 获取未知数据转储描述
     * 返回值 ?String - 获取未知数据转储描述
     */
    public func getUnknownDataDumpDescription(): ?String

    /**
     * 获取颜色效果描述
     * 返回值 ?String - 获取颜色效果描述
     */
    public func getColorEffectDescription(): ?String

    /**
     * 获取正常运行时间描述
     * 返回值 ?String - 获取正常运行时间描述
     */
    public func getUptimeDescription(): ?String

    /**
     * 获取突发模式描述
     * 返回值 ?String - 获取突发模式描述
     */
    public func getBurstModeDescription(): ?String

    /**
     * 获取对比度模式描述
     * 返回值 ?String - 获取对比度模式描述
     */
    public func getContrastModeDescription(): ?String

    /**
     * 获取降噪描述
     * 返回值 ?String - 获取降噪描述
     */
    public func getNoiseReductionDescription(): ?String

    /**
     * 获取自拍定时器描述
     * 返回值 ?String - 获取自拍定时器描述
     */
    public func getSelfTimerDescription(): ?String

    /**
     * 获取旋转描述
     * 返回值 ?String - 获取旋转描述
     */
    public func getRotationDescription(): ?String

    /**
     * 获取辅助灯描述
     * 返回值 ?String - 获取辅助灯描述
     */
    public func getAfAssistLampDescription(): ?String

    /**
     * 获取颜色模式描述
     * 返回值 ?String - 获取颜色模式描述
     */
    public func getColorModeDescription(): ?String

    /**
     * 获取光学变焦模式描述
     * 返回值 ?String - 获取光学变焦模式描述
     */
    public func getOpticalZoomModeDescription(): ?String

    /**
     * 获取转换镜头描述
     * 返回值 ?String - 获取转换镜头描述
     */
    public func getConversionLensDescription(): ?String

    /**
     * 获取对比度描述
     * 返回值 ?String - 获取对比度描述
     */
    public func getContrastDescription(): ?String

    /**
     * 获取世界时间位置描述
     * 返回值 ?String - 获取世界时间位置描述
     */
    public func getWorldTimeLocationDescription(): ?String

    /**
     * 获取高级场景模式描述
     * 返回值 ?String - 获取高级场景模式描述
     */
    public func getAdvancedSceneModeDescription(): ?String

    /**
     * 获取检测到的人脸描述
     * 返回值 ?String - 获取检测到的人脸描述
     */
    public func getDetectedFacesDescription(): ?String

    /**
     * 获取变换描述
     * 返回值 ?String - 获取变换描述
     */
    public func getTransformDescription(): ?String

    /**
     * 获取Transform1描述
     * 返回值 ?String - 获取Transform1描述
     */
    public func getTransform1Description(): ?String

    /**
     * 获取智能曝光描述
     * 返回值 ?String - 获取智能曝光描述
     */
    public func getIntelligentExposureDescription(): ?String

    /**
     * 获取闪光警告描述
     * 返回值 ?String - 获取闪光警告描述
     */
    public func getFlashWarningDescription(): ?String

    /**
     * 获取国家描述
     * 返回值 ?String - 获取国家描述
     */
    public func getCountryDescription(): ?String

    /**
     * 获取状态描述
     * 返回值 ?String - 获取状态描述
     */
    public func getStateDescription(): ?String

    /**
     * 获取城市描述
     * 返回值 ?String - 获取城市描述
     */
    public func getCityDescription(): ?String

    /**
     * 获取地标描述
     * 返回值 ?String - 获取地标描述
     */
    public func getLandmarkDescription(): ?String

    /**
     * 获取智能分辨率描述
     * 返回值 ?String - 获取智能分辨率描述
     */
    public func getIntelligentResolutionDescription(): ?String

    /**
     * 获取识别面孔描述
     * 返回值 ?String - 获取识别面孔描述
     */
    public func getRecognizedFacesDescription(): ?String

    /**
     * 获取场景模式描述
     * 返回值 ?String - 获取场景模式描述
     */
    public func getSceneModeDescription(): ?String

    /**
     * 获取Flash触发描述
     * 返回值 ?String - 获取Flash触发描述
     */
    public func getFlashFiredDescription(): ?String

    /**
     * 获取文本戳记描述
     * 返回值 ?String - 获取文本戳记描述
     */
    public func getTextStampDescription(): ?String

    /**
     * 获取文本戳记1描述
     * 返回值 ?String - 获取文本戳记1描述
     */
    public func getTextStamp1Description(): ?String

    /**
     * 获取文本戳记2描述
     * 返回值 ?String - 获取文本戳记2描述
     */
    public func getTextStamp2Description(): ?String

    /**
     * 获取文本戳记3描述
     * 返回值 ?String - 获取文本戳记3描述
     */
    public func getTextStamp3Description(): ?String

    /**
     * 获取MakerNote版本描述
     * 返回值 ?String - 获取MakerNote版本描述
     */
    public func getMakernoteVersionDescription(): ?String

    /**
     * 获取Exif版本描述
     * 返回值 ?String - 获取Exif版本描述
     */
    public func getExifVersionDescription(): ?String

    /**
     * 获取内部序列号描述
     * 返回值 ?String - 获取内部序列号描述
     */
    public func getInternalSerialNumberDescription(): ?String

    /**
     * 获取标题描述
     * 返回值 ?String - 获取标题描述
     */
    public func getTitleDescription(): ?String

    /**
     * 获取支架设置描述
     * 返回值 ?String - 获取支架设置描述
     */
    public func getBracketSettingsDescription(): ?String

    /**
     * 获取闪光幕描述
     * 返回值 ?String - 获取闪光幕描述
     */
    public func getFlashCurtainDescription(): ?String

    /**
     * 获取长时间曝光降噪描述
     * 返回值 ?String - 获取长时间曝光降噪描述
     */
    public func getLongExposureNoiseReductionDescription(): ?String

    /**
     * 获取Baby姓名描述
     * 返回值 ?String - 获取Baby姓名描述
     */
    public func getBabyNameDescription(): ?String

    /**
     * 获取位置描述
     * 返回值 ?String - 获取位置描述
     */
    public func getLocationDescription(): ?String

    /**
     * 获取镜头固件版本描述
     * 返回值 ?String - 获取镜头固件版本描述
     */
    public func getLensFirmwareVersionDescription(): ?String

    /**
     * 获取智能D范围描述
     * 返回值 ?String - 获取智能D范围描述
     */
    public func getIntelligentDRangeDescription(): ?String

    /**
     * 获取清晰的润色描述
     * 返回值 ?String - 获取清晰的润色描述
     */
    public func getClearRetouchDescription(): ?String

    /**
     * 获取照片样式描述
     * 返回值 ?String - 获取照片样式描述
     */
    public func getPhotoStyleDescription(): ?String

    /**
     * 获取阴影补偿描述
     * 返回值 ?String - 获取阴影补偿描述
     */
    public func getShadingCompensationDescription(): ?String

    /**
     * 获取加速度计Z描述
     * 返回值 ?String - 获取加速度计Z描述
     */
    public func getAccelerometerZDescription(): ?String

    /**
     * 获取加速度计X描述
     * 返回值 ?String - 获取加速度计X描述
     */
    public func getAccelerometerXDescription(): ?String

    /**
     * 获取加速度计Y描述
     * 返回值 ?String - 获取加速度计Y描述
     */
    public func getAccelerometerYDescription(): ?String

    /**
     * 获取相机方向描述
     * 返回值 ?String - 获取相机方向描述
     */
    public func getCameraOrientationDescription(): ?String

    /**
     * 获取滚转角描述
     * 返回值 ?String - 获取滚转角描述
     */
    public func getRollAngleDescription(): ?String

    /**
     * 获取俯仰角描述
     * 返回值 ?String - 获取俯仰角描述
     */
    public func getPitchAngleDescription(): ?String

    /**
     * 获取扫掠全景方向描述
     * 返回值 ?String - 获取扫掠全景方向描述
     */
    public func getSweepPanoramaDirectionDescription(): ?String

    /**
     * 获取计时器录制描述
     * 返回值 ?String - 获取计时器录制描述
     */
    public func getTimerRecordingDescription(): ?String

    /**
     * 获取HDR描述
     * 返回值 ?String - 获取HDR描述
     */
    public func getHDRDescription(): ?String

    /**
     * 获取快门类型描述
     * 返回值 ?String - 获取快门类型描述
     */
    public func getShutterTypeDescription(): ?String

    /**
     * 获取Touch Ae描述
     * 返回值 ?String - 获取Touch Ae描述
     */
    public func getTouchAeDescription(): ?String

    /**
     * 获取Baby年龄描述
     * 返回值 ?String - 获取Baby年龄描述
     */
    public func getBabyAgeDescription(): ?String

    /**
     * 获取Baby年龄1描述
     * 返回值 ?String - 获取Baby年龄1描述
     */
    public func getBabyAge1Description(): ?String
}
/*
 * 类名 - PanasonicMakernoteDirectory
 * 功能 - PanasonicMakernote格式目录
 */
public class PanasonicMakernoteDirectory <: Directory {
    
    /**
     * PanasonicMakernoteDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - PanasonicMakernoteDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String

    /**
     * 获取检测到的人脸数据
     * 返回值 ?Array<Face> - 获取检测到的人脸数据
     */
    public func getDetectedFaces(): ?Array<Face>

    /**
     * 获取可识别的面孔数据
     * 返回值 ?Array<Face> - 获取可识别的面孔数据
     */
    public func getRecognizedFaces(): ?Array<Face>

    /**
     * 获取年龄
     * 参数 tag - Int32类型
     * 返回值 ?Array<Face> - 获取年龄
     */
    public func getAge(tag: Int32): ?Age 
}
/*
 * 类名 - PanasonicRawDistortionDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class PanasonicRawDistortionDescriptor <: TagDescriptor<PanasonicRawDistortionDirectory> {
    
    /**
     * PanasonicRawDistortionDescriptor 构造器
     * 参数 directory - PanasonicRawDistortionDirectory 对象
     */
    public init(directory: PanasonicRawDistortionDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取失真参数02描述
     * 返回值 ?String - 获取失真参数02描述
     */
    public func getDistortionParam02Description(): ?String

    /**
     * 获取失真参数04描述
     * 返回值 ?String - 获取失真参数04描述
     */
    public func getDistortionParam04Description(): ?String

    /**
     * 获取专有缩略图数据描述
     * 返回值 ?String - 获取专有缩略图数据描述
     */
    public func getDistortionScaleDescription(): ?String

    /**
     * 获取失真校正描述
     * 返回值 ?String - 获取失真校正描述
     */
    public func getDistortionCorrectionDescription(): ?String

    /**
     * 获取失真参数08描述
     * 返回值 ?String - 获取失真参数08描述
     */
    public func getDistortionParam08Description(): ?String

    /**
     * 获取失真参数09描述
     * 返回值 ?String - 获取失真参数09描述
     */
    public func getDistortionParam09Description(): ?String
    
    /**
     * 获取失真参数11描述
     * 返回值 ?String - 获取失真参数11描述
     */
    public func getDistortionParam11Description(): ?String

}
/*
 * 类名 - PanasonicRawDistortionDirectory
 * 功能 - PanasonicRawDistortion格式目录
 */
public class PanasonicRawDistortionDirectory <: Directory {
    
    /**
     * PanasonicRawDistortionDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - PanasonicRawDistortionDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - PanasonicRawIFD0Descriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class PanasonicRawIFD0Descriptor <: TagDescriptor<PanasonicRawIFD0Directory> {
    
    /**
     * PanasonicRawIFD0Descriptor 构造器
     * 参数 directory - PanasonicRawIFD0Directory 对象
     */
    public init(directory: PanasonicRawIFD0Directory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

}
/*
 * 类名 - PanasonicRawIFD0Directory
 * 功能 - PanasonicRawIFD0格式目录
 */
public class PanasonicRawIFD0Directory <: Directory {
    
    /**
     * PanasonicRawIFD0Directory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - PanasonicRawIFD0Directory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - PanasonicRawWbInfoDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class PanasonicRawWbInfoDescriptor <: TagDescriptor<PanasonicRawWbInfoDirectory> {
    
    /**
     * PanasonicRawWbInfoDescriptor 构造器
     * 参数 directory - PanasonicRawWbInfoDirectory 对象
     */
    public init(directory: PanasonicRawWbInfoDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取Wb类型描述
     * 返回值 ?String - 获取Wb类型描述
     */
    public func getWbTypeDescription(): ?String

}
/*
 * 类名 - PanasonicRawWbInfoDirectory
 * 功能 - PanasonicRawWbInfo格式目录
 */
public class PanasonicRawWbInfoDirectory <: Directory {
    
    /**
     * PanasonicRawWbInfoDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - PanasonicRawWbInfoDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - PanasonicRawWbInfo2Descriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class PanasonicRawWbInfo2Descriptor <: TagDescriptor<PanasonicRawWbInfo2Directory> {
    
    /**
     * PanasonicRawWbInfo2Descriptor 构造器
     * 参数 directory - PanasonicRawWbInfo2Directory 对象
     */
    public init(directory: PanasonicRawWbInfo2Directory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取Wb类型描述
     * 返回值 ?String - 获取Wb类型描述
     */
    public func getWbTypeDescription(): ?String

}
/*
 * 类名 - PanasonicRawWbInfo2Directory
 * 功能 - PanasonicRawWbInfo2格式目录
 */
public class PanasonicRawWbInfo2Directory <: Directory {
    
    /**
     * PanasonicRawWbInfo2Directory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - PanasonicRawWbInfo2Directory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - GpsDescriptor
 * 功能 - jpeg中的exif的文件格式‌的元数据
 */
public class GpsDescriptor <: TagDescriptor<GpsDirectory> {
    
    /**
     * GpsDescriptor 构造器
     * 参数 directory - GpsDirectory 对象
     */
    public init(directory: GpsDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取Gps版本ID描述
     * 返回值 ?String - 获取Gps版本ID描述
     */
    public func getGpsVersionIdDescription(): ?String

    /**
     * 获取Gps高度描述
     * 返回值 ?String - 获取Gps高度描述
     */
    public func getGpsAltitudeDescription(): ?String

    /**
     * 获取Gps高度参考描述
     * 返回值 ?String - 获取Gps高度参考描述
     */
    public func getGpsAltitudeRefDescription(): ?String

    /**
     * 获取Gps状态描述
     * 返回值 ?String - 获取Gps状态描述
     */
    public func getGpsStatusDescription(): ?String

    /**
     * 获取Gps测量模式描述
     * 返回值 ?String - 获取Gps测量模式描述
     */
    public func getGpsMeasureModeDescription(): ?String

    /**
     * 获取Gps摄影描述
     * 返回值 ?String - 获取Gps摄影描述
     */
    public func getGpsDopDescription(): ?String

    /**
     * 获取Gps速度参考描述
     * 返回值 ?String - 获取Gps速度参考描述
     */
    public func getGpsSpeedRefDescription(): ?String

    /**
     * 获取Gps速度描述
     * 返回值 ?String - 获取Gps速度描述
     */
    public func getGpsSpeedDescription(): ?String

    /**
     * 获取Gps方向参考描述
     * 返回值 ?String - 获取Gps方向参考描述
     */
    public func getGpsDirectionReferenceDescription(): ?String

    /**
     * 获取Gps方向描述
     * 返回值 ?String - 获取Gps方向描述
     */
    public func getGpsDirectionDescription(): ?String

    /**
     * 获取Gps目标纬度描述
     * 返回值 ?String - 获取Gps目标纬度描述
     */
    public func getGpsDestLatitudeDescription(): ?String

    /**
     * 获取Gps目标经度描述
     * 返回值 ?String - 获取Gps目标经度描述
     */
    public func getGpsDestLongitudeDescription(): ?String

    /**
     * 获取Gps目的地参考描述
     * 返回值 ?String - 获取Gps目的地参考描述
     */
    public func getGpsDestinationReferenceDescription(): ?String

    /**
     * 获取Gps目标距离描述
     * 返回值 ?String - 获取Gps目标距离描述
     */
    public func getGpsDestDistanceDescription(): ?String

    /**
     * 获取Gps时间戳描述
     * 返回值 ?String - 获取Gps时间戳描述
     */
    public func getGpsTimeStampDescription(): ?String

    /**
     * 获取Gps经度描述
     * 返回值 ?String - 获取Gps经度描述
     */
    public func getGpsLongitudeDescription(): ?String

    /**
     * 获取Gps纬度描述
     * 返回值 ?String - 获取Gps纬度描述
     */
    public func getGpsLatitudeDescription(): ?String

    /**
     * 获取Gps处理方法描述
     * 返回值 ?String - 获取Gps处理方法描述
     */
    public func getGpsProcessingMethodDescription(): ?String

    /**
     * 获取Gps区域信息描述
     * 返回值 ?String - 获取Gps区域信息描述
     */
    public func getGpsAreaInformationDescription(): ?String

    /**
     * 获取Gps差异描述
     * 返回值 ?String - 获取Gps差异描述
     */
    public func getGpsDifferentialDescription(): ?String

    /**
     * 获取Gps定位错误描述
     * 返回值 ?String - 获取Gps定位错误描述
     */
    public func getGpsHPositioningErrorDescription(): ?String

}
/*
 * 类名 - GpsDirectory
 * 功能 - Gps格式目录
 */
public class GpsDirectory <: Directory {
    
    /**
     * GpsDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取当前对象名称
     * 
     * 返回值 String - GpsDirectory 名称
     */
    public override func getName(): String 

    /**
     * 获得类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String

    /**
     * 获取地理位置
     * 返回值 ?GeoLocation - 获取地理位置
     */
    public func getGeoLocation(): ?GeoLocation

    /**
     * 获取Gps日期
     * 返回值 ?String - 获取Gps日期
     */
    public func getGpsDate(): ?DateTime
}
/*
 * 类名 - OlympusMakernoteDirectory 
 * 功能 - OlympusMakernoteDirectory基类
 */
 public class OlympusMakernoteDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取类型
     * 返回值：类名
     */
    public func getClassName():String
    /**
     * 功能：获取Tag名称
     * 返回值：Tag名称
     */
    public override func getName(): String
    /**
     * 功能：设置相机设置
     * 参数：tagType: tag类型, bytes: 输入数组
     * 返回值：Unit
     */
    public override func setByteArray(tagType: Int32, bytes: Array<UInt8>): Unit
    /**
     * 功能：获取是否使用拍摄模式
     * 返回值：Bool
     */
    public func isIntervalMode(): Bool
 }
/*
 * 类名 - OlympusEquipmentMakernoteDirectory 
 * 功能 - OlympusEquipmentMakernoteDirectory
 */
public class OlympusEquipmentMakernoteDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取类型
     * 返回值：类名
     */
    public func getClassName():String
    /**
     * 功能：获取Tag名称
     * 返回值：Tag名称
     */
    public override func getName(): String
}
/*
 * 类名 - OlympusFocusInfoMakernoteDirectory 
 * 功能 - OlympusFocusInfoMakernoteDirectory
 */
public class OlympusFocusInfoMakernoteDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取类型
     * 返回值：类名
     */
    public func getClassName():String
    /**
     * 功能：获取Tag名称
     * 返回值：Tag名称
     */
    public override func getName(): String
}
/*
 * 类名 - OlympusImageProcessingMakernoteDirectory 
 * 功能 - OlympusImageProcessingMakernoteDirectory
 */
public class OlympusImageProcessingMakernoteDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取类型
     * 返回值：类名
     */
    public func getClassName():String
    /**
     * 功能：获取Tag名称
     * 返回值：Tag名称
     */
    public override func getName(): String
}
/*
 * 类名 - OlympusRawDevelopmentMakernoteDirectory 
 * 功能 - OlympusRawDevelopmentMakernoteDirectory
 */
public class OlympusRawDevelopmentMakernoteDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取类型
     * 返回值：类名
     */
    public func getClassName():String
    /**
     * 功能：获取Tag名称
     * 返回值：Tag名称
     */
    public override func getName(): String
}
/*
 * 类名 - OlympusRawDevelopment2MakernoteDirectory 
 * 功能 - OlympusRawDevelopment2MakernoteDirectory
 */
public class OlympusRawDevelopment2MakernoteDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取类型
     * 返回值：类名
     */
    public func getClassName():String
    /**
     * 功能：获取Tag名称
     * 返回值：Tag名称
     */
    public override func getName(): String
}
/*
 * 类名 - OlympusRawInfoMakernoteDirectory 
 * 功能 - OlympusRawInfoMakernoteDirectory
 */
public class OlympusRawInfoMakernoteDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取类型
     * 返回值：类名
     */
    public func getClassName():String
    /**
     * 功能：获取Tag名称
     * 返回值：Tag名称
     */
    public override func getName(): String
}


/*
 * 类名 - OlympusMakernoteDescriptor 
 * 功能 - OlympusMakernoteDescriptor
 */
public class OlympusMakernoteDescriptor <: TagDescriptor<OlympusMakernoteDirectory>{
    /**
     * 功能：获取classnamestring的Descriptor描述
     * 返回值 ?String
     */
    public func getClassName():String
    /**
     * 功能：获取的Descriptor描述
     * 返回值 ?String
     */
    public init(directory: OlympusMakernoteDirectory)
    /**
     * 功能：获取(tagtype:的Descriptor描述
     * 返回值 ?String
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取exposuremode的Descriptor描述
     * 返回值 ?String
     */
    public func getExposureModeDescription(): ?String
    /**
     * 功能：获取flashmodecamerasetting的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashModeCameraSettingDescription(): ?String
    /**
     * 功能：获取whitebalance的Descriptor描述
     * 返回值 ?String
     */
    public func getWhiteBalanceDescription(): ?String
    /**
     * 功能：获取imagesize的Descriptor描述
     * 返回值 ?String
     */
    public func getImageSizeDescription(): ?String
    /**
     * 功能：获取imagequality的Descriptor描述
     * 返回值 ?String
     */
    public func getImageQualityDescription(): ?String
    /**
     * 功能：获取shootingmode的Descriptor描述
     * 返回值 ?String
     */
    public func getShootingModeDescription(): ?String
    /**
     * 功能：获取meteringmode的Descriptor描述
     * 返回值 ?String
     */
    public func getMeteringModeDescription(): ?String
    /**
     * 功能：获取apexfilmspeed的Descriptor描述
     * 返回值 ?String
     */
    public func getApexFilmSpeedDescription(): ?String
    /**
     * 功能：获取apexshutterspeedtime的Descriptor描述
     * 返回值 ?String
     */
    public func getApexShutterSpeedTimeDescription(): ?String
    /**
     * 功能：获取apexaperture的Descriptor描述
     * 返回值 ?String
     */
    public func getApexApertureDescription(): ?String
    /**
     * 功能：获取macromodecamerasetting的Descriptor描述
     * 返回值 ?String
     */
    public func getMacroModeCameraSettingDescription(): ?String
    /**
     * 功能：获取digitalzoomcamerasetting的Descriptor描述
     * 返回值 ?String
     */
    public func getDigitalZoomCameraSettingDescription(): ?String
    /**
     * 功能：获取exposurecompensation的Descriptor描述
     * 返回值 ?String
     */
    public func getExposureCompensationDescription(): ?String
    /**
     * 功能：获取bracketstep的Descriptor描述
     * 返回值 ?String
     */
    public func getBracketStepDescription(): ?String
    /**
     * 功能：获取intervallength的Descriptor描述
     * 返回值 ?String
     */
    public func getIntervalLengthDescription(): ?String
    /**
     * 功能：获取intervalnumber的Descriptor描述
     * 返回值 ?String
     */
    public func getIntervalNumberDescription(): ?String
    /**
     * 功能：获取focallengthin的Descriptor描述
     * 返回值 ?String
     */
    public func getFocalLengthDescriptionIn(): ?String
    /**
     * 功能：获取focusdistance的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusDistanceDescription(): ?String
    /**
     * 功能：获取flashfired的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashFiredDescription(): ?String
    /**
     * 功能：获取date的Descriptor描述
     * 返回值 ?String
     */
    public func getDateDescription(): ?String
    /**
     * 功能：获取time的Descriptor描述
     * 返回值 ?String
     */
    public func getTimeDescription(): ?String
    /**
     * 功能：获取maxapertureatfocallength的Descriptor描述
     * 返回值 ?String
     */
    public func getMaxApertureAtFocalLengthDescription(): ?String
    /**
     * 功能：获取filenumbermemory的Descriptor描述
     * 返回值 ?String
     */
    public func getFileNumberMemoryDescription(): ?String
    /**
     * 功能：获取lastfilenumber的Descriptor描述
     * 返回值 ?String
     */
    public func getLastFileNumberDescription(): ?String
    /**
     * 功能：获取whitebalancered的Descriptor描述
     * 返回值 ?String
     */
    public func getWhiteBalanceRedDescription(): ?String
    /**
     * 功能：获取whitebalancegreen的Descriptor描述
     * 返回值 ?String
     */
    public func getWhiteBalanceGreenDescription(): ?String
    /**
     * 功能：获取whitebalanceblue的Descriptor描述
     * 返回值 ?String
     */
    public func getWhiteBalanceBlueDescription(): ?String
    /**
     * 功能：获取saturation的Descriptor描述
     * 返回值 ?String
     */
    public func getSaturationDescription(): ?String
    /**
     * 功能：获取contrastcamerasetting的Descriptor描述
     * 返回值 ?String
     */
    public func getContrastCameraSettingDescription(): ?String
    /**
     * 功能：获取sharpnesscamerasetting的Descriptor描述
     * 返回值 ?String
     */
    public func getSharpnessCameraSettingDescription(): ?String
    /**
     * 功能：获取subjectprogram的Descriptor描述
     * 返回值 ?String
     */
    public func getSubjectProgramDescription(): ?String
    /**
     * 功能：获取flashcompensation的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashCompensationDescription(): ?String
    /**
     * 功能：获取isosetting的Descriptor描述
     * 返回值 ?String
     */
    public func getIsoSettingDescription(): ?String
    /**
     * 功能：获取cameramodel的Descriptor描述
     * 返回值 ?String
     */
    public func getCameraModelDescription(): ?String
    /**
     * 功能：获取intervalmode的Descriptor描述
     * 返回值 ?String
     */
    public func getIntervalModeDescription(): ?String
    /**
     * 功能：获取foldername的Descriptor描述
     * 返回值 ?String
     */
    public func getFolderNameDescription(): ?String
    /**
     * 功能：获取colormodecamerasetting的Descriptor描述
     * 返回值 ?String
     */
    public func getColorModeCameraSettingDescription(): ?String
    /**
     * 功能：获取colorfilter的Descriptor描述
     * 返回值 ?String
     */
    public func getColorFilterDescription(): ?String
    /**
     * 功能：获取blackandwhitefilter的Descriptor描述
     * 返回值 ?String
     */
    public func getBlackAndWhiteFilterDescription(): ?String
    /**
     * 功能：获取internalflash的Descriptor描述
     * 返回值 ?String
     */
    public func getInternalFlashDescription(): ?String
    /**
     * 功能：获取apexbrightness的Descriptor描述
     * 返回值 ?String
     */
    public func getApexBrightnessDescription(): ?String
    /**
     * 功能：获取spotfocuspointxcoordinate的Descriptor描述
     * 返回值 ?String
     */
    public func getSpotFocusPointXCoordinateDescription(): ?String
    /**
     * 功能：获取spotfocuspointycoordinate的Descriptor描述
     * 返回值 ?String
     */
    public func getSpotFocusPointYCoordinateDescription(): ?String
    /**
     * 功能：获取widefocuszone的Descriptor描述
     * 返回值 ?String
     */
    public func getWideFocusZoneDescription(): ?String
    /**
     * 功能：获取focusmodecamerasetting的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusModeCameraSettingDescription(): ?String
    /**
     * 功能：获取focusarea的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusAreaDescription(): ?String
    /**
     * 功能：获取decswitchposition的Descriptor描述
     * 返回值 ?String
     */
    public func getDecSwitchPositionDescription(): ?String
    /**
     * 功能：获取makernoteversion的Descriptor描述
     * 返回值 ?String
     */
    public func getMakernoteVersionDescription(): ?String
    /**
     * 功能：获取imagequality2的Descriptor描述
     * 返回值 ?String
     */
    public func getImageQuality2Description(): ?String
    /**
     * 功能：获取imagequality1的Descriptor描述
     * 返回值 ?String
     */
    public func getImageQuality1Description(): ?String
    /**
     * 功能：获取colormode的Descriptor描述
     * 返回值 ?String
     */
    public func getColorModeDescription(): ?String
    /**
     * 功能：获取sharpness的Descriptor描述
     * 返回值 ?String
     */
    public func getSharpnessDescription(): ?String
    /**
     * 功能：获取colormatrix的Descriptor描述
     * 返回值 ?String
     */
    public func getColorMatrixDescription(): ?String
    /**
     * 功能：获取wbmode的Descriptor描述
     * 返回值 ?String
     */
    public func getWbModeDescription(): ?String
    /**
     * 功能：获取redbalance的Descriptor描述
     * 返回值 ?String
     */
    public func getRedBalanceDescription(): ?String
    /**
     * 功能：获取bluebalance的Descriptor描述
     * 返回值 ?String
     */
    public func getBlueBalanceDescription(): ?String
    /**
     * 功能：获取contrast的Descriptor描述
     * 返回值 ?String
     */
    public func getContrastDescription(): ?String
    /**
     * 功能：获取previewimagevalid的Descriptor描述
     * 返回值 ?String
     */
    public func getPreviewImageValidDescription(): ?String
    /**
     * 功能：获取focusmode的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusModeDescription(): ?String
    /**
     * 功能：获取focusrange的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusRangeDescription(): ?String
    /**
     * 功能：获取flashmode的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashModeDescription(): ?String
    /**
     * 功能：获取digitalzoom的Descriptor描述
     * 返回值 ?String
     */
    public func getDigitalZoomDescription(): ?String
    /**
     * 功能：获取focalplanediagonal的Descriptor描述
     * 返回值 ?String
     */
    public func getFocalPlaneDiagonalDescription(): ?String
    /**
     * 功能：获取cameratype的Descriptor描述
     * 返回值 ?String
     */
    public func getCameraTypeDescription(): ?String
    /**
     * 功能：获取cameraid的Descriptor描述
     * 返回值 ?String
     */
    public func getCameraIdDescription(): ?String
    /**
     * 功能：获取onetouchwb的Descriptor描述
     * 返回值 ?String
     */
    public func getOneTouchWbDescription(): ?String
    /**
     * 功能：获取shutterspeed的Descriptor描述
     * 返回值 ?String
     */
    public func getShutterSpeedDescription(): ?String
    /**
     * 功能：获取isovalue的Descriptor描述
     * 返回值 ?String
     */
    public func getIsoValueDescription(): ?String
    /**
     * 功能：获取aperturevalue的Descriptor描述
     * 返回值 ?String
     */
    public func getApertureValueDescription(): ?String
    /**
     * 功能：获取macromode的Descriptor描述
     * 返回值 ?String
     */
    public func getMacroModeDescription(): ?String
    /**
     * 功能：获取bwmode的Descriptor描述
     * 返回值 ?String
     */
    public func getBWModeDescription(): ?String
    /**
     * 功能：获取jpegquality的Descriptor描述
     * 返回值 ?String
     */
    public func getJpegQualityDescription(): ?String
    /**
     * 功能：获取specialmode的Descriptor描述
     * 返回值 ?String
     */
    public func getSpecialModeDescription(): ?String
}
/*
 * 类名 - OlympusCameraSettingsMakernoteDescriptor 
 * 功能 - OlympusCameraSettingsMakernoteDescriptor
 */
public class OlympusCameraSettingsMakernoteDescriptor <: TagDescriptor<OlympusCameraSettingsMakernoteDirectory>{
    /**
     * 功能：获取classnamestring
     * 返回值 String
     */
    public func getClassName():String
    /**
     * 功能：构造方法
     */
    public init(directory: OlympusCameraSettingsMakernoteDirectory)
    /**
     * 功能：获取的Descriptor的入口
     * 返回值 ?String
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取camerasettingsversion的Descriptor描述
     * 返回值 ?String
     */
    public func getCameraSettingsVersionDescription(): ?String
    /**
     * 功能：获取previewimagevalid的Descriptor描述
     * 返回值 ?String
     */
    public func getPreviewImageValidDescription(): ?String
    /**
     * 功能：获取exposuremode的Descriptor描述
     * 返回值 ?String
     */
    public func getExposureModeDescription(): ?String
    /**
     * 功能：获取aelock的Descriptor描述
     * 返回值 ?String
     */
    public func getAeLockDescription(): ?String
    /**
     * 功能：获取meteringmode的Descriptor描述
     * 返回值 ?String
     */
    public func getMeteringModeDescription(): ?String
    /**
     * 功能：获取exposureshift的Descriptor描述
     * 返回值 ?String
     */
    public func getExposureShiftDescription(): ?String
    /**
     * 功能：获取ndfilter的Descriptor描述
     * 返回值 ?String
     */
    public func getNdFilterDescription(): ?String
    /**
     * 功能：获取macromode的Descriptor描述
     * 返回值 ?String
     */
    public func getMacroModeDescription(): ?String
    /**
     * 功能：获取focusmode的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusModeDescription(): ?String
    /**
     * 功能：获取focusprocess的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusProcessDescription(): ?String
    /**
     * 功能：获取afsearch的Descriptor描述
     * 返回值 ?String
     */
    public func getAfSearchDescription(): ?String
    /**
     * 功能：获取afareas的Descriptor描述
     * 返回值 ?String
     */
    public func getAfAreasDescription(): ?String
    /**
     * 功能：获取afpointselected的Descriptor描述
     * 返回值 ?String
     */
    public func getAfPointSelectedDescription(): ?String
    /**
     * 功能：获取affinetune的Descriptor描述
     * 返回值 ?String
     */
    public func getAfFineTuneDescription(): ?String
    /**
     * 功能：获取flashmode的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashModeDescription(): ?String
    /**
     * 功能：获取flashremotecontrol的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashRemoteControlDescription(): ?String
    /**
     * 功能：获取flashcontrolmode的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashControlModeDescription(): ?String
    /**
     * 功能：获取flashintensity的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashIntensityDescription(): ?String
    /**
     * 功能：获取manualflashstrength的Descriptor描述
     * 返回值 ?String
     */
    public func getManualFlashStrengthDescription(): ?String
    /**
     * 功能：获取whitebalance2的Descriptor描述
     * 返回值 ?String
     */
    public func getWhiteBalance2Description(): ?String
    /**
     * 功能：获取whitebalancetemperature的Descriptor描述
     * 返回值 ?String
     */
    public func getWhiteBalanceTemperatureDescription(): ?String
    /**
     * 功能：获取customsaturation的Descriptor描述
     * 返回值 ?String
     */
    public func getCustomSaturationDescription(): ?String
    /**
     * 功能：获取modifiedsaturation的Descriptor描述
     * 返回值 ?String
     */
    public func getModifiedSaturationDescription(): ?String
    /**
     * 功能：获取contrastsetting的Descriptor描述
     * 返回值 ?String
     */
    public func getContrastSettingDescription(): ?String
    /**
     * 功能：获取sharpnesssetting的Descriptor描述
     * 返回值 ?String
     */
    public func getSharpnessSettingDescription(): ?String
    /**
     * 功能：获取colorspace的Descriptor描述
     * 返回值 ?String
     */
    public func getColorSpaceDescription(): ?String
    /**
     * 功能：获取scenemode的Descriptor描述
     * 返回值 ?String
     */
    public func getSceneModeDescription(): ?String
    /**
     * 功能：获取noisereduction的Descriptor描述
     * 返回值 ?String
     */
    public func getNoiseReductionDescription(): ?String
    /**
     * 功能：获取distortioncorrection的Descriptor描述
     * 返回值 ?String
     */
    public func getDistortionCorrectionDescription(): ?String
    /**
     * 功能：获取shadingcompensation的Descriptor描述
     * 返回值 ?String
     */
    public func getShadingCompensationDescription(): ?String
    /**
     * 功能：获取gradation的Descriptor描述
     * 返回值 ?String
     */
    public func getGradationDescription(): ?String
    /**
     * 功能：获取picturemode的Descriptor描述
     * 返回值 ?String
     */
    public func getPictureModeDescription(): ?String
    /**
     * 功能：获取picturemodesaturation的Descriptor描述
     * 返回值 ?String
     */
    public func getPictureModeSaturationDescription(): ?String
    /**
     * 功能：获取picturemodecontrast的Descriptor描述
     * 返回值 ?String
     */
    public func getPictureModeContrastDescription(): ?String
    /**
     * 功能：获取picturemodesharpness的Descriptor描述
     * 返回值 ?String
     */
    public func getPictureModeSharpnessDescription(): ?String
    /**
     * 功能：获取picturemodebwfilter的Descriptor描述
     * 返回值 ?String
     */
    public func getPictureModeBWFilterDescription(): ?String
    /**
     * 功能：获取picturemodetone的Descriptor描述
     * 返回值 ?String
     */
    public func getPictureModeToneDescription(): ?String
    /**
     * 功能：获取noisefilter的Descriptor描述
     * 返回值 ?String
     */
    public func getNoiseFilterDescription(): ?String
    /**
     * 功能：获取artfilter的Descriptor描述
     * 返回值 ?String
     */
    public func getArtFilterDescription(): ?String
    /**
     * 功能：获取magicfilter的Descriptor描述
     * 返回值 ?String
     */
    public func getMagicFilterDescription(): ?String
    /**
     * 功能：获取picturemodeeffect的Descriptor描述
     * 返回值 ?String
     */
    public func getPictureModeEffectDescription(): ?String
    /**
     * 功能：获取tonelevel的Descriptor描述
     * 返回值 ?String
     */
    public func getToneLevelDescription(): ?String
    /**
     * 功能：获取artfiltereffect的Descriptor描述
     * 返回值 ?String
     */
    public func getArtFilterEffectDescription(): ?String
    /**
     * 功能：获取colorcreatoreffect的Descriptor描述
     * 返回值 ?String
     */
    public func getColorCreatorEffectDescription(): ?String
    /**
     * 功能：获取drivemode的Descriptor描述
     * 返回值 ?String
     */
    public func getDriveModeDescription(): ?String
    /**
     * 功能：获取panoramamode的Descriptor描述
     * 返回值 ?String
     */
    public func getPanoramaModeDescription(): ?String
    /**
     * 功能：获取imagequality2的Descriptor描述
     * 返回值 ?String
     */
    public func getImageQuality2Description(): ?String
    /**
     * 功能：获取imagestabilization的Descriptor描述
     * 返回值 ?String
     */
    public func getImageStabilizationDescription(): ?String
    /**
     * 功能：获取stackedimage的Descriptor描述
     * 返回值 ?String
     */
    public func getStackedImageDescription(): ?String
    /**
     * 功能：获取manometerpressure的Descriptor描述
     * 返回值 ?String
     */
    public func getManometerPressureDescription(): ?String
    /**
     * 功能：获取manometerreading的Descriptor描述
     * 返回值 ?String
     */
    public func getManometerReadingDescription(): ?String
    /**
     * 功能：获取extendedwbdetect的Descriptor描述
     * 返回值 ?String
     */
    public func getExtendedWBDetectDescription(): ?String
    /**
     * 功能：获取rollangle的Descriptor描述
     * 返回值 ?String
     */
    public func getRollAngleDescription(): ?String
    /**
     * 功能：获取pitchangle的Descriptor描述
     * 返回值 ?String
     */
    public func getPitchAngleDescription(): ?String
    /**
     * 功能：获取datetimeutc的Descriptor描述
     * 返回值 ?String
     */
    public func getDateTimeUTCDescription(): ?String
}
/*
 * 类名 - OlympusEquipmentMakernoteDescriptor 
 * 功能 - OlympusEquipmentMakernoteDescriptor
 */
public class OlympusEquipmentMakernoteDescriptor <: TagDescriptor<OlympusEquipmentMakernoteDirectory> {
    /**
     * 功能：获取classnamestring
     * 返回值 String
     */
    public func getClassName():String
    /**
     * 功能：构造方法
     */
    public init(directory: OlympusEquipmentMakernoteDirectory)
    /**
     * 功能：获取的Descriptor的入口
     * 返回值 ?String
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取equipmentversion的Descriptor描述
     * 返回值 ?String
     */
    public func getEquipmentVersionDescription(): ?String
    /**
     * 功能：获取cameratype2的Descriptor描述
     * 返回值 ?String
     */
    public func getCameraType2Description(): ?String
    /**
     * 功能：获取focalplanediagonal的Descriptor描述
     * 返回值 ?String
     */
    public func getFocalPlaneDiagonalDescription(): ?String
    /**
     * 功能：获取bodyfirmwareversion的Descriptor描述
     * 返回值 ?String
     */
    public func getBodyFirmwareVersionDescription(): ?String
    /**
     * 功能：获取lenstype的Descriptor描述
     * 返回值 ?String
     */
    public func getLensTypeDescription(): ?String
    /**
     * 功能：获取lensfirmwareversion的Descriptor描述
     * 返回值 ?String
     */
    public func getLensFirmwareVersionDescription(): ?String
    /**
     * 功能：获取maxapertureatminfocal的Descriptor描述
     * 返回值 ?String
     */
    public func getMaxApertureAtMinFocalDescription(): ?String
    /**
     * 功能：获取maxapertureatmaxfocal的Descriptor描述
     * 返回值 ?String
     */
    public func getMaxApertureAtMaxFocalDescription(): ?String
    /**
     * 功能：获取maxaperture的Descriptor描述
     * 返回值 ?String
     */
    public func getMaxApertureDescription(): ?String
    /**
     * 功能：获取lensproperties的Descriptor描述
     * 返回值 ?String
     */
    public func getLensPropertiesDescription(): ?String
    /**
     * 功能：获取extender的Descriptor描述
     * 返回值 ?String
     */
    public func getExtenderDescription(): ?String
    /**
     * 功能：获取flashtype的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashTypeDescription(): ?String
    /**
     * 功能：获取flashmodel的Descriptor描述
     * 返回值 ?String
     */
    public func getFlashModelDescription(): ?String
}
/*
 * 类名 - OlympusEquipmentMakernoteDescriptor 
 * 功能 - OlympusEquipmentMakernoteDescriptor
 */
public class OlympusFocusInfoMakernoteDescriptor <: TagDescriptor<OlympusFocusInfoMakernoteDirectory> {
    /**
     * 功能：获取classnamestring
     * 返回值 String
     */
    public func getClassName():String
    /**
     * 功能：构造方法
     */
    public init(directory: OlympusFocusInfoMakernoteDirectory)
    /**
     * 功能：获取的Descriptor的入口
     * 返回值 ?String
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取focusinfoversion的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusInfoVersionDescription(): ?String
    /**
     * 功能：获取autofocus的Descriptor描述
     * 返回值 ?String
     */
    public func getAutoFocusDescription(): ?String
    /**
     * 功能：获取focusdistance的Descriptor描述
     * 返回值 ?String
     */
    public func getFocusDistanceDescription(): ?String
    /**
     * 功能：获取afpoint的Descriptor描述
     * 返回值 ?String
     */
    public func getAfPointDescription(): ?String
    /**
     * 功能：获取externalflash的Descriptor描述
     * 返回值 ?String
     */
    public func getExternalFlashDescription(): ?String
    /**
     * 功能：获取externalflashbounce的Descriptor描述
     * 返回值 ?String
     */
    public func getExternalFlashBounceDescription(): ?String
    /**
     * 功能：获取externalflashzoom的Descriptor描述
     * 返回值 ?String
     */
    public func getExternalFlashZoomDescription(): ?String
    /**
     * 功能：获取manualflash的Descriptor描述
     * 返回值 ?String
     */
    public func getManualFlashDescription(): ?String
    /**
     * 功能：获取macroled的Descriptor描述
     * 返回值 ?String
     */
    public func getMacroLedDescription(): ?String
    /**
     * 功能：获取sensortemperature的Descriptor描述
     * 返回值 ?String
     */
    public func getSensorTemperatureDescription(): ?String
    /**
     * 功能：获取imagestabilization的Descriptor描述
     * 返回值 ?String
     */
    public func getImageStabilizationDescription(): ?String
}
/*
 * 类名 - OlympusImageProcessingMakernoteDescriptor 
 * 功能 - OlympusImageProcessingMakernoteDescriptor
 */
public class OlympusImageProcessingMakernoteDescriptor <: TagDescriptor<OlympusImageProcessingMakernoteDirectory> {
    /**
     * 功能：获取classnamestring
     * 返回值 String
     */
    public func getClassName():String
    /**
     * 功能：构造方法
     */
    public init(directory: OlympusImageProcessingMakernoteDirectory)
    /**
     * 功能：获取Descriptor的入口
     * 返回值 ?String
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取imageprocessingversion的Descriptor描述
     * 返回值 ?String
     */
    public func getImageProcessingVersionDescription(): ?String
    /**
     * 功能：获取colormatrix的Descriptor描述
     * 返回值 ?String
     */
    public func getColorMatrixDescription(): ?String
    /**
     * 功能：获取noisereduction2的Descriptor描述
     * 返回值 ?String
     */
    public func getNoiseReduction2Description(): ?String
    /**
     * 功能：获取distortioncorrection2的Descriptor描述
     * 返回值 ?String
     */
    public func getDistortionCorrection2Description(): ?String
    /**
     * 功能：获取shadingcompensation2的Descriptor描述
     * 返回值 ?String
     */
    public func getShadingCompensation2Description(): ?String
    /**
     * 功能：获取multipleexposuremode的Descriptor描述
     * 返回值 ?String
     */
    public func getMultipleExposureModeDescription(): ?String
    /**
     * 功能：获取aspectratio的Descriptor描述
     * 返回值 ?String
     */
    public func getAspectRatioDescription(): ?String
    /**
     * 功能：获取keystonecompensation的Descriptor描述
     * 返回值 ?String
     */
    public func getKeystoneCompensationDescription(): ?String
    /**
     * 功能：获取keystonedirection的Descriptor描述
     * 返回值 ?String
     */
    public func getKeystoneDirectionDescription(): ?String
}
/*
 * 类名 - OlympusRawDevelopmentMakernoteDescriptor 
 * 功能 - OlympusRawDevelopmentMakernoteDescriptor
 */
public class OlympusRawDevelopmentMakernoteDescriptor <: TagDescriptor<OlympusRawDevelopmentMakernoteDirectory> {
    /**
     * 功能：获取classnamestring的Descriptor描述
     * 返回值 ?String
     */
    public func getClassName():String
    /**
     * 功能：获取的Descriptor描述
     * 返回值 ?String
     */
    public init(directory: OlympusRawDevelopmentMakernoteDirectory)
    /**
     * 功能：获取(tagtype:的Descriptor描述
     * 返回值 ?String
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取rawdevversion的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevVersionDescription(): ?String
    /**
     * 功能：获取rawdevcolorspace的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevColorSpaceDescription(): ?String
    /**
     * 功能：获取rawdevengine的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevEngineDescription(): ?String
    /**
     * 功能：获取rawdevnoisereduction的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevNoiseReductionDescription(): ?String
    /**
     * 功能：获取rawdeveditstatus的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevEditStatusDescription(): ?String
    /**
     * 功能：获取rawdevsettings的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevSettingsDescription(): ?String
}
/*
 * 类名 - OlympusRawDevelopment2MakernoteDescriptor 
 * 功能 - OlympusRawDevelopment2MakernoteDescriptor
 */
public class OlympusRawDevelopment2MakernoteDescriptor <: TagDescriptor<OlympusRawDevelopment2MakernoteDirectory> {
    /**
     * 功能：获取classnamestring
     * 返回值 ?String
     */
    public func getClassName():String
    /**
     * 功能：构造方法
     */
    public init(directory: OlympusRawDevelopment2MakernoteDirectory)
    /**
     * 功能：获取Descriptor的入口
     * 返回值 ?String
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取rawdevversion的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevVersionDescription(): ?String
    /**
     * 功能：获取rawdevexposurebiasvalue的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevExposureBiasValueDescription(): ?String
    /**
     * 功能：获取rawdevcolorspace的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevColorSpaceDescription(): ?String
    /**
     * 功能：获取rawdevnoisereduction的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevNoiseReductionDescription(): ?String
    /**
     * 功能：获取rawdevengine的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevEngineDescription(): ?String
    /**
     * 功能：获取rawdevpicturemode的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevPictureModeDescription(): ?String
    /**
     * 功能：获取rawdevpmbwfilter的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevPmBwFilterDescription(): ?String
    /**
     * 功能：获取rawdevpmpicturetone的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevPmPictureToneDescription(): ?String
    /**
     * 功能：获取rawdevartfilter的Descriptor描述
     * 返回值 ?String
     */
    public func getRawDevArtFilterDescription(): ?String
    /**
     * 功能：获取filter(tag:的Descriptor描述
     * 返回值 ?String
     */
    public func getFilterDescription(tag: Int32): ?String
}
/*
 * 类名 - OlympusRawInfoMakernoteDescriptor 
 * 功能 - OlympusRawInfoMakernoteDescriptor
 */
public class OlympusRawInfoMakernoteDescriptor <: TagDescriptor<OlympusRawInfoMakernoteDirectory>{
    /**
     * 功能：获取classnamestring
     * 返回值 String
     */
    public func getClassName():String
    /**
     * 功能：构造方法
     */
    public init(directory: OlympusRawInfoMakernoteDirectory)
    /**
     * 功能：获取Descriptor的入口
     * 返回值 ?String
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取colormatrix2的Descriptor描述
     * 返回值 ?String
     */
    public func getColorMatrix2Description(): ?String
    /**
     * 功能：获取ycbcrcoefficients的Descriptor描述
     * 返回值 ?String
     */
    public func getYCbCrCoefficientsDescription(): ?String
    /**
     * 功能：获取olympuslightsource的Descriptor描述
     * 返回值 ?String
     */
    public func getOlympusLightSourceDescription(): ?String
}
/*
 * 类名 - ReconyxHyperFireMakernoteDescriptor 
 * 功能 - ReconyxHyperFireMakernoteDescriptor
 */
public class ReconyxHyperFireMakernoteDescriptor <: TagDescriptor<ReconyxHyperFireMakernoteDirectory> {
    /**
    * 构造方法
    * 参数 ReconyxHyperFireMakernoteDirectory
    */
    public init(directory: ReconyxHyperFireMakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public func getDescription(tagType: Int32): ?String
}
/*
* 类名 - ReconyxHyperFireMakernoteDirectory 
* 功能 - ReconyxHyperFireMakernoteDirectory
*/
public class ReconyxHyperFireMakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String
}
/*
 * 类名 - ReconyxHyperFire2MakernoteDescriptor 
 * 功能 - ReconyxHyperFire2MakernoteDescriptor
 */
public class ReconyxHyperFire2MakernoteDescriptor <: TagDescriptor<ReconyxHyperFire2MakernoteDirectory> {
    /**
    * 构造方法
    * 参数 ReconyxHyperFireMakernoteDirectory
    */
    public init(directory: ReconyxHyperFire2MakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public func getDescription(tagType: Int32): ?String
}
/*
* 类名 - ReconyxHyperFire2MakernoteDirectory 
* 功能 - ReconyxHyperFire2MakernoteDirectory
*/
public class ReconyxHyperFire2MakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String
}
/*
* 类名 - ReconyxUltraFireMakernoteDescriptor 
* 功能 - ReconyxUltraFireMakernoteDescriptor
*/
public class ReconyxUltraFireMakernoteDescriptor <: TagDescriptor<ReconyxUltraFireMakernoteDirectory> {
    /**
    * 构造方法
    * 参数 ReconyxUltraFireMakernoteDirectory
    */
    public init(directory: ReconyxUltraFireMakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public func getDescription(tagType: Int32): ?String  
}
/*
* 类名 - ReconyxUltraFireMakernoteDirectory 
* 功能 - ReconyxUltraFireMakernoteDirectory
*/
public class ReconyxUltraFireMakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String
}
/*
* 类名 - LeicaMakernoteDescriptor 
* 功能 - LeicaMakernoteDescriptor
*/
public class LeicaMakernoteDescriptor <: TagDescriptor<LeicaMakernoteDirectory> {
    /**
    * 构造方法
    * 参数 LeicaMakernoteDirectory
    */
    public init(directory: LeicaMakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
  
}
/*
* 类名 - LeicaMakernoteDirectory 
* 功能 - LeicaMakernoteDirectory
*/
public class LeicaMakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String  
}
/*
* 类名 - LeicaType5MakernoteDescriptor 
* 功能 - LeicaType5MakernoteDescriptor
*/
public class LeicaType5MakernoteDescriptor <: TagDescriptor<LeicaType5MakernoteDirectory> {
    /**
    * 构造方法
    * 参数 LeicaType5MakernoteDirectory
    */
    public init(directory: LeicaType5MakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取ExposureMode
     * 返回值：?String 
     */
    public func getExposureModeDescription(): ?String
}
/*
* 类名 - LeicaType5MakernoteDirectory 
* 功能 - LeicaType5MakernoteDirectory
*/
public class LeicaType5MakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String  
}
/*
* 类名 - PentaxMakernoteDescriptor 
* 功能 - PentaxMakernoteDescriptor
*/
public class PentaxMakernoteDescriptor <: TagDescriptor<PentaxMakernoteDirectory> {
    /**
    * 构造方法
    * 参数 PentaxMakernoteDirectory
    */
    public init(directory: PentaxMakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取Colour
     * 返回值：?String 
     */
    public func getColourDescription(): ?String
    /**
     * 功能：获取IsoSpeed
     * 返回值：?String 
     */
    public func getIsoSpeedDescription(): ?String
    /**
     * 功能：获取Saturation
     * 返回值：?String 
     */
    public func getSaturationDescription(): ?String
    /**
     * 功能：获取Contrast
     * 返回值：?String 
     */
    public func getContrastDescription(): ?String
    /**
     * 功能：获取Sharpness
     * 返回值：?String 
     */
    public func getSharpnessDescription(): ?String
    /**
     * 功能：获取DigitalZoom
     * 返回值：?String 
     */
    public func getDigitalZoomDescription(): ?String
    /**
     * 功能：获取WhiteBalance
     * 返回值：?String 
     */
    public func getWhiteBalanceDescription(): ?String
    /**
     * 功能：获取FlashMode
     * 返回值：?String 
     */
    public func getFlashModeDescription(): ?String
    /**
     * 功能：获取FocusMode
     * 返回值：?String 
     */
    public func getFocusModeDescription(): ?String
    /**
     * 功能：获取QualityLevel
     * 返回值：?String 
     */
    public func getQualityLevelDescription(): ?String
    /**
     * 功能：获取CaptureMode
     * 返回值：?String 
     */
    public func getCaptureModeDescription(): ?String
}
/*
* 类名 - PentaxMakernoteDirectory 
* 功能 - PentaxMakernoteDirectory
*/
public class PentaxMakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String  
}
/*
* 类名 - RicohMakernoteDescriptor 
* 功能 - RicohMakernoteDescriptor
*/
public class RicohMakernoteDescriptor <: TagDescriptor<RicohMakernoteDirectory>{
    /**
    * 构造方法
    * 参数 RicohMakernoteDirectory
    */
    public init(directory: RicohMakernoteDirectory) 
}
/*
* 类名 - RicohMakernoteDirectory 
* 功能 - RicohMakernoteDirectory
*/
public class RicohMakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String  
}

public class SigmaMakernoteDescriptor <: TagDescriptor<SigmaMakernoteDirectory> {
    /**
    * 构造方法
    * 参数 SigmaMakernoteDirectory
    */
    public init(directory: SigmaMakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
}
/*
* 类名 - SigmaMakernoteDirectory 
* 功能 - SigmaMakernoteDirectory
*/
public class SigmaMakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String  
}
/*
* 类名 - SamsungType2MakernoteDescriptor 
* 功能 - SamsungType2MakernoteDescriptor
*/
public class SamsungType2MakernoteDescriptor <: TagDescriptor<SamsungType2MakernoteDirectory> {
    /**
    * 构造方法
    * 参数 SamsungType2MakernoteDirectory
    */
    public init(directory: SamsungType2MakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取MakernoteVersion
     * 返回值：?String 
     */
    public func getMakernoteVersionDescription(): ?String
    /**
     * 功能：获取DeviceType
     * 返回值：?String 
     */
    public func getDeviceTypeDescription(): ?String
    /**
     * 功能：获取SamsungModelId
     * 返回值：?String 
     */
    public func getSamsungModelIdDescription(): ?String
    /**
     * 功能：获取RawDataByteOrder
     * 返回值：?String 
     */
    public func getRawDataByteOrderDescription(): ?String
    /**
     * 功能：获取WhiteBalanceSetup
     * 返回值：?String 
     */
    public func getWhiteBalanceSetupDescription(): ?String
    /**
     * 功能：获取CameraTemperature
     * 返回值：?String 
     */
    public func getCameraTemperatureDescription(): ?String
    /**
     * 功能：获取RawDataCFAPattern
     * 返回值：?String 
     */
    public func getRawDataCFAPatternDescription(): ?String
    /**
     * 功能：获取FaceDetect
     * 返回值：?String 
     */
    public func getFaceDetectDescription(): ?String
    /**
     * 功能：获取FaceRecognition
     * 返回值：?String 
     */
    public func getFaceRecognitionDescription(): ?String
    /**
     * 功能：获取LensType
     * 返回值：?String 
     */
    public func getLensTypeDescription(): ?String
    /**
     * 功能：获取ColorSpace
     * 返回值：?String 
     */
    public func getColorSpaceDescription(): ?String
    /**
     * 功能：获取SmartRange
     * 返回值：?String 
     */
    public func getSmartRangeDescription(): ?String 
}

/*
* 类名 - SamsungType2MakernoteDirectory 
* 功能 - SamsungType2MakernoteDirectory
*/
public class SamsungType2MakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String  
}
/*
* 类名 - SanyoMakernoteDescriptor 
* 功能 - SanyoMakernoteDescriptor
*/
public class SanyoMakernoteDescriptor <: TagDescriptor<SanyoMakernoteDirectory> {
    /**
    * 构造方法
    * 参数 SanyoMakernoteDirectory
    */
    public init(directory: SanyoMakernoteDirectory)
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取SanyoQuality
     * 返回值：?String 
     */
    public func getSanyoQualityDescription(): ?String
}
/*
* 类名 - SanyoMakernoteDirectory 
* 功能 - SanyoMakernoteDirectory
*/
public class SanyoMakernoteDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String  
}
/*
 * 类名 - EpsMetadataReader 
 * 功能 - EPS元数据读取入口
 */
public class EpsMetadataReader {
    /**
     * 从EPS文件获取元数据
     * 参数 EPS文件对象
     * 返回值 Metadata
     */
    public static func readMetadata(file: File): Metadata
    /**
     * 从EPS文件获取元数据
     * 参数 EPS输入流
     * 返回值 Metadata
     */
    public static func readMetadata(inputStream: InputStream): Metadata 
}
/*
 * 类名 - EpsReader 
 * 功能 - EPS元数据读取
 */
public class EpsReader {
    /**
    * 从EPS输入流元数据读取
    * 参数 inputStream:输入码流  metadata:元数据模型
    * 返回值 Unit
    */
   public func extract(inputStream: InputStream, metadata: Metadata): Unit 
}

/*
 * 类名 - EpsDescriptor 
 * 功能 - EpsDescriptor
 */
public class EpsDescriptor <: TagDescriptor<EpsDirectory> {
    /**
     * 构造方法
     * 参数 EpsDirectory
     */
    public init(directory: EpsDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
    * 功能：获取Pixel
    * 参数：tagType - Int32类型
    * 返回值：?String
    */
    public func getPixelDescription(tagType: Int32): ?String
    /**
    * 功能：获取ByteSize
    * 参数：tagType - Int32类型
    * 返回值：?String
    */
    public func getByteSizeDescription(tagType: Int32): ?String
    /**
    * 功能：获取ColorType
    * 返回值：?String
    */
    public func getColorTypeDescription(): ?String
}
/*
 * 类名 - EpsDirectory 
 * 功能 - EpsDirectory
 */
public class EpsDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取tag名称
     */
    public override func getName(): String
    /**
     * 功能：获取类名
     */
    public override func getClassName(): String
}
/*
 * 类名 - RafMetadataReader 
 * 功能 - Obtains metadata from RAF (Fujifilm camera raw) image files
 */
public class RafMetadataReader {
    /**
     * 从raf文件获取元数据
     * 参数 raf文件对象
     * 返回值 Metadata
     */
    public static func readMetadata(file: File): Metadata 
    /**
     * 从raf文件获取元数据
     * 参数 raf输入流
     * 返回值 Metadata
     */
    public static func readMetadata(inputStream: ByteBuffer): Metadata

}
/*
 * 类名 - JfifReader 
 * 功能 - 读取存储在JFIF文件格式数据中的元数据
 */
public class JfifReader <: JpegSegmentMetadataReader & MetadataReade{
    /**
     * 获取段类型
     * 参数 
     * 返回值 Iterable<JpegSegmentType>
     */
    public func getSegmentTypes(): Iterable<JpegSegmentType> 
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;metadata: 元数据模型 ;segmentType: Jpeg段类型
     * 返回值：Unit
     */
    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：reader: 输入码流;metadata: 元数据模型
     * 返回值：Unit
     */
    public func extract(reader: RandomAccessReader, metadata: Metadata): Unit
}
/*
 * 类名 - JfifDescriptor 
 * 功能 - JfifDescriptor
 */
public class JfifDescriptor <: TagDescriptor<JfifDirectory>{
    /**
    * 构造方法
    * 参数 HeifDirectory
    */
    public init(directory: HeifDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取ImageVersion
     * 返回值：?String
     */
    public func getImageVersionDescription(): ?String
    /**
     * 功能：获取ImageResY
     * 返回值：?String
     */
    public func getImageResYDescription(): ?String
    /**
     * 功能：获取ImageResX
     * 返回值：?String
     */
    public func getImageResXDescription(): ?String
    /**
     * 功能：获取ImageResUnits
     * 返回值：?String
     */
    public func getImageResUnitsDescription(): ?String
}
/*
 * 类名 - JfifDirectory 
 * 功能 - JfifDirectory
 */
public class JfifDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    * 返回值：String
    */
    public override func getClassName(): String
    /**
    * 功能：获取Version
    * 返回值：?Int32
    */
    public func getVersion(): ?Int32
    /**
    * 功能：获取ResUnits
    * 返回值：?Int32
    */
    public func getResUnits(): ?Int32
    /**
    * 功能：获取ImageWidth
    * 返回值：?Int32
    */
    public func getImageWidth(): ?Int32
    /**
    * 功能：获取ResY
    * 返回值：?Int32
    */
    public func getResY(): ?Int32
    /**
    * 功能：获取ImageHeight
    * 返回值：?Int32
    */
    public func getImageHeight(): ?Int32
    /**
    * 功能：获取ResX
    * 返回值：?Int32
    */
    public func getResX(): ?Int32
}
 * 类名 - JfxxReader 
 * 功能 - 读取存储在JFxx文件格式(JFIF扩展)数据中的元数据
 */
public class JfxxReader <: JpegSegmentMetadataReader & MetadataReader{
    /**
     * 获取段类型
     * 参数 
     * 返回值 Iterable<JpegSegmentType>
     */
    public func getSegmentTypes(): Iterable<JpegSegmentType>
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;metadata: 元数据模型 ;segmentType: Jpeg段类型
     * 返回值：Unit
     */
    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：reader: 输入码流;metadata: 元数据模型
     * 返回值：Unit
     */
    public func extract(reader: RandomAccessReader, metadata: Metadata): Unit
}
/*
 * 类名 - JfxxDescriptor 
 * 功能 - JfxxDescriptor
 */
public class JfxxDescriptor <: TagDescriptor<JfxxDirectory>{
    /**
    * 构造方法
    * 参数 JfxxDirectory
    */
    public init(directory: JfxxDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取ExtensionCode
     * 返回值：?String
     */
    public func getExtensionCodeDescription(): ?String

}
/*
 * 类名 - JfxxDirectory 
 * 功能 - JfxxDirectory
 */
public class JfxxDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String
    /**
    * 功能：获取ExtensionCode
    */
    public func getExtensionCode(): ?Int32
}
/*
 * 类名 - AdobeJpegReader 
 * 功能 - Adobe元数据读取入口
 */
public class AdobeJpegReader <: JpegSegmentMetadataReader {
    /**
     * 获取段类型
     * 参数 
     * 返回值 Iterable<JpegSegmentType>
     */
    public func getSegmentTypes(): Iterable<JpegSegmentType>
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;metadata: 元数据模型 ;segmentType: Jpeg段类型
     * 返回值：Unit
     */
    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：reader: 输入码流;metadata: 元数据模型
     * 返回值：Unit
     */
    public func extract(reader: SequentialReader, metadata: Metadata): Unit
}

/*
 * 类名 - AdobeJpegDescriptor 
 * 功能 - AdobeJpegDescriptor
 */
public class AdobeJpegDescriptor <: TagDescriptor<AdobeJpegDirectory>{
    /**
    * 构造方法
    * 参数 AdobeJpegDirectory
    */
    public init(directory: AdobeJpegDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String

}
/*
* 类名 - AdobeJpegDirectory 
* 功能 - AdobeJpegDirectory
*/
public class AdobeJpegDirectory <: Directory{
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String
}
```

#### 1.1.2 示例

```cangjie
import std.fs.*
import std.fs.Directory as stdFsDirectory
import std.io.*
import metadata_extractor4cj.imaging.*

main () {
    var dirPath:String = "./withExif.jpg"
    var f = File(dirPath,Read);
    var medatadata = ImageMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        } 
    }
}
```

执行结果如下： 
```cangjie
[JPEG] Compression Type - Baseline
[JPEG] Data Precision - 8 bits
[JPEG] Image Height - 263 pixels
[JPEG] Image Width - 350 pixels
[JPEG] Number of Components - 3
[JPEG] Component 1 - Y component: Quantization table 0, Sampling factors 2 horiz/2 vert
[JPEG] Component 2 - Cb component: Quantization table 1, Sampling factors 1 horiz/1 vert
[JPEG] Component 3 - Cr component: Quantization table 1, Sampling factors 1 horiz/1 vert
[Huffman] Number of Tables - 4 Huffman tables
[Exif IFD0] Image Description -
[Exif IFD0] Make - SONY
[Exif IFD0] Model - DIGITALMAVICA
[Exif IFD0] Orientation - Top, left side (Horizontal / normal)
[Exif IFD0] X Resolution - 72 dots per inch
[Exif IFD0] Y Resolution - 72 dots per inch
[Exif IFD0] Resolution Unit - Inch
[Exif IFD0] Date/Time - 2001:01:28 13:59:33
[Exif IFD0] YCbCr Positioning - Datum point
[Exif SubIFD] Exposure Time - 1/315 sec
[Exif SubIFD] F-Number - f/4
[Exif SubIFD] Exposure Program - Program normal
[Exif SubIFD] ISO Speed Ratings - 80
[Exif SubIFD] Exif Version - 2.10
[Exif SubIFD] Date/Time Original - 2001:01:28 13:59:33
[Exif SubIFD] Date/Time Digitized - 2001:01:28 13:59:33
[Exif SubIFD] Components Configuration - YCbCr
[Exif SubIFD] Compressed Bits Per Pixel - 2 bits/pixel
[Exif SubIFD] Exposure Bias Value - 0 EV
[Exif SubIFD] Max Aperture Value - f/2.8
[Exif SubIFD] Metering Mode - Center weighted average
[Exif SubIFD] White Balance - Unknown
[Exif SubIFD] Flash - Flash did not fire
[Exif SubIFD] Focal Length - 16.1 mm
[Exif SubIFD] FlashPix Version - 1.00
[Exif SubIFD] Color Space - sRGB
[Exif SubIFD] Exif Image Width - 1472 pixels
[Exif SubIFD] Exif Image Height - 1104 pixels
[Exif SubIFD] File Source - Digital Still Camera (DSC)
[Exif SubIFD] Scene Type - Directly photographed image
[Interoperability] Interoperability Index - Recommended Exif Interoperability Rules (ExifR98)
[Interoperability] Interoperability Version - 1.00
[Exif Thumbnail] Compression - JPEG (old-style)
[Exif Thumbnail] Make - SONY
[Exif Thumbnail] Model - DIGITALMAVICA
[Exif Thumbnail] Orientation - Top, left side (Horizontal / normal)
[Exif Thumbnail] X Resolution - 72 dots per inch
[Exif Thumbnail] Y Resolution - 72 dots per inch
[Exif Thumbnail] Resolution Unit - Inch
[Exif Thumbnail] Date/Time - 2001:01:28 13:59:33
[Exif Thumbnail] Thumbnail Offset - 803 bytes
[Exif Thumbnail] Thumbnail Length - 2685 bytes
[File Type] Detected File Type Name - JPEG
[File Type] Detected File Type Long Name - Joint Photographic Experts Group
[File Type] Detected MIME Type - image/jpeg
[File Type] Expected File Name Extension - jpg
[File] File Name - withExif.jpg
[File] File Size - 13535 bytes
[File] File Modified Date - 星期五 四月 11 09:57:57 +08:00 2025
```

### 1.2 支持PNG元数据提取功能

#### 1.2.1 主要接口

```cangjie
/*
 * 类名 - PngChromaticitiesDirectory
 * 功能 - png格式数据的颜色目录
 */
public class PngChromaticitiesDirectory {

    /**
     * PngChromaticitiesDirectory 构造器
     *
     */
    public init()

    /**
     * 获取当前对象名称。
     *
     * 返回值 String - 当前对象目录名称.
     */
    public override func getName(): String

    /**
     * 获取Tag名称集合
     *
     * 返回值 HashMap<Int32, String>  - 获取Tag名称集合. 
     */
    public override func getTagNameMap(): HashMap<Int32, String>    
}
/*
 * 类名 - PngDescriptor
 * 功能 - png描述符
 */
public class PngDescriptor<: TagDescriptor<PngDirectory> {

    /**
     * PngDescriptor 构造器
     * 参数 directory - PngDirectory对象
     */
    public init(directory: PngDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 String - 获取TagType对应的Descriptor对象 
     */
    public override func getDescription(tagType: Int32): String

    /**
     * 获取ColorType对应的Descriptor对象
     * 
     * 返回值 String - 获取ColorType对应的Descriptor对象 
     */
    public func getColorTypeDescription(): String

    /**
     * 获取CompressionType对应的Descriptor对象
     * 
     * 返回值 String - 获取CompressionType对应的Descriptor对象 
     */
    public func getCompressionTypeDescription(): String

    /**
     * 获取FilterMethod对应的Descriptor对象
     * 
     * 返回值 String - 获取FilterMethod对应的Descriptor对象 
     */
    public func getFilterMethodDescription(): String

    /**
     * 获取InterlaceMethod对应的Descriptor对象
     * 
     * 返回值 String - 获取InterlaceMethod对应的Descriptor对象 
     */
    public func getInterlaceMethodDescription(): String

    /**
     * 获取PaletteHasTransparency对应的Descriptor对象
     * 
     * 返回值 String - 获取PaletteHasTransparency对应的Descriptor对象 
     */
    public func getPaletteHasTransparencyDescription(): String

    /**
     * 获取IsSrgbColorSpace对应的Descriptor对象
     * 
     * 返回值 String - 获取IsSrgbColorSpace对应的Descriptor对象 
     */
    public func getIsSrgbColorSpaceDescription(): String

    /**
     * 获取UnitSpecifier对应的Descriptor对象
     * 
     * 返回值 String - 获取UnitSpecifier对应的Descriptor对象 
     */
    public func getUnitSpecifierDescription(): String

    /**
     * 获取TextualData对应的Descriptor对象
     * 
     * 返回值 String - 获取TextualData对应的Descriptor对象 
     */
    public func getTextualDataDescription(): String

    /**
     * 获取BackgroundColor对应的Descriptor对象
     * 
     * 返回值 String - 获取BackgroundColor对应的Descriptor对象 
     */
    public func getBackgroundColorDescription(): String
}

/*
 * 类名 - PngDirectory
 * 功能 - png格式目录
 */
public class PngDirectory <: Directory {

    /**
     * PngDirectory 构造器
     * 参数 pngChunkType - PngChunkType对象
     */
    public init(pngChunkType: PngChunkType)

    /**
     * 获取PngChunkType对象
     * 
     * 返回值 PngChunkType - PngChunkType对象 
     */
    public func getPngChunkType(): PngChunkType

    /**
     * 获取PngDirectory名称
     * 
     * 返回值 String - PngDirectory名称
     */
    public override func getName(): String
}

/*
 * 类名 - PngChunkReader
 * 功能 - PngChunk读取器
 */
public class PngChunkReader{
    
    /**
     * 获取PngChunk的数据集合
     * 参数 reader - SequentialReader对象
     * 参数 desiredChunkTypes - Set<PngChunkType>集合
     * 
     * 返回值 ArrayList<PngChunk> - PngChunk的数据集合
     */
    public func extract(reader: SequentialReader, desiredChunkTypes: Set<PngChunkType>):ArrayList<PngChunk>
}
/*
 * 类名 - PngChunkType
 * 功能 - PngChunk类型
 */
public class PngChunkType <: Hashable & Equatable<PngChunkType>{

    /**
     * PngChunkType 构造器
     * 参数 identifier - String类型
     */
    public init (identifier: String)

    /**
     * PngChunkType 构造器
     * 参数 identifier - String类型
     * 参数 multipleAllowed - Bool类型
     */
    public init (identifier: String, multipleAllowed: Bool)

    /**
     * PngChunkType 构造器
     * 参数 bytes - Array<Byte>数据
     */
    public init (bytes: Array<Byte>)

    /**
     * 判断bytes数据的首个字母是否大写
     * 
     * 返回值 Bool
     */
    public func isCritical(): Bool

    /**
     * 判断bytes数据的首个字母不是大写
     * 
     * 返回值 Bool
     */
    public func isAncillary(): Bool

    /**
     * 判断bytes数据的第二个字母是否大写
     * 
     * 返回值 Bool
     */
    public func isPrivate(): Bool 

    /**
     * 判断bytes数据的第三个字母是否小写
     * 
     * 返回值 Bool
     */
    public func isSafeToCopy(): Bool

    /**
     * 获取_multipleAllowed的值
     * 
     * 返回值 Bool
     */
    public func areMultipleAllowed(): Bool

    /**
     * 获取bytes数据，根据 UTF-8 编码的字节数组构造一个字符串
     * 
     * 返回值 String
     */
    public func getIdentifier(): String

    /**
     * 返回当前对象的字符串
     * 
     * 返回值 String
     */
    public func toString(): String 

    /**
     * 判断两个PngChunkType是否相等
     * 参数 o - PngChunkType对象
     * 
     * 返回值 Bool
     */
    public func equals(o: PngChunkType): Bool 

    /**
     * 获取哈希值
     * 
     * 返回值 Int64
     */
    public func hashCode(): Int64

    /**
     * 判断两个PngChunkType实例是否相等
     * 参数 obj - PngChunkType对象
     * 
     * 返回值 Bool
     */
    public operator func == (obj: PngChunkType): Bool 

    /**
     * 判断两个PngChunkType实例是否不相等
     * 参数 obj - PngChunkType对象
     * 
     * 返回值 Bool
     */
    public operator func != (obj: PngChunkType): Bool 
}

/*
 * 类名 - PngProcessingException
 * 功能 - Png异常类型
 */
public class PngProcessingException <: Exception {

    /**
     * PngProcessingException 构造器
     * 参数 message - 异常信息
     */
    public init(message: String)
}
/*
 * 类名 - TagDescriptor
 * 功能 - Tag的数据内容
 */
public open class TagDescriptor<T> <: ITagDescriptor {

    /**
     * TagDescriptor 构造器
     * 参数 directory - T类型
     */
    public init(directory: T)

    /**
     * 获取TagType对应的数据内容
     * 参数 tagType - Int32类型
     * 返回值 String
     */
    public open func getDescription(tagType: Int32): String
}
/*
 * 类名 - Directory
 * 功能 - Directory的基础类型
 */
public abstract class Directory{

    /**
     * Directory 构造器
     */
    public init()

    /**
     * 获取解析出来Tag类型的数据
     * 返回值 ArrayList<Tag>
     */
    public open func getTags():ArrayList<Tag>
}
```
#### 1.2.2 示例

```cangjie
import std.fs.*
import metadataExtractor4cj.imaging.*
import metadataExtractor4cj.metadata.*
import metadataExtractor4cj.lang.*
import std.process.*

main () {
    var dirPath:String = "./mspaint-8x10.png"
    var f = File(dirPath,Read);
    var medatadata = ImageMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        } 
    }
}
```

执行结果如下： 
```cangjie
[PNG-IHDR] Image Width - 8
[PNG-IHDR] Image Height - 12
[PNG-IHDR] Bits Per Sample - 8
[PNG-IHDR] Color Type - True Color
[PNG-IHDR] Compression Type - Deflate
[PNG-IHDR] Filter Method - Adaptive
[PNG-IHDR] Interlace Method - No Interlace
[PNG-sRGB] sRGB Rendering Intent - Perceptual
[PNG-gAMA] Image Gamma - 0.455
[PNG-pHYs] Pixels Per Unit X - 3779
[PNG-pHYs] Pixels Per Unit Y - 3779
[PNG-pHYs] Unit Specifier - Metres
[File Type] Detected File Type Name - PNG
[File Type] Detected File Type Long Name - Portable Network Graphics
[File Type] Detected MIME Type - image/png
[File Type] Expected File Name Extension - png
[File] File Name - mspaint-8x10.png
[File] File Size - 124 bytes
[File] File Modified Date - 星期三 三月 19 10:48:34 GMT+8 2025
```

### 1.3 支持Mp4元数据提取功能

#### 1.3.1 主要接口

```cangjie
/*
 * 类名 - Mp4MetadataReader 
 * 功能 - Mp4元数据读取入口
 */
public class Mp4MetadataReader {
    /**
     * 从Mp4文件读取元数据
     * 参数 mp4文件对象
     * 返回值 Metadata
     */
    public static func readMetadata(file: File): Metadata
    /**
     * 从Mp4输入流元数据读取
     * 参数 mp4输入流
     * 返回值 Metadata
     */
    public static func readMetadata(inputStream: InputStream): Metadata 
}
/*
 * 类名 - Mp4BoxHandler
 * 功能 - Mp4Box处理器基类
 */
public class Mp4BoxHandler{
      /**
     * 构造方法
     * 参数 Metadata
     */
    public init(metadata: Metadata) 
     /**
     * 判断类型是否在Mp4BoxTypes预置类型中（"ftyp"，"mvhd"，"hdlr"，"mdhd"，"tkhd"，"udta"，"uuid"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptBox(Type: String): Bool
     /**
     * 判断类型是否在Mp4ContainerTypes预置类型中（"trak"，"meta"，"moov"，"mdia"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptContainer(Type: String): Bool 
       /**
     * 根据box类型，处理业务逻辑，返回对应的处理器
     * 参数 Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context
     * 返回值 Mp4Box处理器
     */
   public override func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler
}
/*
 * 类名 - Mp4HintHandler
 * 功能 - Mp4Hint处理器
 */
public class Mp4HintHandler{
      /**
     * 构造方法
     * 参数 Metadata Mp4Context
     */
    public init(metadata: Metadata, context: Mp4Context)
      /**
     * 判断类型是否在Mp4BoxTypes预置类型中（"stsd"，"stts"，"hmhd"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptBox(Type: String): Bool
     /**
     * 判断类型是否在Mp4ContainerTypes预置类型中（"stbl"，"minf"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptContainer(Type: String): Bool
     /**
     * 根据box类型，处理业务逻辑，返回对应的处理器
     * 参数 Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context
     * 返回值 Mp4Box处理器
     */
   public override func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler      
}
/*
 * 类名 - Mp4SoundHandler
 * 功能 - Mp4Sound处理器
 */
public class Mp4SoundHandler{
      /**
     * 构造方法
     * 参数 Metadata Mp4Context
     */
   public init(metadata: Metadata, context: Mp4Context)
      /**
     * 判断类型是否在Mp4BoxTypes预置类型中（"stsd"，"stts"，"smhd"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptBox(Type: String): Bool
     /**
     * 判断类型是否在Mp4ContainerTypes预置类型中（"stbl"，"minf"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptContainer(Type: String): Bool
     /**
     * 根据box类型，处理业务逻辑，返回对应的处理器
     * 参数 Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context
     * 返回值 Mp4Box处理器
     */
   public override func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler     
}
/*
 * 类名 - Mp4TextHandler
 * 功能 - Mp4Text处理器
 */
public class Mp4TextHandler{
      /**
     * 构造方法
     * 参数 Metadata Mp4Context
     */
   public init(metadata: Metadata, context: Mp4Context)
      /**
     * 判断类型是否在Mp4BoxTypes预置类型中（"stsd"，"stts"，"text"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptBox(Type: String): Bool
     /**
     * 判断类型是否在Mp4ContainerTypes预置类型中（"stbl"，"minf"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptContainer(Type: String): Bool
     /**
     * 根据box类型，处理业务逻辑，返回对应的处理器
     * 参数 Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context
     * 返回值 Mp4Box处理器
     */
   public override func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler   
}
/*
 * 类名 - Mp4UuidBoxHandler
 * 功能 -Mp4UuidBox处理器
 */
public class Mp4UuidBoxHandler{
      /**
     * 构造方法
     * 参数 Metadata Mp4Context
     */
   public init(metadata: Metadata, context: Mp4Context)
      /**
     * 判断类型是否在Mp4BoxTypes预置类型中（"stsd"，"stts"，"uuid"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptBox(Type: String): Bool
     /**
     * 判断类型是否在Mp4ContainerTypes预置类型中
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptContainer(Type: String): Bool
     /**
     * 根据box类型，处理业务逻辑，返回对应的处理器
     * 参数 Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context
     * 返回值 Mp4Box处理器
     */
   public override func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler   

}
/*
 * 类名 - Mp4VideoHandler
 * 功能 - Mp4Video处理器
 */
public class Mp4VideoHandler{
      /**
     * 构造方法
     * 参数 Metadata Mp4Context
     */
   public init(metadata: Metadata, context: Mp4Context)
      /**
     * 判断类型是否在Mp4BoxTypes预置类型中（"stsd"，"stts"，"vmhd"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptBox(Type: String): Bool
     /**
     * 判断类型是否在Mp4ContainerTypes预置类型中（"stbl"，"minf"）
     * 参数 String
     * 返回值 Bool
     */
    public override func shouldAcceptContainer(Type: String): Bool
     /**
     * 根据box类型，处理业务逻辑，返回对应的处理器
     * 参数 Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context
     * 返回值 Mp4Box处理器
     */
   public override func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler   
}
/*
 * 类名 - Mp4Context 
 * 功能 - Mp4Context 默认值
 */
public class Mp4Context {
     /**
     * 创建时间
     */
    public var creationTime: ?Int64 = 0
     /**
     * 修改时间
     */
    public var modificationTime: ?Int64 = 0
     /**
     * 时刻
     */
    public var timeScale: ?Int64 = 0
     /**
     * 时长
     */
    public var duration:?Int64 = 0
     /**
     * 语言
     */
    public var language: ?String = ""
}
/*
 * 类名 - Mp4Descriptor
 * 功能 - Mp4描述基类
 */
public class Mp4Descriptor{
      /**
     * 构造方法
     * 参数 Mp4Directory
     */
    public init(directory: Mp4Directory)
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
      /**
     * 获取对应tag的元数据内容
     * 参数 tagType
     * 返回值 String
     */
    public override func getDescription(tagType: Int32): String
}
/*
 * 类名 - Mp4HintDescriptor 
 * 功能 - Mp4HintDescriptor 
 */
public class Mp4HintDescriptor <: TagDescriptor<Mp4HintDirectory> {
      /**
     * 构造方法
     * 参数 Mp4HintDirectory
     */
    public init(directory: Mp4HintDirectory)
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4MetaDescriptor
 * 功能 - Mp4MetaDescriptor
 */
public class Mp4MetaDescriptor<: TagDescriptor<Mp4MetaDirectory> {
      /**
     * 构造方法
     * 参数 Mp4MetaDirectory
     */
    public init(directory: Mp4MetaDirectory)
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4SoundDescriptor
 * 功能 - Mp4SoundDescriptor
 */
public class Mp4SoundDescriptor<: TagDescriptor<Mp4SoundDirectory> {
      /**
     * 构造方法
     * 参数 Mp4SoundDirectory
     */
    public init(directory: Mp4SoundDirectory)
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4TextDescriptor
 * 功能 - Mp4TextDescriptor
 */
public class Mp4TextDescriptor<: TagDescriptor<Mp4TextDirectory> {
    /**
     * 构造方法
     * 参数 Mp4TextDirectory
     */
    public init(directory: Mp4TextDirectory)
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4UuidBoxDescriptor
 * 功能 - Mp4UuidBoxDescriptor
 */
public class Mp4UuidBoxDescriptor<: TagDescriptor<Mp4UuidBoxDirectory> {
    /**
     * 构造方法
     * 参数 Mp4UuidBoxDirectory
     */
    public init(directory: Mp4UuidBoxDirectory)
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4VideoDescriptor
 * 功能 - Mp4VideoDescriptor
 */
public class Mp4VideoDescriptor<: TagDescriptor<Mp4VideoDirectory> {
      /**
     * 构造方法
     * 参数 Mp4VideoDirectory
     */
    public init(directory: Mp4VideoDirectory)
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4Directory
 * 功能 - Mp4目录基类
 */
public open class Mp4Directory <: Directory{
}
/*
 * 类名 - Mp4MediaDirectory
 * 功能 - Mp4Media目录基类
 */
public abstract class Mp4MediaDirectory <: Mp4Directory{
}
/*
 * 类名 - Mp4HintDirectory 
 * 功能 - Mp4HintDirectory 
 */
public class Mp4HintDirectory <: Mp4MediaDirectory{
    /**
     * 构造方法
     */
    public init()
}
/*
 * 类名 - Mp4HintDirectory 
 * 功能 - Mp4HintDirectory 
 */
public class Mp4HintDirectory <: Mp4MediaDirectory{
      /**
     * 构造方法
     */
    public init()
}
/*
 * 类名 - Mp4MetaDirectory
 * 功能 - Mp4MetaDirectory
 */
public class Mp4MetaDirectory<: Mp4MediaDirectory{
      /**
     * 构造方法
     */
    public init()
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4SoundDirectory
 * 功能 - Mp4SoundDirectory
 */
public class Mp4SoundDirectory<: Mp4MediaDirectory{
      /**
     * 构造方法
     */
    public init()
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4TextDirectory
 * 功能 - Mp4TextDirectory
 */
public class Mp4TextDirectory<: Mp4MediaDirectory{
      /**
     * 构造方法
     */
    public init()
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4UuidBoxDirectory
 * 功能 - Mp4UuidBoxDirectory
 */
public class Mp4UuidBoxDirectory<: Mp4MediaDirectory{
    /**
     * 构造方法
     */
    public init()
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp4VideoDirectory
 * 功能 - Mp4VideoDirectory
 */
public class Mp4VideoDirectory<: Mp4MediaDirectory{
    /**
     * 构造方法
     */
    public init()
    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}

```
#### 1.3.2 示例

```cangjie
import std.fs.*
import std.io.*
import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.metadata.mp4.*
import metadata_extractor4cj.lang.*
import std.collection.*

main () {
    var fpath:String = "./video_merge_test_02.mp4"
    var f = File(fpath,Read);
    var medatadata = Mp4MetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    println(f.info.path)
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        }
    }
}
```

执行结果如下： 
```cangjie
[MP4] Major Brand - MP4  Base Media v1 [IS0 14496-12:2003]
[MP4] Minor Version - 512
[MP4] Compatible Brands - [MP4  Base Media v1 [IS0 14496-12:2003], MP4  Base Media v2 [ISO 14496-12:2005], MP4 Base w/ AVC ext [ISO 14496-12:2005], MP4 v1 [ISO 14496-1:ch13]]
[MP4] Creation Time - Fri Jan 01 08:00:00 CST 1904
[MP4] Modification Time - Tue Sep 27 09:46:59 CST 2022
[MP4] Duration - 13800
[MP4] Media Time Scale - 1000
[MP4] Duration in Seconds - 00:00:14
[MP4] Transformation Matrix - 65536 0 0 0 65536 0 0 0 1073741824
[MP4] Preferred Rate - 1
[MP4] Preferred Volume - 1
[MP4] Next Track ID - 3
[MP4] Rotation - 0
[MP4 Video] Creation Time - 星期五 一月 01 08:00:00 +08:00 1904
[MP4 Video] Modification Time - 星期五 一月 01 08:00:00 +08:00 1904
[MP4 Video] ISO 639-2 Language Code - und
[MP4 Video] Opcolor - 0 0 0
[MP4 Video] Graphics Mode - Copy
[MP4 Video] Compression Type - H.264
[MP4 Video] Width - 576 pixels
[MP4 Video] Height - 1280 pixels
[MP4 Video] Depth - 24-bit color
[MP4 Video] Horizontal Resolution - 72
[MP4 Video] Vertical Resolution - 72
[MP4 Video] Frame Rate - 30.001
[MP4 Sound] Creation Time - 星期五 一月 01 08:00:00 +08:00 1904
[MP4 Sound] Modification Time - 星期五 一月 01 08:00:00 +08:00 1904
[MP4 Sound] ISO 639-2 Language Code - und
[MP4 Sound] Balance - 0
[MP4 Sound] Format - MPEG-4, Advanced Audio Coding (AAC)
[MP4 Sound] Number of Channels - 2
[MP4 Sound] Sample Size - 16
[MP4 Sound] Sample Rate - 44100
[File Type] Detected File Type Name - MP4
[File Type] Detected File Type Long Name - MPEG-4 Part 14
[File Type] Detected MIME Type - video/mp4
[File Type] Expected File Name Extension - mp4
[File] File Name - video_merge_test_02.mp4
[File] File Size - 1501496 bytes
[File] File Modified Date - 星期四 四月 17 16:46:29 +08:00 2025
```

```cangjie
import std.fs.*
import std.io.*
import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.metadata.mp4.*
import metadata_extractor4cj.lang.*
import std.collection.*

main () {
    var fpath:String = "./00.mp4"
    var f = File(fpath,Read);
    var medatadata = ImageMetadataReader.readMetadata(f);
    var mp4Directories:Collection<Mp4Directory> = medatadata.getDirectoriesOfType("Mp4Directory")
    if(let Some(v) <- (mp4Directories as ArrayList<Mp4Directory>)){
        var tag_major_brand:String = v[0].getString(1)
        println(tag_major_brand)
        var md:Mp4Descriptor = Mp4Descriptor(v[0])
        println(md.getDescription(1))
    }
}
```

执行结果如下： 
```cangjie
M4V
Apple iTunes Video (.M4V) Video
```


### 1.4 支持BMP元数据提取功能

#### 1.4.1 主要接口

```cangjie
/*
 * 类名 - BmpMetadataReader
 * 功能 - 支持Bmp的文件格式中读取元数据
 */
public class BmpMetadataReader {

    /**
     * 从File对象读取元数据。
     *
     * 参数 file - 可以从中读取图像数据的文件。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(file: File): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(in: InputStream): Metadata    
}
/*
 * 类名 - BmpHeaderDescriptor
 * 功能 - Bmp的文件格式‌的元数据
 */
public class BmpHeaderDescriptor <: TagDescriptor<BmpHeaderDirectory> {
    
    /**
     * BmpHeaderDescriptor 构造器
     * 参数 directory - BmpHeaderDirectory对象
     */
    public init(directory: BmpHeaderDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 String - 获取TagType对应的Descriptor对象 
     */
    public override func getDescription(tagType: Int32): String

    /**
     * 获取BitmapType对应的Descriptor对象
     * 
     * 返回值 String - 获取BitmapType对应的Descriptor对象 
     */
    public func getBitmapTypeDescription(): String 

    /**
     * 获取CompressionType对应的Descriptor对象
     * 
     * 返回值 String - 获取CompressionType对应的Descriptor对象 
     */
    public func getCompressionDescription(): String 

    /**
     * 获取Rendering对应的Descriptor对象
     * 
     * 返回值 String - 获取Rendering对应的Descriptor对象 
     */
    public func getRenderingDescription(): String

    /**
     * 获取ColorEncoding对应的Descriptor对象
     * 
     * 返回值 String - 获取ColorEncoding对应的Descriptor对象 
     */
    public func getColorEncodingDescription(): String

    /**
     * 获取ColorSpaceType对应的Descriptor对象
     * 
     * 返回值 String - 获取ColorSpaceType对应的Descriptor对象 
     */
    public func getColorSpaceTypeDescription(): String

    /**
     * 获取RenderingIntent对应的Descriptor对象
     * 
     * 返回值 String - 获取RenderingIntent对应的Descriptor对象 
     */
    public func getRenderingIntentDescription(): String

    /**
     * 获取数据转换成十六进制格式
     * 
     * 参数 value - Int32类型
     * 参数 digits - Int64类型，表示0x后面数据的长度
     * 返回值 String - 十六进制格式字符串
     */
    public static func formatHex(value: Int32, digits: Int64): String

    /**
     * 获取数据转换成十六进制格式
     * 
     * 参数 value - Int64类型
     * 参数 digits - Int64类型，表示0x后面数据的长度
     * 返回值 String - 十六进制格式字符串
     */
    public static func formatHex(value: Int64, digits: Int64): String

    /**
     * 获取数据运算后保留3位小数
     * 
     * 参数 value - Int32类型
     * 返回值 String - 数据运算后保留3位小数
     */
    public static func formatFixed1616(value: Int32): String 

    /**
     * 获取数据运算后保留3位小数
     * 
     * 参数 value - Int64类型
     * 返回值 String - 数据运算后保留3位小数
     */
    public static func formatFixed1616(value: Int64): String 
}
/*
 * 类名 - BmpHeaderDirectory
 * 功能 - Bmp格式目录
 */
public class BmpHeaderDirectory <: Directory {
    
    /**
     * BmpHeaderDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取BmpHeaderDirectory名称
     * 
     * 返回值 String - BmpHeaderDirectory名称
     */
    public override func getName(): String 

    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String

    /**
     * 获取BitmapType对象
     * 
     * 返回值 ?BitmapType - BitmapType对象
     */
    public func getBitmapType(): ?BitmapType

    /**
     * 获取Compression对象
     * 
     * 返回值 ?Compression - Compression对象
     */
    public func getCompression(): ?Compression

    /**
     * 获取RenderingHalftoningAlgorithm对象
     * 
     * 返回值 ?RenderingHalftoningAlgorithm - RenderingHalftoningAlgorithm对象
     */
    public func getRendering(): ?RenderingHalftoningAlgorithm

    /**
     * 获取ColorEncoding对象
     * 
     * 返回值 ?ColorEncoding - ColorEncoding对象
     */
    public func getColorEncoding(): ?ColorEncoding

    /**
     * 获取ColorSpaceType对象
     * 
     * 返回值 ?ColorSpaceType - ColorSpaceType对象
     */
    public func getColorSpaceType(): ?ColorSpaceType

    /**
     * 获取RenderingIntent对象
     * 
     * 返回值 ?RenderingIntent - RenderingIntent对象
     */
    public func getRenderingIntent(): ?RenderingIntent
    
}
public class BitmapType {

    /** "BM" - Windows or OS/2 bitmap */
    public static let BITMAP: BitmapType
    /** "BA" - OS/2 Bitmap array (multiple bitmaps) */
    public static let OS2_BITMAP_ARRAY: BitmapType
    /** "IC" - OS/2 Icon */
    public static let OS2_ICON: BitmapType
    /** "CI" - OS/2 Color icon */
    public static let OS2_COLOR_ICON: BitmapType
    /** "CP" - OS/2 Color pointer */
    public static let OS2_COLOR_POINTER: BitmapType
    /** "PT" - OS/2 Pointer */
    public static let OS2_POINTER: BitmapType

    /**
     * BitmapType类型的字符串内容
     *
     * 返回值 String - BitmapType类型的字符串内容
     */
    public func toString(): String
}
public class Compression {

    /** 0 = None */
    public static let BI_RGB: Compression
    /** 1 = RLE 8-bit/pixel */
    public static let BI_RLE8: Compression
    /** 2 = RLE 4-bit/pixel */
    public static let BI_RLE4: Compression
    /** 3 = Bit fields (not OS22XBITMAPHEADER (size 64)) */
    public static let BI_BITFIELDS: Compression
    /** 3 = Huffman 1D (if OS22XBITMAPHEADER (size 64)) */
    public static let BI_HUFFMAN_1D: Compression
    /** 4 = JPEG (not OS22XBITMAPHEADER (size 64)) */
    public static let BI_JPEG: Compression
    /** 4 = RLE 24-bit/pixel (if OS22XBITMAPHEADER (size 64)) */
    public static let BI_RLE24: Compression
    /** 5 = PNG */
    public static let BI_PNG: Compression
    /** 6 = RGBA bit fields */
    public static let BI_ALPHABITFIELDS: Compression
    /** 11 = CMYK */
    public static let BI_CMYK: Compression
    /** 12 = CMYK RLE-8 */
    public static let BI_CMYKRLE8: Compression
    /** 13 = CMYK RLE-4 */
    public static let BI_CMYKRLE4: Compression

    /**
     * Compression 类型的字符串内容
     *
     * 返回值 String - Compression 类型的字符串内容
     */
    public func toString(): String
}
public class RenderingHalftoningAlgorithm {

    /** 无半色调算法 */
    public static let NONE: RenderingHalftoningAlgorithm
    /** 误差扩散半色调 */
    public static let ERROR_DIFFUSION: RenderingHalftoningAlgorithm
    /** 非编码文档采集的处理算法 */
    public static let PANDA: RenderingHalftoningAlgorithm
    /** 超圆形半色调 */
    public static let SUPER_CIRCLE: RenderingHalftoningAlgorithm

    /**
     * RenderingHalftoningAlgorithm 类型的字符串内容
     *
     * 返回值 String - RenderingHalftoningAlgorithm 类型的字符串内容
     */
    public func toString(): String
}
public class ColorEncoding {

    /** 默认颜色黑色 */
    public static let RGB: ColorEncoding

    /**
     * ColorEncoding 类型的字符串内容
     *
     * 返回值 String - ColorEncoding 类型的字符串内容
     */
    public func toString(): String
}
public class ColorSpaceType{

    /** 0 = 校准 RGB */
    public static let LCS_CALIBRATED_RGB: ColorSpaceType
    /** "sRGB" = sRGB 颜色空间 */
    public static let LCS_sRGB: ColorSpaceType
    /** "Win " = 系统默认颜色空间 sRGB */
    public static let LCS_WINDOWS_COLOR_SPACE: ColorSpaceType
    /** "LINK" = 链接配置文件 */
    public static let PROFILE_LINKED: ColorSpaceType
    /** "MBED" = 嵌入式配置文件 */
    public static let PROFILE_EMBEDDED: ColorSpaceType

    /**
     * ColorSpaceType 类型的字符串内容
     *
     * 返回值 String - ColorSpaceType 类型的字符串内容
     */
    public func toString(): String
}
public class RenderingIntent {

    /**图形，饱和度*/
    public static let LCS_GM_BUSINESS: RenderingIntent
    /**证明，相对比色法*/
    public static let LCS_GM_GRAPHICS: RenderingIntent
    /**图片，感性*/
    public static let LCS_GM_IMAGES: RenderingIntent
    /**匹配，绝对色度*/
    public static let LCS_GM_ABS_COLORIMETRIC: RenderingIntent

    /**
     * RenderingIntent 类型的字符串内容
     *
     * 返回值 String - RenderingIntent 类型的字符串内容
     */
    public func toString(): String
}
```
#### 1.4.2 示例

```cangjie
import std.fs.*
import metadataExtractor4cj.imaging.*
import metadataExtractor4cj.metadata.*
import metadataExtractor4cj.lang.*
import std.process.*

main () {
    var dirPath:String = "./16color-10x10.bmp"
    var f = File(dirPath,Read);
    var medatadata = ImageMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println(tag.toString())
        } 
    }
}
```

执行结果如下： 
```cangjie
[BMP Header] Bitmap type - Standard
[BMP Header] Header Size - 40
[BMP Header] Image Width - 10
[BMP Header] Image Height - 10
[BMP Header] Planes - 1
[BMP Header] Bits Per Pixel - 4
[BMP Header] Compression - None
[BMP Header] X Pixels per Meter - 0
[BMP Header] Y Pixels per Meter - 0
[BMP Header] Palette Colour Count - 0
[BMP Header] Important Colour Count - 0
[File Type] Detected File Type Name - BMP
[File Type] Detected File Type Long Name - Device Independent Bitmap
[File Type] Detected MIME Type - image/bmp
[File Type] Expected File Name Extension - bmp
[File] File Name - 16color-10x10.bmp
[File] File Size - 198 bytes
[File] File Modified Date - 星期一 四月 21 10:47:32 +08:00 2025
```

### 1.5 支持AVI元数据提取功能

#### 1.5.1 主要接口

```cangjie
/*
 * 类名 - AviMetadataReader
 * 功能 - 支持Avi的文件格式中读取元数据
 */
public class AviMetadataReader {

    /**
     * 从File对象读取元数据。
     *
     * 参数 file - 可以从中读取图像数据的文件。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(file: File): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(in: InputStream): Metadata    
}
/*
 * 类名 - AviDirectory
 * 功能 - Avi格式目录
 */
public class AviDirectory <: Directory {
    
    /**
     * AviDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取AviDirectory名称
     * 
     * 返回值 String - AviDirectory名称
     */
    public override func getName(): String 

    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - AviDescriptor
 * 功能 - Avi的文件格式‌的元数据
 */
public class AviDescriptor <: TagDescriptor<AviDirectory> {

    /**
     * AviDescriptor 构造器
     * 参数 directory - AviDirectory对象
     */
    public init(directory: AviDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 String - 获取TagType对应的Descriptor对象 
     */
    public override func getDescription(tagType: Int32): String

    /**
     * 获取TagType对应的数据大小字符串
     * 参数 tagType - Int32类型
     * 返回值 String - 获取TagType对应的数据大小字符串
     */
    public func getSizeDescription(tagType: Int32): String
}
```
#### 1.5.2 示例

```cangjie
import std.fs.*
import metadataExtractor4cj.imaging.*
import metadataExtractor4cj.metadata.*
import metadataExtractor4cj.lang.*
import std.process.*

main () {
    var dirPath:String = "./熊出没avi.avi"
    var f = File(dirPath,Read);
    var medatadata = ImageMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        } 
    }
}
```

执行结果如下： 
```cangjie
[AVI] Width - 1280 pixels
[AVI] Height - 720 pixels
[AVI] Stream Count - 2
[AVI] Frames Per Second - 30
[AVI] Duration - 00:00:43
[AVI] Video Codec - FMP4
[AVI] Samples Per Second - 38.281
[File Type] Detected File Type Name - AVI
[File Type] Detected File Type Long Name - Audio Video Interleaved
[File Type] Detected MIME Type - video/vnd.avi
[File Type] Expected File Name Extension - avi
[File] File Name - 熊出没avi.avi
[File] File Size - 5069338 bytes
[File] File Modified Date - 星期一 四月 21 10:49:28 +08:00 2025
```

### 1.6 支持MP3元数据提取功能

#### 1.6.1 主要接口

```cangjie
/*
 * 类名 - Mp3MetadataReader
 * 功能 - 支持MP3的文件格式中读取元数据
 */
public class Mp3MetadataReader {

    /**
     * 从File对象读取元数据。
     *
     * 参数 file - 可以从中读取图像数据的文件。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(file: File): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(in: InputStream): Metadata    
}
/*
 * 类名 - Mp3Directory
 * 功能 - Mp3格式目录
 */
public class Mp3Directory <: Directory {
    
    /**
     * Mp3Directory 构造器
     * 
     */
    public init()

    /**
     * 获取Mp3Directory名称
     * 
     * 返回值 String - Mp3Directory名称
     */
    public override func getName(): String 

    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - Mp3Descriptor
 * 功能 - Mp3的文件格式‌的元数据
 */
public class Mp3Descriptor <: TagDescriptor<Mp3Directory> {

    /**
     * Mp3Descriptor 构造器
     * 参数 directory - Mp3Directory对象
     */
    public init(directory: Mp3Directory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 String - 获取TagType对应的Descriptor对象 
     */
    public override func getDescription(tagType: Int32): String
}
```
#### 1.6.2 示例

```cangjie
import std.fs.*
import metadataExtractor4cj.imaging.*
import metadataExtractor4cj.metadata.*
import metadataExtractor4cj.lang.*
import std.process.*

main () {
    var dirPath:String = "./he_32khz.mp3"
    var f = File(dirPath,Read);
    var medatadata = ImageMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        } 
    }
}
```

执行结果如下： 
```cangjie
[MP3] ID - MPEG-1INFO -
[MP3] Layer - Layer III
[MP3] Bitrate - 32
[MP3] Frequency - 32000
[MP3] Mode - Mono
[MP3] Copyright - False
[MP3] Emphasis Method - none
[MP3] Frame Size - 144 bytes
[File Type] Detected File Type Name - MP3
[File Type] Detected File Type Long Name - MPEG Audio Layer III
[File Type] Detected MIME Type - audio/mpeg
[File Type] Expected File Name Extension - mp3
[File] File Name - he_32khz.mp3
[File] File Size - 95760 bytes
[File] File Modified Date - 星期一 四月 21 10:50:59 +08:00 2025
```

### 1.7 支持GIF元数据提取功能

#### 1.7.1 主要接口

```cangjie
/*
 * 类名 - GifMetadataReader
 * 功能 - 支持Gif的文件格式中读取元数据
 */
public class GifMetadataReader {

    /**
     * 从File对象读取元数据。
     *
     * 参数 file - 可以从中读取图像数据的文件。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(file: File): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(in: InputStream): Metadata    
}
/*
 * 类名 - GifAnimationDirectory
 * 功能 - Gif格式目录
 */
public class GifAnimationDirectory <: Directory {
    
    /**
     * GifAnimationDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取GifAnimationDirectory名称
     * 
     * 返回值 String - GifAnimationDirectory名称
     */
    public override func getName(): String 

    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - GifAnimationDescriptor
 * 功能 - Gif的文件格式‌的元数据
 */
public class GifAnimationDescriptor <: TagDescriptor<GifAnimationDirectory> {

    /**
     * GifAnimationDescriptor 构造器
     * 参数 directory - GifAnimationDirectory对象
     */
    public init(directory: GifAnimationDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 String - 获取TagType对应的Descriptor对象 
     */
    public override func getDescription(tagType: Int32): String
}
/*
 * 类名 - GifCommentDescriptor
 * 功能 - Gif的文件格式‌的元数据
 */
public class GifCommentDescriptor <: TagDescriptor<GifCommentDirectory> {

    /**
     * GifCommentDescriptor 构造器
     * 参数 directory - GifCommentDirectory对象
     */
    public init(directory: GifCommentDirectory)

}
/*
 * 类名 - GifCommentDirectory
 * 功能 - Gif格式目录
 */
public class GifCommentDirectory <: Directory {
    
    /**
     * GifCommentDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取GifCommentDirectory名称
     * 
     * 返回值 String - GifCommentDirectory名称
     */
    public override func getName(): String 

    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - GifControlDescriptor
 * 功能 - Gif的文件格式‌的元数据
 */
public class GifControlDescriptor <: TagDescriptor<GifControlDirectory> {

    /**
     * GifControlDescriptor 构造器
     * 参数 directory - GifControlDirectory对象
     */
    public init(directory: GifControlDirectory)

}
/*
 * 类名 - GifControlDirectory
 * 功能 - Gif格式目录
 */
public class GifControlDirectory <: Directory {
    
    /**
     * GifControlDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取GifControlDirectory名称
     * 
     * 返回值 String - GifControlDirectory名称
     */
    public override func getName(): String 

    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String

    /**
     * 获取DisposalMethod对象
     * 
     * 返回值 DisposalMethod - DisposalMethod对象
     */
    public func getDisposalMethod(): DisposalMethod

    /**
     * 获取是否是透明
     * 
     * 返回值 Bool - true 表示透明彩色，反之则是不透明
     */
    public func isTransparent(): Bool 
}
/*
 * 类名 - DisposalMethod
 * 功能 - Gif的文件处理方法
 */
public class DisposalMethod {

    /**
     * 获取TagType对应的DisposalMethod对象
     * 参数 value - Int32类型
     * 返回值 String - 获取TagType对应的DisposalMethod对象 
     */
    public static func typeOf(value: Int32): DisposalMethod

    /**
     * 获取DisposalMethod对应的字符串
     * 
     * 返回值 String - 获取DisposalMethod对应的字符串
     */
    public func toString(): String 
}
/*
 * 类名 - GifHeaderDescriptor
 * 功能 - Gif的文件格式‌的元数据
 */
public class GifHeaderDescriptor <: TagDescriptor<GifHeaderDirectory> {

    /**
     * GifHeaderDescriptor 构造器
     * 参数 directory - GifHeaderDirectory对象
     */
    public init(directory: GifHeaderDirectory)

}
/*
 * 类名 - GifHeaderDirectory
 * 功能 - Gif格式目录
 */
public class GifHeaderDirectory <: Directory {
    
    /**
     * GifHeaderDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取GifHeaderDirectory名称
     * 
     * 返回值 String - GifHeaderDirectory名称
     */
    public override func getName(): String 

    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
/*
 * 类名 - GifImageDescriptor
 * 功能 - Gif的文件格式‌的元数据
 */
public class GifImageDescriptor <: TagDescriptor<GifImageDirectory> {

    /**
     * GifImageDescriptor 构造器
     * 参数 directory - GifImageDirectory对象
     */
    public init(directory: GifImageDirectory)

}
/*
 * 类名 - GifImageDirectory
 * 功能 - Gif格式目录
 */
public class GifImageDirectory <: Directory {
    
    /**
     * GifImageDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取GifImageDirectory名称
     * 
     * 返回值 String - GifImageDirectory名称
     */
    public override func getName(): String 

    /**
     * 构造方法
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
}
```

#### 1.7.2 示例

```cangjie
import std.fs.*
import metadataExtractor4cj.imaging.*
import metadataExtractor4cj.metadata.*
import metadataExtractor4cj.lang.*
import std.process.*

main () {
    var dirPath:String = "./mspaint-10x10.gif"
    var f = File(dirPath,Read);
    var medatadata = ImageMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println(tag.toString())
        } 
    }
}
```

执行结果如下： 
```cangjie
[GIF Header] GIF Format Version - 89a
[GIF Header] Image Width - 10
[GIF Header] Image Height - 10
[GIF Header] Color Table Size - 256
[GIF Header] Is Color Table Sorted - false
[GIF Header] Bits per Pixel - 8
[GIF Header] Has Global Color Table - true
[GIF Header] Background Color Index - 0
[GIF Control] Disposal Method - Not Specified
[GIF Control] User Input Flag - false
[GIF Control] Transparent Color Flag - true
[GIF Control] Delay - 0
[GIF Control] Transparent Color Index - 252
[GIF Image] Left - 0
[GIF Image] Top - 0
[GIF Image] Width - 10
[GIF Image] Height - 10
[GIF Image] Has Local Colour Table - false
[GIF Image] Is Interlaced - false
[File Type] Detected File Type Name - GIF
[File Type] Detected File Type Long Name - Graphics Interchange Format
[File Type] Detected MIME Type - image/gif
[File Type] Expected File Name Extension - gif
[File] File Name - mspaint-10x10.gif
[File] File Size - 821 bytes
[File] File Modified Date - 星期一 四月 21 10:52:44 +08:00 2025
```

### 1.8 支持ICO元数据提取

#### 1.8.1 主要接口
```cangjie
/*
 * 类名 - IcoMetadataReader
 * 功能 - 支持ico的文件格式中读取元数据
 */
public class IcoMetadataReader {

    /**
     * 从File对象读取元数据。
     *
     * 参数 file - 可以从中读取图像数据的文件。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(file: File): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(in: InputStream): Metadata    
}
/*
 * 类名 - IcoDescriptor
 * 功能 - ico的文件格式‌的元数据
 */
public class IcoDescriptor <: TagDescriptor<IcoDirectory> {
    
    /**
     * IcoDescriptor 构造器
     * 参数 directory - IcoDirectory对象
     */
    public init(directory: IcoDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象 
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取图像类型描述
     * 
     * 返回值 ?String - 获取ImageType对应的Descriptor对象 
     */
    public func getImageTypeDescription(): ?String 

    /**
     * 获取图像宽度描述
     * 
     * 返回值 ?String - 获取ImageWidth对应的Descriptor对象 
     */
    public func getImageWidthDescription(): ?String 

    /**
     * 获取图像高度描述
     * 
     * 返回值 ?String - 获取ImageHeight对应的Descriptor对象 
     */
    public func getImageHeightDescription(): ?String 

    /**
     * 获取调色板大小说明
     * 
     * 返回值 ?String - 获取tColourPaletteSize对应的Descriptor对象 
     */
    public func getColourPaletteSizeDescription(): ?String 
}
/*
 * 类名 - IcoDirectory
 * 功能 - Ico格式目录
 */
public class IcoDirectory <: Directory {
    
    /**
     * IcoDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取IcoDirectory名称
     * 
     * 返回值 String - IcoDirectory名称
     */
    public override func getName(): String 

    /**
     * 功能：获取类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    
}
/*
 * 类名 - IcoReader
 * 功能 - Reads ICO (Windows Icon) file metadata.（可交换图像文件解析器）
 */
public class IcoReader {
    /**
     * 功能：读取指定的Ico格式的数据
     * 参数：reader: 输入码流, metadata: 元数据模型
     * 
     * 返回值：Unit
     */
    public func extract(reader: SequentialReader, metadata: Metadata): Unit
}
```
#### 1.8.2 示例

```cangjie
import std.fs.*
import std.io.*
import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.ico.*

main () {
    var fpath:String = "./1.ico"
    var f = File(fpath,Read);
    var medatadata = IcoMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        }
    }
}
```

执行结果如下： 
```cangjie
[ICO] Image Type - Icon
[ICO] Image Width - 48 pixels
[ICO] Image Height - 48 pixels
[ICO] Colour Palette Size - 16 colours
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 4
[ICO] Image Size Bytes - 1640
[ICO] Image Offset Bytes - 166
[ICO] Image Type - Icon
[ICO] Image Width - 32 pixels
[ICO] Image Height - 32 pixels
[ICO] Colour Palette Size - 16 colours
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 4
[ICO] Image Size Bytes - 744
[ICO] Image Offset Bytes - 1806
[ICO] Image Type - Icon
[ICO] Image Width - 16 pixels
[ICO] Image Height - 16 pixels
[ICO] Colour Palette Size - 16 colours
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 4
[ICO] Image Size Bytes - 296
[ICO] Image Offset Bytes - 2550
[ICO] Image Type - Icon
[ICO] Image Width - 48 pixels
[ICO] Image Height - 48 pixels
[ICO] Colour Palette Size - No palette
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 8
[ICO] Image Size Bytes - 3752
[ICO] Image Offset Bytes - 2846
[ICO] Image Type - Icon
[ICO] Image Width - 32 pixels
[ICO] Image Height - 32 pixels
[ICO] Colour Palette Size - No palette
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 8
[ICO] Image Size Bytes - 2216
[ICO] Image Offset Bytes - 6598
[ICO] Image Type - Icon
[ICO] Image Width - 16 pixels
[ICO] Image Height - 16 pixels
[ICO] Colour Palette Size - No palette
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 8
[ICO] Image Size Bytes - 1384
[ICO] Image Offset Bytes - 8814
[ICO] Image Type - Icon
[ICO] Image Width - 128 pixels
[ICO] Image Height - 128 pixels
[ICO] Colour Palette Size - No palette
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 32
[ICO] Image Size Bytes - 67624
[ICO] Image Offset Bytes - 10198
[ICO] Image Type - Icon
[ICO] Image Width - 48 pixels
[ICO] Image Height - 48 pixels
[ICO] Colour Palette Size - No palette
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 32
[ICO] Image Size Bytes - 9640
[ICO] Image Offset Bytes - 77822
[ICO] Image Type - Icon
[ICO] Image Width - 32 pixels
[ICO] Image Height - 32 pixels
[ICO] Colour Palette Size - No palette
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 32
[ICO] Image Size Bytes - 4264
[ICO] Image Offset Bytes - 87462
[ICO] Image Type - Icon
[ICO] Image Width - 16 pixels
[ICO] Image Height - 16 pixels
[ICO] Colour Palette Size - No palette
[ICO] Colour Planes - 1
[ICO] Bits Per Pixel - 32
[ICO] Image Size Bytes - 1128
[ICO] Image Offset Bytes - 91726
[File Type] Detected File Type Name - ICO
[File Type] Detected File Type Long Name - Windows Icon
[File Type] Detected MIME Type - image/x-icon
[File Type] Expected File Name Extension - ico
[File] File Name - 1.ico
[File] File Size - 92854 bytes
[File] File Modified Date - 星期五 六月 13 10:38:50 +08:00 2025
```

### 1.9 支持webp元数据提取

#### 1.9.1 主要接口
```cangjie
/*
 * 类名 - WebpMetadataReader
 * 功能 - 支持webp的文件格式中读取元数据
 */
public class WebpMetadataReader {

    /**
     * 从File对象读取元数据。
     *
     * 参数 file - 可以从中读取图像数据的文件。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(file: File): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(in: InputStream): Metadata    
}
/*
 * 类名 - WebpDescriptor
 * 功能 - webp的文件格式‌的元数据
 */
public class WebpDescriptor <: TagDescriptor<WebpDirectory> {
    
    /**
     * WebpDescriptor 构造器
     * 参数 directory - WebpDirectory 对象
     */
    public init(directory: WebpDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象 
     */
    public override func getDescription(tagType: Int32): ?String

}
/*
 * 类名 - WebpDirectory
 * 功能 - webp格式目录
 */
public class WebpDirectory <: Directory {
    
    /**
     * WebpDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取WebpDirectory名称
     * 
     * 返回值 String - WebpDirectory 名称
     */
    public override func getName(): String 

    /**
     * 功能：获取类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    
}
/*
 * 类名 - WebpRiffHandler
 * 功能 - WebpRiff处理器
 */
public class WebpRiffHandler <: RiffHandler {

    /**
     * WebpRiffHandler 构造器
     * 参数 metadata - Metadata 对象
     */
    public init(metadata: Metadata)

    /**
     * 判断是否含有WEBP标志
     * 参数 identifier - String类型
     * 返回值 Bool - 如果有WEBP标志，返回 true，否则返回 false
     */
    public func shouldAcceptRiffIdentifier(identifier: String): Bool

    /**
     * 判断是否含有标志
     * 参数 fourCC - String类型
     * 返回值 Bool - 如果有标志，返回 true，否则返回 false
     */
    public func shouldAcceptChunk(fourCC: String): Bool

    /**
     * 判断是否含有标志
     * 参数 fourCC - String类型 
     * 返回值 Bool - 如果有标志，返回 true，否则返回 false
     */
    public func shouldAcceptList(fourCC: String): Bool

    /**
     * 检查数据内容
     * 参数：fourCC: String类型 , payload: 处理的数据
     * 
     * 返回值：Unit
     */
    public func processChunk(fourCC: String, payload: Array<UInt8>): Unit

    /**
     * 添加错误信息
     * 参数 message - String类型 
     * 
     */
    public override func addError(message: String): Unit
}
```
#### 1.9.2 示例

```cangjie
import std.fs.*
import std.io.*
import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.webp.*

main () {
    var fpath:String = "./withIptcExifGps.webp"
    var f = File(fpath,Read);
    var medatadata = WebpMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        }
    }
}
```

执行结果如下： 
```cangjie
[JPEG] Compression Type - Progressive, Huffman
[JPEG] Data Precision - 8 bits
[JPEG] Image Height - 400 pixels
[JPEG] Image Width - 600 pixels
[JPEG] Number of Components - 3
[JPEG] Component 1 - Y component: Quantization table 0, Sampling factors 1 horiz/1 vert
[JPEG] Component 2 - Cb component: Quantization table 1, Sampling factors 1 horiz/1 vert
[JPEG] Component 3 - Cr component: Quantization table 1, Sampling factors 1 horiz/1 vert
[Huffman] Number of Tables - 1 Huffman table
[File Type] Detected File Type Name - JPEG
[File Type] Detected File Type Long Name - Joint Photographic Experts Group
[File Type] Detected MIME Type - image/jpeg
[File Type] Expected File Name Extension - jpg
[File] File Name - withIptcExifGps.webp
[File] File Size - 38052 bytes
[File] File Modified Date - 星期五 六月 13 10:51:34 +08:00 2025
```

### 1.10 支持pcx元数据提取

#### 1.10.1 主要接口
```cangjie
/*
 * 类名 - PcxMetadataReader
 * 功能 - 支持pcx的文件格式中读取元数据
 */
public class PcxMetadataReader {

    /**
     * 从File对象读取元数据。
     *
     * 参数 file - 可以从中读取图像数据的文件。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(file: File): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public static func readMetadata(in: InputStream): Metadata    
}
/*
 * 类名 - PcxDescriptor
 * 功能 - pcx的文件格式‌的元数据
 */
public class PcxDescriptor <: TagDescriptor<PcxDirectory> {
    
    /**
     * PcxDescriptor 构造器
     * 参数 directory - PcxDirectory 对象
     */
    public init(directory: PcxDirectory)

    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象 
     */
    public override func getDescription(tagType: Int32): ?String

    /**
     * 获取版本描述
     * 
     * 返回值 ?String - 获取版本描述
     */
    public func getVersionDescription(): ?String

    /**
     * 获取彩色平面图描述
     * 
     * 返回值 ?String - 获取彩色平面图描述
     */
    public func getColorPlanesDescription(): ?String

    /**
     * 获取调色板类型描述
     * 
     * 返回值 ?String - 获取调色板类型描述
     */
    public func getPaletteTypeDescription(): ?String

}
/*
 * 类名 - PcxDirectory
 * 功能 - pcx格式目录
 */
public class PcxDirectory <: Directory {
    
    /**
     * PcxDirectory 构造器
     * 
     */
    public init()

    /**
     * 获取 PcxDirectory 名称
     * 
     * 返回值 String - PcxDirectory 名称
     */
    public override func getName(): String 

    /**
     * 功能：获取类名
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    
}
/*
 * 类名 - PcxReader
 * 功能 - Reads PCX image file metadata.
 */
public class PcxReader {
    /**
     * 功能：读取指定的Pcx格式的数据
     * 参数：reader: 输入码流, metadata: 元数据模型
     * 
     * 返回值：Unit
     */
    public func extract(reader: SequentialReader, metadata: Metadata): Unit
}
```
#### 1.10.2 示例

```cangjie
import std.fs.*
import std.io.*
import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.pcx.*

main () {
    var fpath:String = "./photoshop-8x12-rgb24.pcx"
    var f = File(fpath,Read);
    var medatadata = PcxMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        }
    }
}
```

执行结果如下： 
```cangjie
[PNG-IHDR] Image Width - 8
[PNG-IHDR] Image Height - 12
[PNG-IHDR] Bits Per Sample - 8
[PNG-IHDR] Color Type - True Color
[PNG-IHDR] Compression Type - Deflate
[PNG-IHDR] Filter Method - Adaptive
[PNG-IHDR] Interlace Method - No Interlace
[PNG-tEXt] Textual Data - Software: Adobe ImageReady
[File Type] Detected File Type Name - PNG
[File Type] Detected File Type Long Name - Portable Network Graphics
[File Type] Detected MIME Type - image/png
[File Type] Expected File Name Extension - png
[File] File Name - photoshop-8x12-rgb24.pcx
[File] File Size - 1020 bytes
[File] File Modified Date - 星期五 六月 13 11:01:27 +08:00 2025
```
### 1.11 支持PSD数据提取

#### 1.11.1 主要接口

```cangjie
/*
 * 类名 - PsdMetadataReader 
 * 功能 - Mp4元数据读取入口
 */
public class PsdMetadataReader {
    /**
     * 从PSD文件读取元数据
     * 参数 mp4文件对象
     * 返回值 Metadata
     */
    public static func readMetadata(file: File): Metadata
    /**
     * 从PSD输入流元数据读取
     * 参数 mp4输入流
     * 返回值 Metadata
     */
    public static func readMetadata(inputStream: InputStream): Metadata 
}
/*
 * 类名 - PsdReader 
 * 功能 - 读取存储在PSD文件格式数据中的元数据
 */
public class PsdReader {
    /**
     * 从PSD输入流元数据读取
     * 参数 reader:输入码流  metadata:元数据模型
     * 返回值 Unit
     */
    public func extract(reader: SequentialReader, metadata: Metadata): Unit 
}
/*
 * 类名 - PsdReader 
 * 功能 - 读取存储在PSD文件格式数据中的元数据
 */
public class PhotoshopReader <: JpegSegmentMetadataReader {
    /**
     * 获取段类型
     * 参数 
     * 返回值 Iterable<JpegSegmentType>
     */
    public func getSegmentTypes(): Iterable<JpegSegmentType> 
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;metadata: 元数据模型 ;segmentType: Jpeg段类型
     * 返回值：Unit
     */
    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;length: 输入流长度 ;metadata: 元数据模型
     * 返回值：Unit
     */
    public func extract(reader: SequentialReader, length: Int64, metadata: Metadata): Unit
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;length: 输入流长度 ;metadata: 元数据模型，parentDirectory：父类目录
     * 返回值：Unit
     */
    public func extract(reader: SequentialReader, length: Int64, metadata: Metadata, parentDirectory: ?Directory): Unit
}
/*
 * 类名 - PhotoshopTiffHandler 
 * 功能 - photoshop类型TIFF处理器
 */
public class PhotoshopTiffHandler <: ExifTiffHandler{
    /**
     * 功能：构造方法
     * 参数：metadata: 元数据模型，parentDirectory：父类目录
     */
    public init(metadata: Metadata, parentDirectory: Directory) 
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：tagOffset: tag索引, processedIfdOffsets: Set<Int32>, tiffHeaderOffset: tiff头索引, reader: 输入流, tagId: tagId, byteCount: Int32
     * 返回值：Unit
     */
    public func customProcessTag(tagOffset: Int32, processedIfdOffsets: Set<Int32>, tiffHeaderOffset: Int32, reader: RandomAccessReader, tagId: Int32, byteCount: Int32): ?Bool
}
/*
 * 类名 - PhotoshopDescriptor 
 * 功能 - PhotoshopDescriptor
 */
public class PhotoshopDescriptor <: TagDescriptor<PhotoshopDirectory> {
    /**
     * 构造方法
     * 参数 PhotoshopDirectory
     */
    public init(directory: PhotoshopDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 获取JpegQuality
     * 返回值 ?String
     */
    public func getJpegQualityString(): ?String
    /**
     * 获取PixelAspectRatio
     * 返回值 ?String
     */
    public func getPixelAspectRatioString(): ?String
    /**
     * 获取PrintScale
     * 返回值 ?String
     */
    public func getPrintScaleDescription(): ?String 
    /**
     * 获取ResolutionInfo
     * 返回值 ?String
     */
    public func getResolutionInfoDescription(): ?String
    /**
     * 获取Version
     * 返回值 ?String
     */
    public func getVersionDescription(): ?String
    /**
     * 获取Slices
     * 返回值 ?String
     */
    public func getSlicesDescription(): ?String
    /**
     * 获取缩略图
     * 返回值 ?String
     */
    public func getThumbnailDescription(tag: Int32): ?String
}
/*
 * 类名 - PsdHeaderDescriptor 
 * 功能 - PsdHeaderDescriptor
 */
public class PsdHeaderDescriptor <: TagDescriptor<PsdHeaderDirectory> {
    /**
     * 构造方法
     * 参数 PsdHeaderDirectory
     */
    public init(directory: PsdHeaderDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 获取TagType对应的Descriptor对象
     * 参数 tagType - Int32类型
     * 返回值 ?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String 
    /**
     * 获取频道总数
     * 返回值 ?String
     */
    public func getChannelCountDescription(): ?String 
    /**
     * 获取频道内比特数
     * 返回值 ?String
     */
    public func getBitsPerChannelDescription(): ?String
    /**
     * 获取颜色模式
     * 返回值 ?String
     */
    public func getColorModeDescription(): ?String
    /**
     * 获取图片高度
     * 返回值 ?String
     */
    public func getImageHeightDescription(): ?String
    /**
     * 获取图片宽度
     * 返回值 ?String
     */
    public func getImageWidthDescription(): ?String

}
/*
 * 类名 - PhotoshopDirectory 
 * 功能 - PhotoshopDirectory
 */
public class PhotoshopDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取tag名称
     */
    public override func getName(): String
    /**
     * 功能：获取缩略图字节
     * 返回值：Array<UInt8>
     */
    public func getThumbnailBytes(): ?Array<UInt8> 

}
/*
 * 类名 - PsdHeaderDirectory 
 * 功能 - PsdHeaderDirectory
 */
public class PsdHeaderDirectory <: Directory {
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取tag名称
     */
    public override func getName(): String
}
/*
 * 类名 - DuckyReader 
 * 功能 - DuckyReader
 */
public class DuckyReader <: JpegSegmentMetadataReader {
    /**
     * 获取段类型
     * 参数 
     * 返回值 Iterable<JpegSegmentType>
     */
    public func getSegmentTypes(): Iterable<JpegSegmentType> 
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;metadata: 元数据模型 ;segmentType: Jpeg段类型
     * 返回值：Unit
     */
    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit
    /**
     * 功能：从输入流中按照Jpeg段类型将元数据提取到Metadata模型
     * 参数：segments: 输入码流;metadata: 元数据模型
     * 返回值：Unit
     */
    public func extract(reader: SequentialReader, metadata: Metadata): Unit
}
/*
 * 类名 - DuckyDirectory 
 * 功能 - DuckyDirectory
 */
public class DuckyDirectory <: Directory{
    /**
     * 功能：构造方法
     */
    public init()
    /**
     * 功能：获取tag名称
     */
    public override func getName(): String
}
/*
 * 类名 - Knot 
 * 功能 - photo坐标
 */
public class Knot {
    /**
     * 功能：构造方法
     */
    public init(Type: String)
    /**
     * 功能：设置坐标值
     * 参数：index: 坐标索引, point: 坐标值
     * 返回值：Unit
     */
    public func setPoint(index: Int64, point: Float64): Unit
    /**
     * 功能：获取坐标值
     * 参数：坐标索引
     * 返回值：Unit
     */
    public func getPoint(index: Int64): Float64
    /**
     * 功能：获取坐标类型
     * 参数：
     * 返回值：linked or unlinked
     */
    public func getType(): String 
}

/*
 * 类名 - Subpath 
 * 功能 - Subpath
 */
public class Subpath {
    /**
     * 功能：构造方法
     */
    public init(Type: String)
    /**
     * 功能：构造方法
     * 参数：Type: String
     */
    public init(Type: String)
    /**
     * 功能：添加坐标
     * 参数：knot: Knot
     * 返回值：
     */
    public func add(knot: Knot): Unit
    /**
     * 功能：获取坐标个数
     * 参数：
     * 返回值：坐标个数
     */
    public func size(): Int64
    /**
     * 功能：获取坐标列表
     * 参数：
     * 返回值：Iterable<Knot>
     */
    public func getKnots(): Iterable<Knot>
    /**
     * 功能：获取坐标类型
     * 参数：
     * 返回值：linked or unlinked
     */
    public func getType(): String 
}
```
#### 1.11.2 示例

```cangjie
import std.fs.*
import std.fs.Directory as stdFsDirectory
import std.io.*
import metadata_extractor4cj.imaging.*

main () {
    var fpath:String = "./withIptcPhotoshop6.jpg"
    var f = File(fpath,Read);
    var medatadata = Mp4MetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    println(f.info.path)
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        }
    }
}
```

执行结果如下： 
```cangjie
[JPEG] Compression Type - Baseline
[JPEG] Data Precision - 8 bits
[JPEG] Image Height - 100 pixels
[JPEG] Image Width - 110 pixels
[JPEG] Number of Components - 3
[JPEG] Component 1 - Y component: Quantization table 0, Sampling factors 1 horiz/1 vert
[JPEG] Component 2 - Cb component: Quantization table 1, Sampling factors 1 horiz/1 vert
[JPEG] Component 3 - Cr component: Quantization table 1, Sampling factors 1 horiz/1 vert
[Huffman] Number of Tables - 4 Huffman tables
[Photoshop] Resolution Info - 108x108 DPI
[Photoshop] Global Angle - 120
[Photoshop] Global Altitude - 30
[Photoshop] Print Flags - 0 0 0 0 0 0 0 0 1
[Photoshop] Copyright Flag - No
[Photoshop] Print Flags Information - 0 1 0 0 0 0 0 0 0 2
[Photoshop] Color Halftoning Information - [72 values]
[Photoshop] Color Transfer Functions - [112 values]
[Photoshop] Grid and Guides Information - 0 0 0 1 0 0 2 64 0 0 2 64 0 0 0 0
[Photoshop] URL List - 0
[Photoshop] Slices - wizard (0,0,100,110) 1 Slices
[Photoshop] ICC Untagged Profile - 1
[Photoshop] Seed Number - 1
[Photoshop] Thumbnail Data - JpegRGB, 110x100, Decomp 33200 bytes, 1572865 bpp, 4364 bytes
[Photoshop] Version Info - 1 (Adobe Photoshop, Adobe Photoshop 6.0) 1
[Photoshop] Plug-in 1 Data - [1154 values]
[Photoshop] Plug-in 2 Data - [1188 values]
[Photoshop] JPEG Quality - 7 (Medium), Standard format,  3 scans
[IPTC] Application Record Version - 2
[IPTC] Caption/Abstract - Caption PS6
[IPTC] Caption Writer/Editor - CaptionWriter
[IPTC] Headline - Headline
[IPTC] Special Instructions - Special Instr.
[IPTC] By-line - Byline
[IPTC] By-line Title - BylineTitle
[IPTC] Credit - Credits
[IPTC] Source - Source
[IPTC] Object Name - ObjectName
[IPTC] City - City
[IPTC] Province/State - State
[IPTC] Country/Primary Location Name - Country
[IPTC] Original Transmission Reference - Transmission
[IPTC] Category - Cat
[IPTC] Supplemental Category(s) - Supl. Category1 Supl. Category2
[IPTC] Copyright Notice - Copyright
[File Type] Detected File Type Name - JPEG
[File Type] Detected File Type Long Name - Joint Photographic Experts Group
[File Type] Detected MIME Type - image/jpeg
[File Type] Expected File Name Extension - jpg
[File] File Name - withIptcPhotoshop6.jpg
[File] File Size - 13260 bytes
[File] File Modified Date - 星期五 六月 13 17:05:48 +08:00 2025
```
### 1.12 支持QuickTime数据提取

#### 1.11.1 主要接口

```cangjie
/*
 * 类名 - QuickTimeMetadataReader 
 * 功能 - MOV元数据读取入口
 */
public class QuickTimeMetadataReader {
    /**
     * 从MOV文件读取元数据
     * 参数 MOV文件对象
     * 返回值 Metadata
     */
    public static func readMetadata(file: File): Metadata
    /**
     * 从MOV输入流元数据读取
     * 参数 MOV输入流
     * 返回值 Metadata
     */
    public static func readMetadata(inputStream: InputStream): Metadata

}
/*
 * 类名 - QuickTimeReader 
 * 功能 - 读取存储在MOV文件格式数据中的元数据
 */
public class QuickTimeReader {
    /**
     * 从PSD输入流元数据读取
     * 参数 inputStream:输入码流  handler:IQuickTimeHandler处理器
     * 返回值 Unit
     */
    public static func extract(inputStream: InputStream, handler: IQuickTimeHandler): Unit 
}
/*
 * 类名 - IQuickTimeHandler 
 * 功能 - IQuickTimeHandler接口
 */
public interface IQuickTimeHandler{
    /**
    * 功能：判断Atom是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */    
    func shouldAcceptAtom(atom: Atom): Bool
    /**
    * 功能：判断Containter(包含其他Atom的Atom)是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */
    func shouldAcceptContainer(atom: Atom): Bool
    /**
    * 功能：处理Atom码流，返回相对应Atom的处理器
    * 参数：box Atom对象，payload 输入码流
    * 返回值：IQuickTimeHandler
    */    
    func processAtom(atom: Atom, payload: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler
    /**
    * 功能：处理Atom码流
    * 参数：box Atom对象，reader 输入码流
    * 返回值：Unit
    */
    func processContainer(atom: Atom, context: QuickTimeContext): IQuickTimeHandler {
        return processAtom(atom, None, context)
    }
    /**
    * 功能：error信息保存在directory
    * 参数：message 异常信息
    * 返回值：Unit
    */
    func addError(message: String): Unit
    /**
    * 功能：获取类名
    * 返回值：String
    */
    func getClassName(): String
}
/*
 * 类名 - QuickTimeHandler 
 * 功能 - QuickTimeHandler
 */
public abstract class QuickTimeHandler<T> <: IQuickTimeHandler  where T <: QuickTimeDirectory{
    /**
    * 功能：构造方法
    * 参数：metadata
    */
    public init(metadata: Metadata) 
    /**
    * 功能：addDirectoryToMetadata
    * 参数：directory
    */
    public func addDirectoryToMetadata(directory: T): Unit
    /**
    * 功能：error信息保存在directory
    * 参数：message 异常信息
    * 返回值：Unit
    */
    public func addError(message: String): Unit
}
/*
 * 类名 - QuickTimeAtomHandler 
 * 功能 - QuickTimeAtomHandler
 */
public class QuickTimeAtomHandler <: QuickTimeHandler<QuickTimeDirectory>{
    /**
    * 功能：构造方法
    * 参数：metadata
    */
    public init(metadata: Metadata)
    /**
    * 功能：判断Atom是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */  
    public override func shouldAcceptAtom(atom: Atom): Bool 
    /**
    * 功能：判断Containter(包含其他Atom的Atom)是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */
    public override func shouldAcceptContainer(atom: Atom): Bool
    /**
    * 功能：处理Atom码流，返回相对应Atom的处理器
    * 参数：box Atom对象，payload 输入码流
    * 返回值：IQuickTimeHandler
    */
    public override func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, contextIn: ?QuickTimeContext): IQuickTimeHandler
}
/*
 * 类名 - QuickTimeMediaHandler 
 * 功能 - QuickTimeMediaHandler
 */
public abstract class QuickTimeMediaHandler<T> <: QuickTimeHandler<T> where T <: QuickTimeDirectory{
    /**
    * 功能：构造方法
    * 参数：metadata
    */
    public init(metadata: Metadata, context: QuickTimeContext)
    /**
    * 功能：判断Atom是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */ 
    public override func shouldAcceptAtom(atom: Atom): Bool
    /**
    * 功能：判断Containter(包含其他Atom的Atom)是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */
    public override func shouldAcceptContainer(atom: Atom): Bool
    /**
    * 功能：处理Atom码流，返回相对应Atom的处理器
    * 参数：box Atom对象，payload 输入码流
    * 返回值：IQuickTimeHandler
    */    
    public override func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler

}
/*
 * 类名 - QuickTimeMusicHandler 
 * 功能 - QuickTimeMusicHandler
 */
public class QuickTimeMusicHandler <: QuickTimeMediaHandler<QuickTimeMusicDirectory> {
    /**
    * 功能：构造方法
    * 参数：metadata
    */
    public init(metadata: Metadata, context: QuickTimeContext)
}
/*
 * 类名 - QuickTimeSoundHandler 
 * 功能 - QuickTimeSoundHandler
 */
public class QuickTimeSoundHandler <: QuickTimeMediaHandler<QuickTimeSoundDirectory> {
    /**
    * 功能：构造方法
    * 参数：metadata
    */
    public init(metadata: Metadata, context: QuickTimeContext)

    public override func processSampleDescription(reader: SequentialReader, atom: Atom): Unit 

    public override func processMediaInformation(reader: SequentialReader, atom: Atom): Unit 

}

/*
 * 类名 - QuickTimeSubtitleHandler 
 * 功能 - QuickTimeSubtitleHandler
 */
public class QuickTimeSubtitleHandler <: QuickTimeMediaHandler<QuickTimeSubtitleDirectory>{
    /**
    * 功能：构造方法
    * 参数：metadata context
    */
    public init(metadata: Metadata, context: QuickTimeContext)
}
/*
 * 类名 - QuickTimeTextHandler 
 * 功能 - QuickTimeTextHandler
 */
public class QuickTimeTextHandler <: QuickTimeMediaHandler<QuickTimeTextDirectory>{
    /**
    * 功能：构造方法
    * 参数：metadata context
    */
    public init(metadata: Metadata, context: QuickTimeContext)
}
/*
 * 类名 - QuickTimeTimecodeHandler 
 * 功能 - QuickTimeTimecodeHandler
 */
public class QuickTimeTimecodeHandler <: QuickTimeMediaHandler<QuickTimeTimecodeDirectory> {
    /**
    * 功能：构造方法
    * 参数：metadata context
    */
    public init(metadata: Metadata, context: QuickTimeContext)
}
/*
 * 类名 - QuickTimeVideoHandler 
 * 功能 - QuickTimeVideoHandler
 */
public class QuickTimeVideoHandler <: QuickTimeMediaHandler<QuickTimeVideoDirectory>{
    /**
    * 功能：构造方法
    * 参数：metadata context
    */
    public init(metadata: Metadata, context: QuickTimeContext) 
}
/*
 * 类名 - QuickTimeMetadataHandler 
 * 功能 - QuickTimeMetadataHandler
 */
public abstract class QuickTimeMetadataHandler <: QuickTimeHandler<QuickTimeMetadataDirectory> {
    /**
    * 功能：构造方法
    * 参数：metadata context
    */
    public init(metadata: Metadata)
    /**
    * 功能：判断Atom是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */ 
    public override func shouldAcceptAtom(atom: Atom): Bool
    /**
    * 功能：判断Containter(包含其他Atom的Atom)是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */
    public override func shouldAcceptContainer(atom: Atom): Bool
    /**
    * 功能：处理Atom码流，返回相对应Atom的处理器
    * 参数：box Atom对象，payload 输入码流
    * 返回值：IQuickTimeHandler
    */    
    public override func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler
}
/*
 * 类名 - QuickTimeDataHandler 
 * 功能 - QuickTimeDataHandler
 */
public class QuickTimeDataHandler <: QuickTimeMetadataHandler{
    /**
    * 功能：构造方法
    * 参数：metadata context
    */
    public init(metadata: Metadata)
    /**
    * 功能：判断Atom是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */ 
    public override func shouldAcceptAtom(atom: Atom): Bool
    /**
    * 功能：判断Containter(包含其他Atom的Atom)是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */
    public override func shouldAcceptContainer(atom: Atom): Bool
    /**
    * 功能：处理Atom码流，返回相对应Atom的处理器
    * 参数：box Atom对象，payload 输入码流
    * 返回值：IQuickTimeHandler
    */    
    public override func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler
}
/*
 * 类名 - QuickTimeDirectoryHandler 
 * 功能 - QuickTimeDirectoryHandler
 */
public class QuickTimeDirectoryHandler <: QuickTimeMetadataHandler{
    /**
    * 功能：构造方法
    * 参数：metadata context
    */
    public init(metadata: Metadata)
    /**
    * 功能：判断Atom是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */ 
    public override func shouldAcceptAtom(atom: Atom): Bool
    /**
    * 功能：判断Containter(包含其他Atom的Atom)是否由此handler处理器处理
    * 参数：Atom对象
    * 返回值：Bool
    */
    public override func shouldAcceptContainer(atom: Atom): Bool
    /**
    * 功能：处理Atom码流，返回相对应Atom的处理器
    * 参数：box Atom对象，payload 输入码流
    * 返回值：IQuickTimeHandler
    */    
    public override func processAtom(atom: Atom, payloadIn: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler
}
/*
 * 类名 - QuickTimeContext 
 * 功能 - QuickTime上下文
 */
public class QuickTimeContext {

    public var creationTime: ?Int64 = None

    public var modificationTime: ?Int64 = None

    public var timeScale: ?Int64 = None

    public var duration: ?Int64 = None
}
/*
 * 类名 - Atom 
 * 功能 - Atom基类
 */
public open class Atom {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */
    public init(reader: SequentialReader)
    /**
    * 功能：构造方法
    * 参数：Atom
    */
    public init(atom: Atom)
}
/*
 * 类名 - CanonThumbnailAtom 
 * 功能 - CanonThumbnailAtom
 */
public class CanonThumbnailAtom <: Atom {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */
    public init(reader: SequentialReader)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeDirectory
    */
    public func addMetadata(directory: QuickTimeDirectory): Unit
}
/*
 * 类名 - FileTypeCompatibilityAtom 
 * 功能 - FileTypeCompatibilityAtom
 */
public class FileTypeCompatibilityAtom <: Atom {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom) 
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeDirectory
    */
    public func addMetadata(directory: QuickTimeDirectory): Unit
}
/*
 * 类名 - FullAtom 
 * 功能 - FullAtom
 */
public open class FullAtom <: Atom{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
}
/*
 * 类名 - TrackHeaderAtom 
 * 功能 - TrackHeaderAtom
 */
public class TrackHeaderAtom <: FullAtom {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeDirectory
    */
    public func addMetadata(directory: QuickTimeDirectory): Unit
}
/*
 * 类名 - HandlerReferenceAtom 
 * 功能 - HandlerReferenceAtom
 */
public class HandlerReferenceAtom <: FullAtom{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)

    public func getComponentType(): ?String
}
/*
 * 类名 - MediaHeaderAtom 
 * 功能 - MediaHeaderAtom
 */
public class MediaHeaderAtom <: FullAtom{

    public init(reader: SequentialReader, atom: Atom, context: QuickTimeContext)
}
/*
 * 类名 - MovieHeaderAtom 
 * 功能 - MovieHeaderAtom
 */
public class MovieHeaderAtom <: FullAtom {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeDirectory
    */
    public func addMetadata(directory: QuickTimeDirectory): Unit
}
/*
 * 类名 - SoundInformationMediaHeaderAtom 
 * 功能 - SoundInformationMediaHeaderAtom
 */
public class SoundInformationMediaHeaderAtom <: FullAtom {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeSoundDirectory
    */    
    public func addMetadata(directory: QuickTimeSoundDirectory): Unit
}
/*
 * 类名 - TimeToSampleAtom 
 * 功能 - TimeToSampleAtom
 */
public class TimeToSampleAtom <: FullAtom{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeVideoDirectory,context QuickTimeContext
    */
    public func addMetadata(directory: QuickTimeVideoDirectory, context: QuickTimeContext): Unit 
}
/*
 * 类名 - TimecodeInformationMediaAtom 
 * 功能 - TimecodeInformationMediaAtom
 */
public class TimecodeInformationMediaAtom <: FullAtom{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom) 
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeTimecodeDirectory
    */
    public func addMetadata(directory: QuickTimeTimecodeDirectory): Unit 
}
/*
 * 类名 - VideoInformationMediaHeaderAtom 
 * 功能 - VideoInformationMediaHeaderAtom
 */
public class VideoInformationMediaHeaderAtom <: FullAtom {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeVideoDirectory
    */
    public func addMetadata(directory: QuickTimeVideoDirectory): Unit
}
/*
 * 类名 - SampleDescriptionAtom 
 * 功能 - SampleDescriptionAtom
 */
public abstract class SampleDescriptionAtom<T> <: FullAtom where T <: SampleDescription{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)

    public func addSampleDescription(t:T): Unit

    public func getSampleDescription(reader: SequentialReader): T
}
/*
 * 类名 - MusicSampleDescriptionAtom 
 * 功能 - MusicSampleDescriptionAtom
 */
public class MusicSampleDescriptionAtom <: SampleDescriptionAtom<MusicSampleDescriptionAtom_MusicSampleDescription> {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)

    public override func getSampleDescription(reader: SequentialReader): MusicSampleDescriptionAtom_MusicSampleDescription
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeMusicDirectory
    */
    public func addMetadata(directory: QuickTimeMusicDirectory): Unit
}
/*
 * 类名 - MusicSampleDescriptionAtom_MusicSampleDescription 
 * 功能 - MusicSampleDescriptionAtom_MusicSampleDescription
 */
public class MusicSampleDescriptionAtom_MusicSampleDescription <: SampleDescription{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */
    public init(reader: SequentialReader)
}
/*
 * 类名 - SoundSampleDescriptionAtom 
 * 功能 - SoundSampleDescriptionAtom
 */
public class SoundSampleDescriptionAtom <: SampleDescriptionAtom<SoundSampleDescriptionAtom_SoundSampleDescription> {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
    public override func getSampleDescription(reader: SequentialReader): SoundSampleDescriptionAtom_SoundSampleDescription 
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeSoundDirectory
    */
    public func addMetadata(directory: QuickTimeSoundDirectory): Unit
}
/*
 * 类名 - SoundSampleDescriptionAtom_SoundSampleDescription 
 * 功能 - SoundSampleDescriptionAtom_SoundSampleDescription
 */
public class SoundSampleDescriptionAtom_SoundSampleDescription <: SampleDescription {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */    
    public init(reader: SequentialReader)
}
/*
 * 类名 - SubtitleSampleDescriptionAtom 
 * 功能 - SubtitleSampleDescriptionAtom
 */
public class SubtitleSampleDescriptionAtom <: SampleDescriptionAtom<SubtitleSampleDescriptionAtom_SubtitleSampleDescription> {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
    public override func getSampleDescription(reader: SequentialReader): SubtitleSampleDescriptionAtom_SubtitleSampleDescription
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeSubtitleDirectory
    */ 
    public func addMetadata(directory: QuickTimeSubtitleDirectory): Uni
}
/*
 * 类名 - SubtitleSampleDescriptionAtom_SubtitleSampleDescription 
 * 功能 - SubtitleSampleDescriptionAtom_SubtitleSampleDescription
 */
public class SubtitleSampleDescriptionAtom_SubtitleSampleDescription <: SampleDescription{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */
    public init(reader: SequentialReader)
}
/*
 * 类名 - TextSampleDescriptionAtom 
 * 功能 - TextSampleDescriptionAtom
 */
public class TextSampleDescriptionAtom <: SampleDescriptionAtom<TextSampleDescriptionAtom_TextSampleDescription> {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)
    public override func getSampleDescription(reader: SequentialReader): TextSampleDescriptionAtom_TextSampleDescription
    public func addMetadata(directory: QuickTimeTextDirectory): Unit
}
/*
 * 类名 - TextSampleDescriptionAtom_TextSampleDescription 
 * 功能 - TextSampleDescriptionAtom_TextSampleDescription
 */
public class TextSampleDescriptionAtom_TextSampleDescription <: SampleDescription{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */
    public init(reader: SequentialReader)
}
/*
 * 类名 - TimecodeSampleDescriptionAtom 
 * 功能 - TimecodeSampleDescriptionAtom
 */
public class TimecodeSampleDescriptionAtom <: SampleDescriptionAtom<TimecodeSampleDescriptionAtom_TimecodeSampleDescription>{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)

    public override func getSampleDescription(reader: SequentialReader): TimecodeSampleDescriptionAtom_TimecodeSampleDescription
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeTimecodeDirectory
    */ 
    public func addMetadata(directory: QuickTimeTimecodeDirectory): Unit
}
/*
 * 类名 - TimecodeSampleDescriptionAtom_TimecodeSampleDescription 
 * 功能 - TimecodeSampleDescriptionAtom_TimecodeSampleDescription
 */
public class TimecodeSampleDescriptionAtom_TimecodeSampleDescription <: SampleDescription{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */
    public init(reader: SequentialReader)
}
/*
 * 类名 - VideoSampleDescriptionAtom 
 * 功能 - VideoSampleDescriptionAtom
 */
public class VideoSampleDescriptionAtom <: SampleDescriptionAtom<VideoSampleDescriptionAtom_VideoSampleDescription> {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , atom Atom对象
    */
    public init(reader: SequentialReader, atom: Atom)

    public override func getSampleDescription(reader: SequentialReader): VideoSampleDescriptionAtom_VideoSampleDescription
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory QuickTimeVideoDirectory
    */ 
    public func addMetadata(directory: QuickTimeVideoDirectory): Unit
}
/*
 * 类名 - VideoSampleDescriptionAtom_VideoSampleDescription 
 * 功能 - VideoSampleDescriptionAtom_VideoSampleDescription
 */
public class VideoSampleDescriptionAtom_VideoSampleDescription <: SampleDescription{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */
    public init(reader: SequentialReader)
}
```
#### 1.12.2 示例

```cangjie
import std.fs.*
import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*
import std.process.*

main () {
    var jpegPath:String = "./1666957294.mov"
    var f = File(jpegPath,Read);
    var medatadata = QuickTimeMetadataReader.readMetadata(f);
    var directories = medatadata.getDirectories()
    println(f.info.path)
    for(directory in directories){
        for(tag in directory.getTags()){
            println("${tag.toString()}")
        } 
    }
}
```
执行结果如下：
```cangjie
[QuickTime] Major Brand - Apple QuickTime (.MOV/QT)
[QuickTime] Minor Version - 0
[QuickTime] Compatible Brands - [Apple QuickTime (.MOV/QT)]
[QuickTime] Creation Time - 星期五 十月 28 19:13:40 +08:00 2022
[QuickTime] Modification Time - 星期五 十月 28 19:13:42 +08:00 2022
[QuickTime] Duration - 42860
[QuickTime] Media Time Scale - 15360
[QuickTime] Duration in Seconds - 0:0:3
[QuickTime] Preferred Rate - 1
[QuickTime] Preferred Volume - 1
[QuickTime] Preview Time - 0
[QuickTime] Preview Duration - 0
[QuickTime] Poster Time - 0
[QuickTime] Selection Time - 0
[QuickTime] Selection Duration - 0
[QuickTime] Current Time - 0
[QuickTime] Next Track ID - 3
[QuickTime Sound] Creation Time - 星期五 十月 28 19:13:40 +08:00 2022
[QuickTime Sound] Modification Time - 星期五 十月 28 19:13:42 +08:00 2022
[QuickTime Sound] Balance - 0
[QuickTime Sound] Format - MPEG-4, Advanced Audio Coding (AAC)
[QuickTime Sound] Number of Channels - 2
[QuickTime Sound] Sample Size - 16
[QuickTime Sound] Sample Rate - 48000
[QuickTime Video] Creation Time - 星期五 十月 28 19:13:40 +08:00 2022
[QuickTime Video] Modification Time - 星期五 十月 28 19:13:42 +08:00 2022
[QuickTime Video] Opcolor - 32768 32768 32768
[QuickTime Video] Graphics Mode - Dither copy
[QuickTime Video] Vendor - Unknown
[QuickTime Video] Compression Type - H.264
[QuickTime Video] Temporal Quality - 512
[QuickTime Video] Spatial Quality - 512
[QuickTime Video] Width - 1920 pixels
[QuickTime Video] Height - 1080 pixels
[QuickTime Video] Compressor Name - H.264
[QuickTime Video] Depth - 24-bit color
[QuickTime Video] Color Table - None
[QuickTime Video] Horizontal Resolution - 72
[QuickTime Video] Vertical Resolution - 72
[QuickTime Video] Frame Rate - 128
[QuickTime Metadata] Encoder - Lavf58.76.100
```
### 1.13 支持Heif元数据提取功能

#### 1.13.1 主要接口
```cangjie
/*
 * 类名 - HeifMetadataReader 
 * 功能 - HEIF元数据读取入口
 */
public class HeifMetadataReader {
    /**
    * 功能：从HEIF码流获取元数据
    * 参数：HEIF码流
    * 返回值：Metadata
    */
    public static func readMetadata(inputStream: ByteBuffer): Metadata
}
/*
 * 类名 - HeifReader 
 * 功能 - HeifReader
 */
public class HeifReader {
    /**
    * 功能：从HEIF码流获取元数据
    * 参数：inputStream HEIF码流，handler heif处理器
    * 返回值：Metadata
    */
    public func extract(inputStream: ByteBuffer, handler: IheifHandler): Unit
}
/*
 * 类名 - IheifHandler 
 * 功能 - heifHandler接口
 */
public interface IheifHandler{
    /**
    * 功能：metadata属性
    */
    prop metadata:Metadata
    /**
    * 功能：判断Box是否由此handler处理器处理
    * 参数：box对象
    * 返回值：Bool
    */
    func shouldAcceptBox(box: CustomizeBox): Bool
    /**
    * 功能：判断Containter(包含其他box的box)是否由此handler处理器处理
    * 参数：box对象
    * 返回值：Bool
    */
    func shouldAcceptContainer(box: CustomizeBox): Bool
    /**
    * 功能：处理box码流，返回相对应box的处理器
    * 参数：box box对象，payloadIn 输入码流
    * 返回值：IheifHandler
    */
    func processBox(box: CustomizeBox, payload: ?Array<UInt8>): IheifHandler
    /**
    * 功能：处理box码流
    * 参数：box box对象，reader 输入码流
    * 返回值：Unit
    */
    func processContainer(box: CustomizeBox, reader: SequentialReader): Unit
}
/*
 * 类名 - HeifHandler 
 * 功能 - HeifHandler
 */
public abstract  class HeifHandler<T> <: IheifHandler where T <: HeifDirectory {
    /**
    * 功能：构造
    * 参数：metadata
    */
    public init(metadata: Metadata)
    /**
    * 功能：获取metadata属性
    */
    public prop metadata:Metadata
    /**
    * 功能：directory对象加入到metadat模型中
    * 参数：directory
    * 返回值：Unit
    */
    public func addDirectoryToMetadata(directory: T): Unit

}
/*
 * 类名 - HeifBoxHandler 
 * 功能 - HeifBoxHandler
 */
public class HeifBoxHandler <: HeifHandler<HeifDirectory>{
    /**
    * 功能：构造方法
    * 参数：metadata元数据模型
    */
    public init(metadata: Metadata) 
    /**
    * 功能：判断Box是否由此handler处理器处理
    * 参数：box对象
    * 返回值：Bool
    */
    public override func shouldAcceptBox(box: CustomizeBox): Bool 
    /**
    * 功能：判断Containter(包含其他box的box)是否由此handler处理器处理
    * 参数：box对象
    * 返回值：Bool
    */
    public override func shouldAcceptContainer(box: CustomizeBox): Bool 
    /**
    * 功能：处理box码流，返回相对应box的处理器
    * 参数：box box对象，payloadIn 输入码流
    * 返回值：IheifHandler
    */
    public override func processBox(box: CustomizeBox, payloadIn: ?Array<UInt8>): IheifHandler
    /**
    * 功能：处理box码流
    * 参数：box box对象，reader 输入码流
    * 返回值：Unit
    */
    public override func processContainer(box: CustomizeBox, reader: SequentialReader): Unit
}
/*
 * 类名 - HeifPictureHandler 
 * 功能 - HeifPictureHandler
 */
public class HeifPictureHandler <: HeifHandler<HeifDirectory>{
      /**
    * 功能：构造方法
    * 参数：metadata元数据模型
    */
    public init(metadata: Metadata) 
    /**
    * 功能：判断Box是否由此handler处理器处理
    * 参数：box对象
    * 返回值：Bool
    */
    public override func shouldAcceptBox(box: CustomizeBox): Bool 
    /**
    * 功能：判断Containter(包含其他box的box)是否由此handler处理器处理
    * 参数：box对象
    * 返回值：Bool
    */
    public override func shouldAcceptContainer(box: CustomizeBox): Bool 
    /**
    * 功能：处理box码流，返回相对应box的处理器
    * 参数：box box对象，payloadIn 输入码流
    * 返回值：IheifHandler
    */
    public override func processBox(box: CustomizeBox, payloadIn: ?Array<UInt8>): IheifHandler
    /**
    * 功能：处理box码流
    * 参数：box box对象，reader 输入码流
    * 返回值：Unit
    */
    public override func processContainer(box: CustomizeBox, reader: SequentialReader): Unit  
}
/*
 * 类名 - HeifDescriptor 
 * 功能 - HeifDescriptor
 */
public class HeifDescriptor <: TagDescriptor<HeifDirectory> {
    /**
    * 构造方法
    * 参数 HeifDirectory
    */
    public init(directory: HeifDirectory)
    /**
     * 功能：获取类名的字符串
     * 返回值 字符串格式的ClassName
     */
    public override func getClassName():String
    /**
     * 功能：获取TagType对应的Descriptor对象
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public override func getDescription(tagType: Int32): ?String
    /**
     * 功能：获取Pixel
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public func getPixelDescription(tagType: Int32): ?String
    /**
     * 功能：获取Rotation
     * 参数：tagType - Int32类型
     * 返回值：?String - 获取TagType对应的Descriptor对象
     */
    public func getRotationDescription(): ?String
}

/*
* 类名 - EpsDirectory 
* 功能 - EpsDirectory
*/
public class EpsDirectory <: Directory {
    /**
    * 功能：构造方法
    */
    public init()
    /**
    * 功能：获取tag名称
    */
    public override func getName(): String
    /**
    * 功能：获取类名
    */
    public override func getClassName(): String
}
/*
* 类名 - CustomizeBox 
* 功能 - box基类
*/
public open class CustomizeBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流
    */
    public init(reader: SequentialReader)
    /**
    * 功能：构造方法
    * 参数：box
    */
    public init(box: CustomizeBox)
    /**
     * 功能：toString
     * 返回值：String
     */
    public func toString(): String 
}
/*
* 类名 - ColourInformationBox 
* 功能 - ColourInformationBox
*/
public class ColourInformationBox <: CustomizeBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , box box对象,metadata 元数据模型
    */
    public init(reader: SequentialReader, box: CustomizeBox, metadata: Metadata)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory HeifDirectory
    */
    public func addMetadata(directory: HeifDirectory): Unit
}
/*
* 类名 - FileTypeBox 
* 功能 - FileTypeBox
*/
public class FileTypeBox <: CustomizeBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流 , box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory HeifDirectory
    */
    public func addMetadata(directory: HeifDirectory): Unit 

    public func getCompatibleBrands(): ArrayList<String> 
}
/*
* 类名 - FullBox 
* 功能 - FullBox
*/
public open class FullBox <: CustomizeBox {
    /**
    * 功能：构造方法
    * 参数：box box对象
    */
    public init(box: FullBox)
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox) 
}
/*
* 类名 - ImageRotationBox 
* 功能 - ImageRotationBox
*/
public class ImageRotationBox <: CustomizeBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
    /**
    * 功能：元数据模型增加Directory对象
    * 参数：directory HeifDirectory
    */
    public func addMetadata(directory: HeifDirectory): Unit
}
/*
* 类名 - ProtectionSchemeInfoBox 
* 功能 - ProtectionSchemeInfoBox
*/
class ProtectionSchemeInfoBox <: CustomizeBox{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
}
/*
* 类名 - OriginalFormatBox 
* 功能 - OriginalFormatBox
*/
class OriginalFormatBox <: CustomizeBox{
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
}
/*
* 类名 - AuxiliaryTypeProperty 
* 功能 - AuxiliaryTypeProperty
*/
public class AuxiliaryTypeProperty <: FullBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
}
/*
* 类名 - HandlerBox 
* 功能 - HandlerBox
*/
public class HandlerBox <: FullBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
    public func getHandlerType(): String
}
/*
* 类名 - ImageSpatialExtentsProperty 
* 功能 - ImageSpatialExtentsProperty
*/
public class ImageSpatialExtentsProperty <: FullBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
    public func addMetadata(directory: HeifDirectory): Unit
}
/*
* 类名 - ItemInfoBox 
* 功能 - ItemInfoBox
*/
public class ItemInfoBox <: FullBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
    public func getEntry(id: Int64): ?ItemInfoEntry
    public func addMetadata(directory:HeifDirectory): Unit
}
/*
* 类名 - ItemInfoEntry 
* 功能 - ItemInfoEntry
*/
public class ItemInfoEntry <: FullBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
    public func getItemType(): String
}
/*
* 类名 - ItemLocationBox 
* 功能 - ItemLocationBox
*/
public class ItemLocationBox <: FullBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
    public func getIntFromUnknownByte(variable: Int32, reader: SequentialReader): ?Int64 
    public func getExtents() : TreeSet<Extent>
}
/*
* 类名 - Extent 
* 功能 - Extent
*/
public class Extent <: Comparable<Extent> {
    public init(itemId: Int64, index: ?Int64, offset: Int64, length: Int64) 
    public func getOffset(): Int64 
    public func getLength(): Int64 
    public func getItemId(): Int64
    public func compare(extent: Extent): Ordering
}
/*
* 类名 - ItemProtectionBox 
* 功能 - ItemProtectionBox
*/
public class ItemProtectionBox <: FullBox {
    /**
    * 功能：构造方法
    * 参数：reader 输入码流，box box对象
    */
    public init(reader: SequentialReader, box: CustomizeBox)
}
```
#### 1.12.2 示例
```cangjie
import std.fs.*
import std.io.*
import metadata_extractor4cj.imaging.*

main () {
        var jpegPath:String = "./simple.heif"
        var f = File(jpegPath,Read);
        let dataArray:Array<Byte> = readToEnd(f)
        let inputStream:ByteBuffer = ByteBuffer(dataArray)
        var medatadata = HeifMetadataReader.readMetadata(inputStream);
        var directories = medatadata.getDirectories()
        println(f.info.path)
        for(directory in directories){
            for(tag in directory.getTags()){
                println("${tag.toString()}")
            } 
        }
}
```
执行结果如下：
```cangjie
[HEIF] Major Brand - heic
[HEIF] Minor Version - 0
[HEIF] Compatible Brands - mif1 heic
[HEIF] Width - 800 pixels
[HEIF] Height - 600 pixels
```

