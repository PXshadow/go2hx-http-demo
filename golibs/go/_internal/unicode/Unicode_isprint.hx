package go._internal.unicode;
function isPrint(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L51"
        if (((_r : go.GoUInt32) <= (255u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L52"
            return (go._internal.unicode.Unicode__properties._properties[((_r : go.GoUInt8) : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L54"
        return go._internal.unicode.Unicode_in_.in_(_r, ...(go._internal.unicode.Unicode_printranges.printRanges : Array<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>));
    }
