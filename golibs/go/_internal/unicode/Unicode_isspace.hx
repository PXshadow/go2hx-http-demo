package go._internal.unicode;
function isSpace(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L130"
        if (((_r : go.GoUInt32) <= (255u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L131"
            {
                final __value__ = _r;
                if (__value__ == ((9 : go.GoInt32)) || __value__ == ((10 : go.GoInt32)) || __value__ == ((11 : go.GoInt32)) || __value__ == ((12 : go.GoInt32)) || __value__ == ((13 : go.GoInt32)) || __value__ == ((32 : go.GoInt32)) || __value__ == ((133 : go.GoInt32)) || __value__ == ((160 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L133"
                    return true;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L135"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L137"
        return go._internal.unicode.Unicode__isexcludinglatin._isExcludingLatin(go._internal.unicode.Unicode_white_space.white_Space, _r);
    }
