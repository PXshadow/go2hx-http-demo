package go._internal.math;
import go._internal.math.bits.Bits;
function _satan(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L81"
        if ((_x <= (0.66 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L82"
            return go._internal.math.Math__xatan._xatan(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L84"
        if ((_x > (2.414213562373095 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L85"
            return (((1.5707963267948966 : go.GoFloat64) - go._internal.math.Math__xatan._xatan(((1 : go.GoFloat64) / _x : go.GoFloat64)) : go.GoFloat64) + (6.123233995736766e-17 : go.GoFloat64) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L87"
        return (((0.7853981633974483 : go.GoFloat64) + go._internal.math.Math__xatan._xatan((((_x - (1 : go.GoFloat64) : go.GoFloat64)) / ((_x + (1 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64) + (3.061616997868383e-17 : go.GoFloat64) : go.GoFloat64);
    }
