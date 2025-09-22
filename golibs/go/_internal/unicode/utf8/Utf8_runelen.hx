package go._internal.unicode.utf8;
function runeLen(_r:go.GoInt32):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L322"
        if ((_r < (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L324"
            return (-1 : go.GoInt);
        } else if ((_r <= (127 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L326"
            return (1 : go.GoInt);
        } else if ((_r <= (2047 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L328"
            return (2 : go.GoInt);
        } else if ((((55296 : go.GoInt32) <= _r : Bool) && (_r <= (57343 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L330"
            return (-1 : go.GoInt);
        } else if ((_r <= (65535 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L332"
            return (3 : go.GoInt);
        } else if ((_r <= (1114111 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L334"
            return (4 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L336"
        return (-1 : go.GoInt);
    }
