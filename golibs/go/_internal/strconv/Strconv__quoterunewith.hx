package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _quoteRuneWith(_r:go.GoInt32, _quote:go.GoUInt8, aSCIIonly:Bool, _graphicOnly:Bool):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L28"
        return (go._internal.strconv.Strconv__appendquotedrunewith._appendQuotedRuneWith((null : go.Slice<go.GoUInt8>), _r, _quote, aSCIIonly, _graphicOnly) : go.GoString)?.__copy__();
    }
