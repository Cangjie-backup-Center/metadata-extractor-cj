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
    public func readMetadata(file:File: ): Metadata

    /**
     * 从InputStream读取元数据。
     *
     * 参数 in - 可以从中读取文件数据的流。流必须位于文件数据的开头。
     * 返回值 metadata - 填充的元数据对象，包含具有值的标记的目录.
     */
    public func readMetadata(in: InputStream): Metadata    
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
     * 参数 
     * 返回值 
     */
    public func getDirectoriesOfType<T>(Type: ClassTypeInfo): Collection<T> where T <: Directory
    /**
     * 返回此Metadata集合中的目录计数。。
     *
     * 参数 
     * 返回值 
     */
    public func getDirectoryCount(): Int64
    /**
     * 从Metadata中根据元数据类型获取第一个Directory对象。
     *
     * 参数 Directory的子类
     * 返回值 
     */
    public func getFirstDirectoryOfType<T>(Type: ClassTypeInfo): ?T where T <: Directory
    /**
     * 判断此元数据对象中是否存在给定目录类型的对象。。
     *
     * 参数 
     * 返回值 
     */
    public func containsDirectoryOfType(Type: ClassTypeInfo): Bool
    /**
     * 读取元数据值期间是否报告了任何错误。
     *
     * 参数 
     * 返回值 
     */
    public func hasErrors(): Bool
}
/*
 * 类名 - Tag
 * 功能 - 元数据的最小颗粒对象，标记Directory目录对象，提供获取该值的方法
 */
public class Tag {
    /**
     * 获取类型的Int32数值。
     *
     * 参数 
     * 返回值 
     */
    public func getTagType(): Int32
    /**
     * 获取类型的Int32数值十六进制表现。
     *
     * 参数 
     * 返回值 
     */
    public func getTagTypeHex(): String
    /**
     * 获取TagType对应的Descriptor对象。
     *
     * 参数 
     * 返回值 
     */
    public func getDescription(): String
    /**
     * 判断Directory是否有Tag名字。
     *
     * 参数 
     * 返回值 
     */
    public func hasTagName(): Bool
    /**
     * 获取Tag名称。
     *
     * 参数 
     * 返回值 
     */
    public func getTagName(): String
    /**
     * 获取Directory名称。
     *
     * 参数 
     * 返回值 
     */
    public func getDirectoryName(): String
    /**
     * 获取Directory名称（Directory）+tag名称（TagName）+目录标签值（Descriptor）。
     *
     * 参数 
     * 返回值 
     */
    public func toString(): String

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

### 1.1 支持PNG元数据提取功能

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


