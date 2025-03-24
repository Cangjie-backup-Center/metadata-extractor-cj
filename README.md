<div align="center">
<h1>metadata-extractor-cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.59.6-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-90.3%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

metadata-extractor-cj 用于从媒体文件中读取元数据。它可以处理多种文件格式，如 JPEG、TIFF、GIF、BMP 和 RAW（CRW/CR2/NEF/RW2/ORF）等，并提取这些文件中包含的各种元数据信息


### 特性

- 🚀 支持JPEG元数据提取功能

- 🚀 支持PNG元数据提取功能


## 软件架构

### 源码目录

```shell
.
├── doc
│   ├── assets
│   └── feature_api.md
├── src
│   ├── imaging
│   ├── lang
│   ├── metadata
│   └── tools
├── test
│    ├── HLT
│    └── LLT
├── CHANGELOG.md
├── LICENSE.txt
├── cjpm.toml
├── README.md
└── README.OpenSource
```

- `doc`  文档目录，用于存API接口文档
- `src`  是库源码目录
- `test` 存放 HLT 测试用例、LLT 自测用例

### 接口说明

主要类和函数接口说明详见 [API](./doc/feature_api.md)

## 使用说明

### 编译构建

```shell
cjpm update 
cjpm build
```

### 执行用例
编译用例并执行，步骤如下：

#### 1. 进入 metadata-extractor-cj/test/ 目录下创建 tmp 文件夹，然后编译测试用例
```shell
cd metadata-extractor-cj/test/
mkdir tmp
cjc  --import-path xxxxx/metadata-extractor-cj/target/release  -L xxxxx/metadata-extractor-cj/target/release/metadataExtractor4cj -L xxxxx/metadata-extractor-cj/target/release/zlib4cj -L xxxxx/metadata-extractor-cj/target/release/charset4cj -l charset4cj.charset -l metadataExtractor4cj.metadata.jpeg -l metadataExtractor4cj -l metadataExtractor4cj.metadata -l metadataExtractor4cj.metadata.file -l metadataExtractor4cj.metadata.icc -l charset4cj.charset.encoding -l metadataExtractor4cj.tools -l charset4cj.charset.traditionchinese -l charset4cj.charset.simplechinese -l metadataExtractor4cj.metadata.png -l zlib4cj -l charset4cj.charset.singlebyte -l metadataExtractor4cj.imaging -l charset4cj.charset.exception -l charset4cj.charset.korean -l charset4cj.charset.japanese -l charset4cj.charset.unicode -l charset4cj -l metadataExtractor4cj.lang  LLT/test.cj -o tmp/test.cj.out --test
```

### 功能示例
#### JPEG元数据提取功能

```cangjie
import std.fs.*
import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*
import std.process.*

main () {
    var jpegPath:String = "./crash01.jpg"
    var f = File(jpegPath,Read);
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
[JPEG] Image Height - 66 pixels
[JPEG] Image Width - 100 pixels
[JPEG] Number of Components - 3
[JPEG] Component 1 - Y component: Quantization table 0, Sampling factors 2 horiz/2 vert
[JPEG] Component 2 - Cb component: Quantization table 1, Sampling factors 1 horiz/1 vert
[JPEG] Component 3 - Cr component: Quantization table 1, Sampling factors 1 horiz/1 vert
[JpegComment] JPEG Comment - ACD Systems Digital Imaging
[Huffman] Number of Tables - 4 Huffman tables
[File Type] Detected File Type Name - JPEG
[File Type] Detected File Type Long Name - Joint Photographic Experts Group
[File Type] Detected MIME Type - image/jpeg
[File Type] Expected File Name Extension - jpg
[File] File Name - crash01.jpg
[File] File Size - 2338 bytes
[File] File Modified Date - 星期三 三月 19 10:46:17 GMT+8 2025
```

#### PNG元数据提取功能

```cangjie
import std.fs.*
import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*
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

## 开源协议

本项目基于 [Apache License 2.0](./LICENSE) ，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。