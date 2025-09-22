package go._internal.math;
import go._internal.math.bits.Bits;
function _lz(_u1:go.GoUInt64, _u2:go.GoUInt64):go.GoInt32 {
        var _l = (0 : go.GoInt32);
        _l = (go._internal.math.bits.Bits_leadingzeros64.leadingZeros64(_u1) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L67"
        if (_l == ((64 : go.GoInt32))) {
            _l = (_l + ((go._internal.math.bits.Bits_leadingzeros64.leadingZeros64(_u2) : go.GoInt32)) : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L70"
        return _l;
    }
