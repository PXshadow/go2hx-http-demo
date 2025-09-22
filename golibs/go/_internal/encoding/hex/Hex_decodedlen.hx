package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
function decodedLen(_x:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L68"
        return (_x / (2 : go.GoInt) : go.GoInt);
    }
