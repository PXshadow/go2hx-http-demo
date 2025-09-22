package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _cloneString(_x:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atoi.go#L50"
        return ((_x : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
