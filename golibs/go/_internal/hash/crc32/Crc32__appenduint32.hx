package go._internal.hash.crc32;
import go._internal.errors.Errors;
function _appendUint32(_b:go.Slice<go.GoUInt8>, _x:go.GoUInt32):go.Slice<go.GoUInt8> {
        var _a = (new go.GoArray<go.GoUInt8>(4, 4, ...[((_x >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_x >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_x >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_x : go.GoUInt8)]).__setNumber32__() : go.GoArray<go.GoUInt8>)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/hash/crc32/crc32.go#L201"
        return (_b.__append__(...((_a.__slice__(0) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
