package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _containsRune(_s:go.GoString, _r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L935"
        if (_s != null) for (__0 => _c in _s) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L936"
            if (_c == (_r)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L937"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L940"
        return false;
    }
