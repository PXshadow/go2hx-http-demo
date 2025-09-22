package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function formatFloat(_f:go.GoFloat64, _fmt:go.GoUInt8, _prec:go.GoInt, _bitSize:go.GoInt):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoa.go#L48"
        return (go._internal.strconv.Strconv__genericftoa._genericFtoa((new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), go._internal.strconv.Strconv__max._max((_prec + (4 : go.GoInt) : go.GoInt), (24 : go.GoInt))).__setNumber32__() : go.Slice<go.GoUInt8>), _f, _fmt, _prec, _bitSize) : go.GoString)?.__copy__();
    }
