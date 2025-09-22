package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function encodedLen(_n:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L38"
        return (_n * (2 : go.GoInt) : go.GoInt);
    }
