package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _contains(_s:go.GoString, _c:go.GoUInt8):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/quote.go#L20"
        return go._internal.strconv.Strconv__index._index(_s?.__copy__(), _c) != ((-1 : go.GoInt));
    }
