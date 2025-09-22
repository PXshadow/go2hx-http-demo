package go._internal.unicode;
function isLower(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L195"
        if (((_r : go.GoUInt32) <= (255u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L196"
            return (go._internal.unicode.Unicode__properties._properties[((_r : go.GoUInt8) : go.GoInt)] & (96 : go.GoUInt8) : go.GoUInt8) == ((64 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/letter.go#L198"
        return go._internal.unicode.Unicode__isexcludinglatin._isExcludingLatin(go._internal.unicode.Unicode_lower.lower, _r);
    }
