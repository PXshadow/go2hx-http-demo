package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function uvarint(_buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt64; var _1 : go.GoInt; } {
        var _x:go.GoUInt64 = (0 : go.GoUInt64);
        var _s:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L72"
        if (_buf != null) for (_i => _b in _buf) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L73"
            if (_i == ((10 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L76"
                return { _0 : (0i64 : go.GoUInt64), _1 : -((_i + (1 : go.GoInt) : go.GoInt)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L78"
            if ((_b < (128 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L79"
                if (((_i == (9 : go.GoInt)) && (_b > (1 : go.GoUInt8) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L80"
                    return { _0 : (0i64 : go.GoUInt64), _1 : -((_i + (1 : go.GoInt) : go.GoInt)) };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L82"
                return { _0 : (_x | ((_b : go.GoUInt64) << _s : go.GoUInt64) : go.GoUInt64), _1 : (_i + (1 : go.GoInt) : go.GoInt) };
            };
            _x = (_x | ((((_b & (127 : go.GoUInt8) : go.GoUInt8) : go.GoUInt64) << _s : go.GoUInt64)) : go.GoUInt64);
            _s = (_s + ((7u32 : go.GoUInt)) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L87"
        return { _0 : (0i64 : go.GoUInt64), _1 : (0 : go.GoInt) };
    }
