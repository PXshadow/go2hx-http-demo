package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function decodeString(_s:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        var _src = (_s : go.Slice<go.GoUInt8>);
        var __tmp__ = go._internal.encoding.hex.Hex_decode.decode(_src, _src), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L123"
        return { _0 : (_src.__slice__(0, _n) : go.Slice<go.GoUInt8>), _1 : _err };
    }
