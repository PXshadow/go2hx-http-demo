package go._internal.hash.crc32;
import go._internal.errors.Errors;
function checksumIEEE(_data:go.Slice<go.GoUInt8>):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L251"
        go._internal.hash.crc32.Crc32__ieeeonce._ieeeOnce.do_(go._internal.hash.crc32.Crc32__ieeeinit._ieeeInit);
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L252"
        return go._internal.hash.crc32.Crc32__updateieee._updateIEEE((0u32 : go.GoUInt32), _data);
    }
