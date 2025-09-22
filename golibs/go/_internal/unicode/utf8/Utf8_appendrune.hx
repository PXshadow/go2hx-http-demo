package go._internal.unicode.utf8;
function appendRune(_p:go.Slice<go.GoUInt8>, _r:go.GoInt32):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L377"
        if (((_r : go.GoUInt32) <= (127u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L378"
            return (_p.__append__((_r : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L380"
        return go._internal.unicode.utf8.Utf8__appendrunenonascii._appendRuneNonASCII(_p, _r);
    }
