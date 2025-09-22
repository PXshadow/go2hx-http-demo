package go._internal.unicode.utf16;
function isSurrogate(_r:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L31"
        return (((55296 : go.GoInt32) <= _r : Bool) && (_r < (57344 : go.GoInt32) : Bool) : Bool);
    }
