package go._internal.math;
import go._internal.math.bits.Bits;
function mod(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        return _x.toBasic() % _y.toBasic();
    }
