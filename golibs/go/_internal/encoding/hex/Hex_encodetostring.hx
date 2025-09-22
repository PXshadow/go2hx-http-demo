package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function encodeToString(_src:go.Slice<go.GoUInt8>):go.GoString {
        var _dst = (new go.Slice<go.GoUInt8>((go._internal.encoding.hex.Hex_encodedlen.encodedLen((_src.length)) : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L108"
        go._internal.encoding.hex.Hex_encode.encode(_dst, _src);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L109"
        return (_dst : go.GoString)?.__copy__();
    }
