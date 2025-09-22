package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function encode(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):go.GoInt {
        var _j = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L46"
        if (_src != null) for (__0 => _v in _src) {
            _dst[(_j : go.GoInt)] = ("0123456789abcdef" : go.GoString)[((_v >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)];
            _dst[(_j + (1 : go.GoInt) : go.GoInt)] = ("0123456789abcdef" : go.GoString)[((_v & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)];
            _j = (_j + ((2 : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L51"
        return ((_src.length) * (2 : go.GoInt) : go.GoInt);
    }
