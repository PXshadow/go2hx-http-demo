package go._internal.math;
import go._internal.math.bits.Bits;
function _log10(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log10.go#L17"
        return (go._internal.math.Math_log.log(_x) * (0.4342944819032518 : go.GoFloat64) : go.GoFloat64);
    }
