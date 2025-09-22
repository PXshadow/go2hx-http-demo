package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
function _isSeparator(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L763"
        if ((_r <= (127 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L764"
            if ((((48 : go.GoInt32) <= _r : Bool) && (_r <= (57 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L766"
                return false;
            } else if ((((97 : go.GoInt32) <= _r : Bool) && (_r <= (122 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L768"
                return false;
            } else if ((((65 : go.GoInt32) <= _r : Bool) && (_r <= (90 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L770"
                return false;
            } else if (_r == ((95 : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L772"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L774"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L777"
        if ((go._internal.unicode.Unicode_isletter.isLetter(_r) || go._internal.unicode.Unicode_isdigit.isDigit(_r) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L778"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/bytes/bytes.go#L781"
        return go._internal.unicode.Unicode_isspace.isSpace(_r);
    }
