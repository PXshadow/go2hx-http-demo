package go._internal.math;
import go._internal.math.bits.Bits;
function signbit(_x:go.GoFloat64):Bool {
        if (std.Math.isNaN(_x.toBasic())) return false;
        return go._internal.math.Math_float64bits.float64bits(_x) & ((1 : go.GoUInt64) << (63 : go.GoUInt64)) != (0 : go.GoUInt64);
    }
