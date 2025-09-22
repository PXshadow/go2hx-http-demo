package go._internal.math;
import go._internal.math.bits.Bits;
function _cosh(_x:go.GoFloat64):go.GoFloat64 {
        _x = go._internal.math.Math_abs.abs(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sinh.go#L88"
        if ((_x > (21 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sinh.go#L89"
            return (go._internal.math.Math_exp.exp(_x) * (0.5 : go.GoFloat64) : go.GoFloat64);
        };
        var _ex = (go._internal.math.Math_exp.exp(_x) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sinh.go#L92"
        return (((_ex + ((1 : go.GoFloat64) / _ex : go.GoFloat64) : go.GoFloat64)) * (0.5 : go.GoFloat64) : go.GoFloat64);
    }
