package go._internal.unicode.utf16;
function decodeRune(_r1:go.GoInt32, _r2:go.GoInt32):go.GoInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L38"
        if ((((((55296 : go.GoInt32) <= _r1 : Bool) && (_r1 < (56320 : go.GoInt32) : Bool) : Bool) && ((56320 : go.GoInt32) <= _r2 : Bool) : Bool) && (_r2 < (57344 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L39"
            return (((((_r1 - (55296 : go.GoInt32) : go.GoInt32)) << (10i64 : go.GoUInt64) : go.GoInt32) | ((_r2 - (56320 : go.GoInt32) : go.GoInt32)) : go.GoInt32) + (65536 : go.GoInt32) : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L41"
        return (65533 : go.GoInt32);
    }
