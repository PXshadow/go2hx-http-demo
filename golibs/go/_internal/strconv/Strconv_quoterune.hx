package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function quoteRune(_r:go.GoInt32):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L171"
        return go._internal.strconv.Strconv__quoterunewith._quoteRuneWith(_r, (39 : go.GoUInt8), false, false)?.__copy__();
    }
