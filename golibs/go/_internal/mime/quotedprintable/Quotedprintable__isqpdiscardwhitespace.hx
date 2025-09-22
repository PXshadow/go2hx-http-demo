package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
function _isQPDiscardWhitespace(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L58"
        {
            final __value__ = _r;
            if (__value__ == ((10 : go.GoInt32)) || __value__ == ((13 : go.GoInt32)) || __value__ == ((32 : go.GoInt32)) || __value__ == ((9 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L60"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/reader.go#L62"
        return false;
    }
