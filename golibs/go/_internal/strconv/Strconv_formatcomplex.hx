package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function formatComplex(_c:go.GoComplex128, _fmt:go.GoUInt8, _prec:go.GoInt, _bitSize:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ctoa.go#L15"
        if (((_bitSize != (64 : go.GoInt)) && (_bitSize != (128 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ctoa.go#L16"
            throw new go.AnyInterface(("invalid bitSize" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        _bitSize = (_bitSize >> ((1i64 : go.GoUInt64)) : go.GoInt);
        var _im = (go._internal.strconv.Strconv_formatfloat.formatFloat((_c : go.GoComplex128).imag, _fmt, _prec, _bitSize)?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ctoa.go#L22"
        if (((_im[(0 : go.GoInt)] != (43 : go.GoUInt8)) && (_im[(0 : go.GoInt)] != (45 : go.GoUInt8)) : Bool)) {
            _im = (("+" : go.GoString) + _im?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ctoa.go#L26"
        return (((("(" : go.GoString) + go._internal.strconv.Strconv_formatfloat.formatFloat((_c : go.GoComplex128).real, _fmt, _prec, _bitSize)?.__copy__() : go.GoString) + _im?.__copy__() : go.GoString) + ("i)" : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
