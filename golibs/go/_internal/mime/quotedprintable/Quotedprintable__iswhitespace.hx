package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
function _isWhitespace(_b:go.GoUInt8):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L171"
        return ((_b == (32 : go.GoUInt8)) || (_b == (9 : go.GoUInt8)) : Bool);
    }
