/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

import metadata_extractor4cj.imaging.*
import metadata_extractor4cj.metadata.*
import std.fs.*
import std.fs.File as stdFile
import std.collection.ArrayList
import ohos.observer.RouterPageState
import ohos.hilog.Hilog
import ohos.state_macro_manage.Builder

class DataReader{

    public static func readMetaData(filePath:String):Array<String>{
        var data:ArrayList<String> = ArrayList<String>()
        let file:stdFile = stdFile(filePath,Read)
        try {
            var metadata = ImageMetadataReader.readMetadata(file)
            data.add("filename:${file.info.name}")
            var directories = metadata.getDirectories()
            for(directory in directories){
                for(tag in directory.getTags()){
                    //Hilog.info(0x000000,"data",tag.toString())
                    data.add(tag.toString())
                }
            }
        }catch(e:Exception){
            Hilog.error(0x000000,"e",e.toString())
            Router.push(url:"error")
        }
        return data.toArray()
    }
    
    @Builder
    public static func dataToLayOut(arr:Array<String>){
        Column() {
                List( space: 20, initialIndex: 0 ) {
                    ForEach(arr, itemGeneratorFunc: {item:String,_:Int64 =>
                            ListItem() {
                                Text("${item}")
                                    .width(80.percent)
                                    .fontSize(16)
                                    .textOverflow(TextOverflow.None)
                            }
                            })
                }.id("list")
                .listDirection(Axis.Vertical) // 排列方向
                .scrollBar(BarState.Off)
                //.friction(0.6)
                .divider(strokeWidth: 2.px, color: Color(0xFFFFFF), startMargin: 1.px, endMargin: 1.px) // 每行之间的分界线
                .edgeEffect(EdgeEffect.Spring) // 边缘效果设置为Spring
                .onScrollIndex({firstIndex: Int32, lastIndex: Int32 =>
                        BaseLog.info("first" + firstIndex.toString())
                        BaseLog.info("last" + lastIndex.toString())
                      })
                .width(90.percent)
                }
            .width(100.percent)
            .height(100.percent)
            .backgroundColor(0xDCDCDC)
            .padding(top: 100.px )
    }
}