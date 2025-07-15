/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap3/qtff3.html#//apple_ref/doc/uid/TP40000939-CH205-BBCBEAGJ
 *
 * @author Payton Garland
 */
public class TimecodeInformationMediaAtom <: FullAtom {
    var textFont: Int32 = 0

    var textFace: Int32 = 0

    var textSize: Int32 = 0

    var textColor: Array<Int32>

    var backgroundColor: Array<Int32>

    var fontName: String

    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        textFont = Int32(reader.getInt16())
        textFace = Int32(reader.getInt16())
        textSize = Int32(reader.getInt16())
        reader.skip(2)
        textColor = [reader.getUInt16(), reader.getUInt16(), reader.getUInt16()]
        backgroundColor = [reader.getUInt16(), reader.getUInt16(), reader.getUInt16()]
        fontName = reader.getString(Int32(reader.getUInt8()))
    }

    public func addMetadata(directory: QuickTimeTimecodeDirectory): Unit {
        directory.setInt(QuickTimeTimecodeDirectory.TAG_TEXT_FONT, textFont)
        match (textFace) {
            case 0x0001 => directory.setString(QuickTimeTimecodeDirectory.TAG_TEXT_FACE, "Bold")
            case 0x0002 => directory.setString(QuickTimeTimecodeDirectory.TAG_TEXT_FACE, "Italic")
            case 0x0004 => directory.setString(QuickTimeTimecodeDirectory.TAG_TEXT_FACE, "Underline")
            case 0x0008 => directory.setString(QuickTimeTimecodeDirectory.TAG_TEXT_FACE, "Outline")
            case 0x0010 => directory.setString(QuickTimeTimecodeDirectory.TAG_TEXT_FACE, "Shadow")
            case 0x0020 => directory.setString(QuickTimeTimecodeDirectory.TAG_TEXT_FACE, "Condense")
            case 0x0040 => directory.setString(QuickTimeTimecodeDirectory.TAG_TEXT_FACE, "Extend")
            case _ => ()
        }
        directory.setInt(QuickTimeTimecodeDirectory.TAG_TEXT_SIZE, textSize)
        directory.setIntArray(QuickTimeTimecodeDirectory.TAG_TEXT_COLOR, textColor)
        directory.setIntArray(QuickTimeTimecodeDirectory.TAG_BACKGROUND_COLOR, backgroundColor)
        directory.setString(QuickTimeTimecodeDirectory.TAG_FONT_NAME, fontName)
    }
}
