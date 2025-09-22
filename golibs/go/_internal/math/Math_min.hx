package go._internal.math;
import go._internal.math.bits.Bits;
function min(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        if (_x < 0 && !std.Math.isFinite(_x.toBasic()) || _y < 0 && !std.Math.isFinite(_y.toBasic())) return go._internal.math.Math_inf.inf(-1);
        if (_x == 0.0 && go._internal.math.Math_signbit.signbit(_x) && !go._internal.math.Math_isnan.isNaN(_y) || _y == 0.0 && go._internal.math.Math_signbit.signbit(_y) && !go._internal.math.Math_isnan.isNaN(_x)) return go._internal.math.Math_negzero.negZero();
        if (go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isnan.isNaN(_y)) return go._internal.math.Math_nan.naN();
        return std.Math.min(_x.toBasic(), _y.toBasic());
    }
