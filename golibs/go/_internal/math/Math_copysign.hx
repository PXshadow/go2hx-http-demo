package go._internal.math;
import go._internal.math.bits.Bits;
function copysign(_f:go.GoFloat64, _sign:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/copysign.go#L11"
        return go._internal.math.Math_float64frombits.float64frombits(((go._internal.math.Math_float64bits.float64bits(_f) & (((-9223372036854775808i64 : go.GoUInt64) ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64) | (go._internal.math.Math_float64bits.float64bits(_sign) & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64));
    }
