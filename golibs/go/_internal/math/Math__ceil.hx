package go._internal.math;
import go._internal.math.bits.Bits;
function _ceil(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/floor.go#L51"
        return -go._internal.math.Math_floor.floor(-_x);
    }
