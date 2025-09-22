package go._internal.math;
import go._internal.math.bits.Bits;
function isInf(_f:go.GoFloat64, _sign:go.GoInt):Bool return _sign.toBasic() >= 0 && _f == std.Math.POSITIVE_INFINITY || _sign.toBasic() <= 0 && _f == std.Math.NEGATIVE_INFINITY;
