package go._internal.unicode;
function isDigit(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/digit.go#L9"
        if ((_r <= (255 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/digit.go#L10"
            return (((48 : go.GoInt32) <= _r : Bool) && (_r <= (57 : go.GoInt32) : Bool) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/digit.go#L12"
        return go._internal.unicode.Unicode__isexcludinglatin._isExcludingLatin(go._internal.unicode.Unicode_digit.digit, _r);
    }
