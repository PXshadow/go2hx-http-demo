package go._internal.math;
import go._internal.math.bits.Bits;
function max(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        if (_x > 0 && !std.Math.isFinite(_x.toBasic()) || _y > 0 && !std.Math.isFinite(_y.toBasic())) return go._internal.math.Math_inf.inf(1);
        final case1 = _x == 0.0 && _y == 0.0 && !go._internal.math.Math_signbit.signbit(_x);
        if (_x == 0.0 && _y == 0.0 && (!go._internal.math.Math_signbit.signbit(_x) || !go._internal.math.Math_signbit.signbit(_y))) {
            return 0.0;
        };
        final case2 = !go._internal.math.Math_isnan.isNaN(_y) || _x == 0.0;
        final case3 = _y == 0.0 && !go._internal.math.Math_signbit.signbit(_y) && !go._internal.math.Math_isnan.isNaN(_x);
        if (case1 && case2 && case3) {
            return 0.0;
        };
        if (go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isnan.isNaN(_y)) return go._internal.math.Math_nan.naN();
        return std.Math.max(_x.toBasic(), _y.toBasic());
    }
