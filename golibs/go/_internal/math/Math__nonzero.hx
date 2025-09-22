package go._internal.math;
import go._internal.math.bits.Bits;
function _nonzero(_x:go.GoUInt64):go.GoUInt64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L19"
        if (_x != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L20"
            return (1i64 : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L22"
        return (0i64 : go.GoUInt64);
    }
