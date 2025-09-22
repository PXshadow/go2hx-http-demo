package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _readUint32(_b:go.Slice<go.GoUInt8>):go.GoUInt32 {
        _b[(3 : go.GoInt)];
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L206"
        return ((((_b[(3 : go.GoInt)] : go.GoUInt32) | ((_b[(2 : go.GoInt)] : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_b[(1 : go.GoInt)] : go.GoUInt32) << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32) | ((_b[(0 : go.GoInt)] : go.GoUInt32) << (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
    }
