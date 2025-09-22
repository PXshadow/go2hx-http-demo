package go._internal.unicode.utf8;
function runeStart(_b:go.GoUInt8):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf8/utf8.go#L474"
        return (_b & (192 : go.GoUInt8) : go.GoUInt8) != ((128 : go.GoUInt8));
    }
