# metadata-extractor-cj 库

## 介绍

metadata-extractor-cj 用于从媒体文件中读取元数据。它可以处理多种文件格式，如 JPEG、TIFF、GIF、BMP 和 RAW（CRW/CR2/NEF/RW2/ORF）等，并提取这些文件中包含的各种元数据信息


前置条件：NA 

场景：
1. 支持JPEG元数据提取功能
2. 支持PNG元数据提取功能
约束：
1. 全部类型不支持xmp元数据
2. JPEG类型不支持exif和jiff元数据
3. PNG类型icc元数据部分已支持（以invalid-iCCP-missing-adler32-checksum.png为例，和Java对标库比较，会多提取Red TRC，Green TRC，Blue TRC三个无效字段）  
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


