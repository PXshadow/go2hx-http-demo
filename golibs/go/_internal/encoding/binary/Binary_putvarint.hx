package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function putVarint(_buf:go.Slice<go.GoUInt8>, _x:go.GoInt64):go.GoInt {
        var _ux = ((_x : go.GoUInt64) << (1i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L104"
        if ((_x < (0i64 : go.GoInt64) : Bool)) {
            _ux = (-1 ^ _ux);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L107"
        return go._internal.encoding.binary.Binary_putuvarint.putUvarint(_buf, _ux);
    }
