package go._internal.unicode;
function isNumber(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L105"
        if (((_r : go.GoUInt32) <= (255u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L106"
            return (go._internal.unicode.Unicode__properties._properties[((_r : go.GoUInt8) : go.GoInt)] & (4 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L108"
        return go._internal.unicode.Unicode__isexcludinglatin._isExcludingLatin(go._internal.unicode.Unicode_number.number, _r);
    }
