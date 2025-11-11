/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

public class Mp4UuidBoxHandler <: Mp4Handler<Mp4UuidBoxDirectory> {
    private static let _uuidLookup: ByteTrie<UuidType>

    static init() {
        _uuidLookup = ByteTrie<UuidType>()
        _uuidLookup.addPath(UuidType.Exif, [5, 55, 205, 171, 157, 12, 68, 49, 167, 40, 162, 86, 33, 130, 86, 62])
        _uuidLookup.addPath(UuidType.PhotoshopImageResources, [44, 76, 1, 0, 133, 4, 64, 171, 160, 62, 86, 33, 76, 122, 223, 239])
        _uuidLookup.addPath(UuidType.IptcIim, [51, 199, 164, 210, 189, 47, 67, 35, 160, 170, 154, 131, 184, 171, 163, 56])
        _uuidLookup.addPath(UuidType.PiffTrackEncryptionBox, [137, 116, 247, 246, 101, 207, 81, 83, 132, 207, 112, 88, 152, 189, 84, 84])
        _uuidLookup.addPath(UuidType.GeoJp2WorldFileBox, [150, 171, 247, 247, 216, 152, 67, 130, 167, 174, 132, 158, 52, 69, 24, 89])
        _uuidLookup.addPath(UuidType.PiffSampleEncryptionBox, [162, 57, 83, 82, 90, 155, 76, 212, 162, 68, 100, 154, 188, 228, 215])
        _uuidLookup.addPath(UuidType.GeoJp2GeoTiffBox, [177, 75, 247, 247, 8, 53, 75, 131, 165, 174, 130, 189, 215, 210, 202])
        _uuidLookup.addPath(UuidType.Xmp, [190, 127, 203, 203, 154, 177, 66, 232, 156, 203, 156, 188, 156, 188, 203, 172])
        _uuidLookup.addPath(UuidType.PiffProtectionSystemSpecificHeaderBox, [208, 138, 79, 24, 16, 243, 75, 130, 190, 202, 130, 188, 218, 205])
    }

    public init(metadata: Metadata) {
        super(metadata)
    }

    protected override func getDirectory(): Mp4UuidBoxDirectory {
        return Mp4UuidBoxDirectory()
    }

    public override func shouldAcceptBox(typeId: String): Bool {
        return typeId == Mp4BoxTypes.BOX_USER_DEFINED
    }

    public override func shouldAcceptContainer(typeId: String): Bool {
        _ = typeId
        return false
    }

    public override func processBox(typeId: String, payload: ?Array<UInt8>, boxSize: Int64, context: ?Mp4Context): IMp4Handler {
        _ = typeId
        _ = boxSize
        _ = context
        if (let Some(v) <- payload && v.size >= 16) {
            let uuidType = _uuidLookup.find(v)
            match (uuidType) {
                case UuidType.Exif =>
                    ExifReader().extract(ByteArrayReader(v, 16), metadata, 0, directory)
                case UuidType.IptcIim =>
                    IptcReader().extract(SequentialByteArrayReader(v, 16), metadata, Int64(v.size) - 16, directory)
                case UuidType.PhotoshopImageResources =>
                    PhotoshopReader().extract(SequentialByteArrayReader(v, 16), Int64(v.size) - 16, metadata, directory)
                case _ =>
                    let reader: SequentialReader = SequentialByteArrayReader(v)
                    let usertype = getUuid(reader.getBytes(16));
                    let userData = reader.getBytes(reader.available());
                    directory.setString(Mp4UuidBoxDirectory.TAG_UUID, usertype)
                    directory.setByteArray(Mp4UuidBoxDirectory.TAG_USER_DATA, userData)
            }
        }
        return this
    }

    private static func getUuid(bytes: Array<UInt8>): String {
        let hexArray = "0123456789abcdef".toArray()
        var hexBuilder:StringBuilder = StringBuilder()
        for(value in bytes){
            var unsignedValue = value & 0xFF
            var high = Int64((unsignedValue >> 4) & 0x0F)
            var low = Int64(unsignedValue & 0x0F)
            var tmp = StringBuilder()
            tmp.append(hexArray[high])
            tmp.append(hexArray[low])
            hexBuilder.append(tmp.toString())
        }
        let hexStr = hexBuilder.toString()
        var hexRes = StringBuilder()
        hexRes.append(hexStr[0..8])
        hexRes.append("_")
        hexRes.append(hexStr[8..12])
        hexRes.append("_")
        hexRes.append(hexStr[12..16])
        hexRes.append("_")
        hexRes.append(hexStr[16..20])
        hexRes.append("_")
        hexRes.append(hexStr[20..32])
        hexRes.append("_")
        return hexRes.toString()
    }
}


enum UuidType {
        Unknown|
        Exif|                                  // 0537cdab-9d0c-4431-a72a-fa561f2a113e
        PhotoshopImageResources|               // 2c4c0100-8504-40b9-a03e-562148d6dfeb
        IptcIim|                               // 33c7a4d2-b81d-4723-a0ba-f1a3e097ad38
        PiffTrackEncryptionBox|                // 8974dbce-7be7-4c51-84f9-7148f9882554
        GeoJp2WorldFileBox|                    // 96a9f1f1-dc98-402d-a7ae-d68e34451809
        PiffSampleEncryptionBox|               // a2394f52-5a9b-4f14-a244-6c427c648df4
        GeoJp2GeoTiffBox|                      // b14bf8bd-083d-4b43-a5ae-8cd7d5a6ce03
        Xmp|                                   // be7acfcb-97a9-42e8-9c71-999491e3afac
        PiffProtectionSystemSpecificHeaderBox // d08a4f18-10f3-4a82-b6c8-32d8aba183d3
}
