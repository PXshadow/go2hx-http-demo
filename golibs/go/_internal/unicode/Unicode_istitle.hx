package go._internal.unicode;
function isTitle(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L203"
        if ((_r <= (255 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L204"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L206"
        return go._internal.unicode.Unicode__isexcludinglatin._isExcludingLatin(go._internal.unicode.Unicode_title.title, _r);
    }
