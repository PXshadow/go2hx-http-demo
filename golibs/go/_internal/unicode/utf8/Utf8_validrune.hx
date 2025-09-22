package go._internal.unicode.utf8;
function validRune(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L576"
        if ((((0 : go.GoInt32) <= _r : Bool) && (_r < (55296 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L578"
            return true;
        } else if ((((57343 : go.GoInt32) < _r : Bool) && (_r <= (1114111 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L580"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L582"
        return false;
    }
