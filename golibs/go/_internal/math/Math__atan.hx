package go._internal.math;
import go._internal.math.bits.Bits;
function _atan(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L104"
        if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L105"
            return _x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L107"
        if ((_x > (0 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L108"
            return go._internal.math.Math__satan._satan(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan.go#L110"
        return -go._internal.math.Math__satan._satan(-_x);
    }
