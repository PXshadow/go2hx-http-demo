package go._internal.math;
import go._internal.math.bits.Bits;
function logb(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L16"
        if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L18"
            return go._internal.math.Math_inf.inf((-1 : go.GoInt));
        } else if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L20"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        } else if (go._internal.math.Math_isnan.isNaN(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L22"
            return _x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L24"
        return (go._internal.math.Math__ilogb._ilogb(_x) : go.GoFloat64);
    }
