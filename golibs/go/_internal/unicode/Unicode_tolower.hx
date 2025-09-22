package go._internal.unicode;
function toLower(_r:go.GoInt32):go.GoInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L266"
        if ((_r <= (127 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L267"
            if ((((65 : go.GoInt32) <= _r : Bool) && (_r <= (90 : go.GoInt32) : Bool) : Bool)) {
                _r = (_r + ((32 : go.GoInt32)) : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L270"
            return _r;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L272"
        return go._internal.unicode.Unicode_to.to((1 : go.GoInt), _r);
    }
