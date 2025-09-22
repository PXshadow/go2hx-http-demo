package go._internal.net.http.internal;
import go._internal.errors.Errors;
import go._internal.bufio.Bufio;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.fmt.Fmt;
function _trimTrailingWhitespace(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L152"
        while ((((_b.length) > (0 : go.GoInt) : Bool) && go._internal.net.http.internal.Internal__isasciispace._isASCIISpace(_b[((_b.length) - (1 : go.GoInt) : go.GoInt)]) : Bool)) {
            _b = (_b.__slice__(0, ((_b.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/internal/chunked.go#L155"
        return _b;
    }
