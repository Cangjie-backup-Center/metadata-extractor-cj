/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

/**
 * 
 */
public class QuickTimeHandlerFactory {
    private static let HANDLER_METADATA_DIRECTORY = "mdir"

    private static let HANDLER_METADATA_DATA = "mdta"

    private static let HANDLER_SOUND_MEDIA = "soun"

    private static let HANDLER_VIDEO_MEDIA = "vide"

    private static let HANDLER_TIMECODE_MEDIA = "tmcd"

    private static let HANDLER_TEXT_MEDIA = "text"

    private static let HANDLER_SUBTITLE_MEDIA = "sbtl"

    private static let HANDLER_MUSIC_MEDIA = "musi"

    private var caller: IQuickTimeHandler = unsafe { zeroValue<IQuickTimeHandler>() }

    public init(caller: IQuickTimeHandler) {
        this.caller = caller
    }

    public func getHandler(handlertypeIn: ?String, metadata: Metadata, context: QuickTimeContext):IQuickTimeHandler {
        if(let Some(handlertype) <- handlertypeIn){
            match(handlertype){
                case "mdir" => return QuickTimeDirectoryHandler(metadata)
                case "mdta" => return QuickTimeDataHandler(metadata)
                case "soun" => return QuickTimeSoundHandler(metadata, context)
                case "vide" => return QuickTimeVideoHandler(metadata, context)
                case "tmcd" => return QuickTimeTimecodeHandler(metadata, context)
                case "text" => return QuickTimeTextHandler(metadata, context)
                case "sbtl" => return QuickTimeSubtitleHandler(metadata, context)
                case "musi" => return QuickTimeMusicHandler(metadata, context)
                case _ => return this.caller
            }
        }
        return this.caller
    }
}
