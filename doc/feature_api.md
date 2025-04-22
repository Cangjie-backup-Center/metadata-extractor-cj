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

约束：
1. 全部类型不支持xmp元数据
2. JPEG类型不支持exif和jiff元数据
3. PNG类型icc元数据部分已支持（以invalid-iCCP-missing-adler32-checksum.png为例，和Java对标库比较，会多提取Red TRC，Green TRC，Blue TRC三个无效字段）
4. Mp4类型不支持uuidbox(缺少Exif和Photoshop解析器)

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
```

#### 1.1.2 示例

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

