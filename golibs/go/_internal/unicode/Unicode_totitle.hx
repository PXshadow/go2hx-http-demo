package go._internal.unicode;
function toTitle(_r:go.GoInt32):go.GoInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L277"
        if ((_r <= (127 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L278"
            if ((((97 : go.GoInt32) <= _r : Bool) && (_r <= (122 : go.GoInt32) : Bool) : Bool)) {
                _r = (_r - ((32 : go.GoInt32)) : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L281"
            return _r;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L283"
        return go._internal.unicode.Unicode_to.to((2 : go.GoInt), _r);
    }
