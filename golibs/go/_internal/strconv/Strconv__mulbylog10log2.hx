package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _mulByLog10Log2(_x:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L346"
        return (((_x * (108853 : go.GoInt) : go.GoInt)) >> (15i64 : go.GoUInt64) : go.GoInt);
    }
