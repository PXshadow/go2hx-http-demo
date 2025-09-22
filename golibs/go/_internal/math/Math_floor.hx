package go._internal.math;
import go._internal.math.bits.Bits;
function floor(_x:go.GoFloat64):go.GoFloat64 {
        if (!std.Math.isFinite(_x.toBasic()) || std.Math.isNaN(_x.toBasic())) return _x;
        return std.Math.ffloor(_x.toBasic());
    }
