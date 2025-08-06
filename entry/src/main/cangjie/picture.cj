/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.router.Router
import ohos.image.Component
import ohos.bundle_manager.DataItem
import std.collection.ArrayList
import kit.UIKit.*
import ohos.state_macro_manage.*

@Entry
@Component
class Picture {
    let arr =["Gif","Ico","Pcx","Png","Bmp","Webp","Psd","Jpeg"]
    func build() {
        Stack(Alignment.TopStart){
            Column() {
                List( space: 20, initialIndex: 0 ) {
                    ForEach(this.arr, itemGeneratorFunc: {item:String,_:Int64 =>
                            ListItem() {
                                Button("${item}")
                                    .width(80.percent)
                                    .height(40)
                                    .fontSize(16)
                                    .shape(ShapeType.Capsule)
                                    .backgroundColor(0x317aff)
                                    .margin(5.percent)
                                    .onClick { _ =>
                                        Router.push(url: "${item}")
                                    }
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
}