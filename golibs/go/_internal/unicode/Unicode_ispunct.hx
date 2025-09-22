package go._internal.unicode;
function isPunct(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L114"
        if (((_r : go.GoUInt32) <= (255u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L115"
            return (go._internal.unicode.Unicode__properties._properties[((_r : go.GoUInt8) : go.GoInt)] & (2 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L117"
        return go._internal.unicode.Unicode_is_.is_(go._internal.unicode.Unicode_punct.punct, _r);
    }
