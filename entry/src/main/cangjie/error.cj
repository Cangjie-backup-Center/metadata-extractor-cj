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
class Error {

    func build() {
            Column(){
                Text("An exception occurred in the program. Please try again")
                    .lineHeight(25)
                    .fontSize(12)
                    .border(width: 1.px)
                    .padding(10)
            }
        }
}

