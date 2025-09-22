package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
function _isASCIISpace(_b:go.GoUInt8):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L159"
        return (((_b == ((32 : go.GoUInt8)) || _b == ((9 : go.GoUInt8)) : Bool) || _b == ((10 : go.GoUInt8)) : Bool) || (_b == (13 : go.GoUInt8)) : Bool);
    }
