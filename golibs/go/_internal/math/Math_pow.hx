package go._internal.math;
import go._internal.math.bits.Bits;
function pow(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        #if (js || interp) {
            if (_x == 1 && std.Math.isNaN(_y.toBasic())) return 1;
            if ((_x == -1 || _x == 1) && go._internal.math.Math_isinf.isInf(_y, 0)) return 1;
        } #else null #end;
        return std.Math.pow(_x.toBasic(), _y.toBasic());
    }
