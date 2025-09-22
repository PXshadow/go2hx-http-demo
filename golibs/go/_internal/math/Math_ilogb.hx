package go._internal.math;
import go._internal.math.bits.Bits;
function ilogb(_x:go.GoFloat64):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L36"
        if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L38"
            return (-2147483648 : go.GoInt);
        } else if (go._internal.math.Math_isnan.isNaN(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L40"
            return (2147483647 : go.GoInt);
        } else if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L42"
            return (2147483647 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/logb.go#L44"
        return go._internal.math.Math__ilogb._ilogb(_x);
    }
