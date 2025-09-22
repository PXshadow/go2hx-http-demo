package go._internal.math;
import go._internal.math.bits.Bits;
function erfcinv(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/erfinv.go#L128"
        return go._internal.math.Math_erfinv.erfinv(((1 : go.GoFloat64) - _x : go.GoFloat64));
    }
