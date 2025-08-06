/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package ohos_app_cangjie_entry
internal import ohos.base.*
internal import ohos.component.*
import kit.UIKit.*
import ohos.state_macro_manage.*

@Entry
@Component
class Png {

    let filePath:String = "/data/storage/el1/bundle/entry/resources/resfile/picture/dotnet-256x256-alpha-palette.png"
    var arr:Array<String> = DataReader.readMetaData(filePath)
    func build() {
            DataReader.dataToLayOut(arr)
        }
}

