package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function appendUvarint(_buf:go.Slice<go.GoUInt8>, _x:go.GoUInt64):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L42"
        while ((_x >= (128i64 : go.GoUInt64) : Bool)) {
            _buf = (_buf.__append__(((_x : go.GoUInt8) | (128 : go.GoUInt8) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _x = (_x >> ((7i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L46"
        return (_buf.__append__((_x : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
