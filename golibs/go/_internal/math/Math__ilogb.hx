package go._internal.math;
import go._internal.math.bits.Bits;
function _ilogb(_x:go.GoFloat64):go.GoInt {
        var __tmp__ = go._internal.math.Math__normalize._normalize(_x), _x:go.GoFloat64 = __tmp__._0, _exp:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L51"
        return ((((((go._internal.math.Math_float64bits.float64bits(_x) >> (52i64 : go.GoUInt64) : go.GoUInt64)) & (2047i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt) - (1023 : go.GoInt) : go.GoInt) + _exp : go.GoInt);
    }
