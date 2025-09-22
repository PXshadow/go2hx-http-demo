package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _quoteWith(_s:go.GoString, _quote:go.GoUInt8, aSCIIonly:Bool, _graphicOnly:Bool):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L24"
        return (go._internal.strconv.Strconv__appendquotedwith._appendQuotedWith((new go.Slice<go.GoUInt8>((0 : go.GoInt).toBasic(), (((3 : go.GoInt) * (_s.length) : go.GoInt) / (2 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt8>), _s?.__copy__(), _quote, aSCIIonly, _graphicOnly) : go.GoString)?.__copy__();
    }
