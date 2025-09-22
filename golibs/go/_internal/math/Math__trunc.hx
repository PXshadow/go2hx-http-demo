package go._internal.math;
import go._internal.math.bits.Bits;
function _trunc(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/floor.go#L69"
        if (((_x == ((0 : go.GoFloat64)) || go._internal.math.Math_isnan.isNaN(_x) : Bool) || go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/floor.go#L70"
            return _x;
        };
        var __tmp__ = go._internal.math.Math_modf.modf(_x), _d:go.GoFloat64 = __tmp__._0, __0:go.GoFloat64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/floor.go#L73"
        return _d;
    }
