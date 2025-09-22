package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function appendQuoteRuneToGraphic(_dst:go.Slice<go.GoUInt8>, _r:go.GoInt32):go.Slice<go.GoUInt8> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L209"
        return go._internal.strconv.Strconv__appendquotedrunewith._appendQuotedRuneWith(_dst, _r, (39 : go.GoUInt8), false, true);
    }
