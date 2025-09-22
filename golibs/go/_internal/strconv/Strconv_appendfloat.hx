package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function appendFloat(_dst:go.Slice<go.GoUInt8>, _f:go.GoFloat64, _fmt:go.GoUInt8, _prec:go.GoInt, _bitSize:go.GoInt):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L54"
        return go._internal.strconv.Strconv__genericftoa._genericFtoa(_dst, _f, _fmt, _prec, _bitSize);
    }
