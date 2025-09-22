package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _digitZero(_dst:go.Slice<go.GoUInt8>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L62"
        if (_dst != null) for (_i => _ in _dst) {
            _dst[(_i : go.GoInt)] = (48 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/decimal.go#L65"
        return (_dst.length);
    }
