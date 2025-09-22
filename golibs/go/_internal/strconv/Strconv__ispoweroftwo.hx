package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _isPowerOfTwo(_x:go.GoInt):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/itoa.go#L204"
        return (_x & ((_x - (1 : go.GoInt) : go.GoInt)) : go.GoInt) == ((0 : go.GoInt));
    }
