package go._internal.math;
import go._internal.math.bits.Bits;
function trunc(_x:go.GoFloat64):go.GoFloat64 {
        return if (_x > 0) {
            go._internal.math.Math_floor.floor(_x);
        } else {
            go._internal.math.Math_ceil.ceil(_x);
        };
    }
