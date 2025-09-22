package go._internal.unicode.utf16;
function appendRune(_a:go.Slice<go.GoUInt16>, _r:go.GoInt32):go.Slice<go.GoUInt16> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L91"
        if ((((0 : go.GoInt32) <= _r : Bool) && (_r < (55296 : go.GoInt32) : Bool) : Bool) || (((57344 : go.GoInt32) <= _r : Bool) && (_r < (65536 : go.GoInt32) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L94"
            return (_a.__append__((_r : go.GoUInt16)) : go.Slice<go.GoUInt16>);
        } else if ((((65536 : go.GoInt32) <= _r : Bool) && (_r <= (1114111 : go.GoInt32) : Bool) : Bool)) {
            var __tmp__ = go._internal.unicode.utf16.Utf16_encoderune.encodeRune(_r), _r1:go.GoInt32 = __tmp__._0, _r2:go.GoInt32 = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L98"
            return (_a.__append__((_r1 : go.GoUInt16), (_r2 : go.GoUInt16)) : go.Slice<go.GoUInt16>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/unicode/utf16/utf16.go#L100"
        return (_a.__append__((65533 : go.GoUInt16)) : go.Slice<go.GoUInt16>);
    }
