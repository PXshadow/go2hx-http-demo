package go._internal.unicode.utf16;
function decode(_s:go.Slice<go.GoUInt16>):go.Slice<go.GoInt32> {
        var _buf = (new go.Slice<go.GoInt32>((0 : go.GoInt).toBasic(), (64 : go.GoInt)).__setNumber32__() : go.Slice<go.GoInt32>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L109"
        return go._internal.unicode.utf16.Utf16__decode._decode(_s, _buf);
    }
