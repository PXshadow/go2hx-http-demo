package go._internal.math;
import go._internal.math.bits.Bits;
function _shr(_u1:go.GoUInt64, _u2:go.GoUInt64, _n:go.GoUInt):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } {
        var _r1 = (0 : go.GoUInt64), _r2 = (0 : go.GoUInt64);
        _r2 = (((_u2 >> _n : go.GoUInt64) | (_u1 << (((64u32 : go.GoUInt) - _n : go.GoUInt)) : go.GoUInt64) : go.GoUInt64) | (_u1 >> ((_n - (64u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt64) : go.GoUInt64);
        _r1 = (_u1 >> _n : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L36"
        return { _0 : _r1, _1 : _r2 };
    }
