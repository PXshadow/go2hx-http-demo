package go._internal.unicode;
function isControl(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L82"
        if (((_r : go.GoUInt32) <= (255u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L83"
            return (go._internal.unicode.Unicode__properties._properties[((_r : go.GoUInt8) : go.GoInt)] & (1 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L86"
        return false;
    }
