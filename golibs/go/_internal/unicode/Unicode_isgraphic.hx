package go._internal.unicode;
function isGraphic(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L39"
        if (((_r : go.GoUInt32) <= (255u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L40"
            return (go._internal.unicode.Unicode__properties._properties[((_r : go.GoUInt8) : go.GoInt)] & (144 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/graphic.go#L42"
        return go._internal.unicode.Unicode_in_.in_(_r, ...(go._internal.unicode.Unicode_graphicranges.graphicRanges : Array<go.Ref<go._internal.unicode.Unicode_rangetable.RangeTable>>));
    }
