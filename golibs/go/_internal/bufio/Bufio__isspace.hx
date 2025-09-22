package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
function _isSpace(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L370"
        if ((_r <= (255 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L372"
            {
                final __value__ = _r;
                if (__value__ == ((32 : go.GoInt32)) || __value__ == ((9 : go.GoInt32)) || __value__ == ((10 : go.GoInt32)) || __value__ == ((11 : go.GoInt32)) || __value__ == ((12 : go.GoInt32)) || __value__ == ((13 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L374"
                    return true;
                } else if (__value__ == ((133 : go.GoInt32)) || __value__ == ((160 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L376"
                    return true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L378"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L381"
        if ((((8192 : go.GoInt32) <= _r : Bool) && (_r <= (8202 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L382"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L384"
        {
            final __value__ = _r;
            if (__value__ == ((5760 : go.GoInt32)) || __value__ == ((8232 : go.GoInt32)) || __value__ == ((8233 : go.GoInt32)) || __value__ == ((8239 : go.GoInt32)) || __value__ == ((8287 : go.GoInt32)) || __value__ == ((12288 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L386"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bufio/scan.go#L388"
        return false;
    }
