package go._internal.math;
import go._internal.math.bits.Bits;
function _isOddInt(_x:go.GoFloat64):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L8"
        if ((go._internal.math.Math_abs.abs(_x) >= (9.007199254740992e+15 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L14"
            return false;
        };
        var __tmp__ = go._internal.math.Math_modf.modf(_x), _xi:go.GoFloat64 = __tmp__._0, _xf:go.GoFloat64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L18"
        return ((_xf == (0 : go.GoFloat64)) && (((_xi : go.GoInt64) & (1i64 : go.GoInt64) : go.GoInt64) == (1i64 : go.GoInt64)) : Bool);
    }
