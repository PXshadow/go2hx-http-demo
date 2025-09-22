package go._internal.math;
import go._internal.math.bits.Bits;
function ceil(_x:go.GoFloat64):go.GoFloat64 {
        if (!std.Math.isFinite(_x.toBasic()) || std.Math.isNaN(_x.toBasic())) return _x;
        if (_x == 0.0 && go._internal.math.Math_signbit.signbit(_x)) return go._internal.math.Math_negzero.negZero();
        if (_x > -1.0 && _x < 0.0) {
            return go._internal.math.Math_negzero.negZero();
        };
        return std.Math.ceil(_x.toBasic());
    }
