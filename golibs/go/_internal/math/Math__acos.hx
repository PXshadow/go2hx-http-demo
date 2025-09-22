package go._internal.math;
import go._internal.math.bits.Bits;
function _acos(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L66"
        return ((1.5707963267948966 : go.GoFloat64) - go._internal.math.Math_asin.asin(_x) : go.GoFloat64);
    }
