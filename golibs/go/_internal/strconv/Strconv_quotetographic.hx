package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function quoteToGraphic(_s:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L156"
        return go._internal.strconv.Strconv__quotewith._quoteWith(_s?.__copy__(), (34 : go.GoUInt8), false, true)?.__copy__();
    }
