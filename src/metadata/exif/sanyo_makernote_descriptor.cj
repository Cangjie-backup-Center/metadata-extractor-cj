/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public class SanyoMakernoteDescriptor <: TagDescriptor<SanyoMakernoteDirectory> {
    public init(directory: SanyoMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0201 => return getSanyoQualityDescription()
            case 0x0202 => return getMacroDescription()
            case 0x0204 => return getDigitalZoomDescription()
            case 0x020e => return getSequentialShotDescription()
            case 0x020f => return getWideRangeDescription()
            case 0x0210 => return getColorAdjustmentModeDescription()
            case 0x0213 => return getQuickShotDescription()
            case 0x0214 => return getSelfTimerDescription()
            case 0x0216 => return getVoiceMemoDescription()
            case 0x0217 => return getRecordShutterReleaseDescription()
            case 0x0218 => return getFlickerReduceDescription()
            case 0x0219 => return getOptimalZoomOnDescription()
            case 0x021b => return getDigitalZoomOnDescription()
            case 0x021d => return getLightSourceSpecialDescription()
            case 0x021e => return getResavedDescription()
            case 0x021f => return getSceneSelectDescription()
            case 0x0224 => return getSequenceShotIntervalDescription()
            case 0x0225 => return getFlashModeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getSanyoQualityDescription(): ?String {
        let value = _directory.getInteger(SanyoMakernoteDirectory.TAG_SANYO_QUALITY) ?? return None
        match (value) {
            case 0x0 => return "Normal/Very Low"
            case 0x1 => return "Normal/Low"
            case 0x2 => return "Normal/Medium Low"
            case 0x3 => return "Normal/Medium"
            case 0x4 => return "Normal/Medium High"
            case 0x5 => return "Normal/High"
            case 0x6 => return "Normal/Very High"
            case 0x7 => return "Normal/Super High"
            case 0x100 => return "Fine/Very Low"
            case 0x101 => return "Fine/Low"
            case 0x102 => return "Fine/Medium Low"
            case 0x103 => return "Fine/Medium"
            case 0x104 => return "Fine/Medium High"
            case 0x105 => return "Fine/High"
            case 0x106 => return "Fine/Very High"
            case 0x107 => return "Fine/Super High"
            case 0x200 => return "Super Fine/Very Low"
            case 0x201 => return "Super Fine/Low"
            case 0x202 => return "Super Fine/Medium Low"
            case 0x203 => return "Super Fine/Medium"
            case 0x204 => return "Super Fine/Medium High"
            case 0x205 => return "Super Fine/High"
            case 0x206 => return "Super Fine/Very High"
            case 0x207 => return "Super Fine/Super High"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    private func getMacroDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_MACRO, ["Normal", "Macro", "View", "Manual"])
    }

    private func getDigitalZoomDescription(): ?String {
        return getDecimalRational(SanyoMakernoteDirectory.TAG_DIGITAL_ZOOM, 3)
    }

    private func getSequentialShotDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_SEQUENTIAL_SHOT,
            ["None", "Standard", "Best", "Adjust Exposure"])
    }

    private func getWideRangeDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_WIDE_RANGE, ["Off", "On"])
    }

    private func getColorAdjustmentModeDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_COLOR_ADJUSTMENT_MODE, ["Off", "On"])
    }

    private func getQuickShotDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_QUICK_SHOT, ["Off", "On"])
    }

    private func getSelfTimerDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_SELF_TIMER, ["Off", "On"])
    }

    private func getVoiceMemoDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_VOICE_MEMO, ["Off", "On"])
    }

    private func getRecordShutterReleaseDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_RECORD_SHUTTER_RELEASE,
            ["Record while down", "Press start, press stop"])
    }

    private func getFlickerReduceDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_FLICKER_REDUCE, ["Off", "On"])
    }

    private func getOptimalZoomOnDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_OPTICAL_ZOOM_ON, ["Off", "On"])
    }

    private func getDigitalZoomOnDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_DIGITAL_ZOOM_ON, ["Off", "On"])
    }

    private func getLightSourceSpecialDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_LIGHT_SOURCE_SPECIAL, ["Off", "On"])
    }

    private func getResavedDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_RESAVED, ["No", "Yes"])
    }

    private func getSceneSelectDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_SCENE_SELECT,
            ["Off", "Sport", "TV", "Night", "User 1", "User 2", "Lamp"])
    }

    private func getSequenceShotIntervalDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_SEQUENCE_SHOT_INTERVAL,
            ["5 frames/sec", "10 frames/sec", "15 frames/sec", "20 frames/sec"])
    }

    private func getFlashModeDescription(): ?String {
        return getIndexedDescription(SanyoMakernoteDirectory.TAG_FLASH_MODE, ["Auto", "Force", "Disabled", "Red eye"])
    }
}
