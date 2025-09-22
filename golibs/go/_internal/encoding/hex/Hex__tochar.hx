package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function _toChar(_b:go.GoUInt8):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L238"
        if (((_b < (32 : go.GoUInt8) : Bool) || (_b > (126 : go.GoUInt8) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L239"
            return (46 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L241"
        return _b;
    }
