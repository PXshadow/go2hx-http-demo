package go._internal.math;
import go._internal.math.bits.Bits;
function inf(_sign:go.GoInt):go.GoFloat64 {
        if (_sign >= 0) return std.Math.POSITIVE_INFINITY;
        return std.Math.NEGATIVE_INFINITY;
    }
