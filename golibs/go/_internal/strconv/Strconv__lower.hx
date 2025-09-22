package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _lower(_c:go.GoUInt8):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L14"
        return (_c | (32 : go.GoUInt8) : go.GoUInt8);
    }
