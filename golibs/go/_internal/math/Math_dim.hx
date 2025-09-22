package go._internal.math;
import go._internal.math.bits.Bits;
function dim(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        var _v = (_x - _y : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L21"
        if ((_v <= (0 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L23"
            return (0 : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L26"
        return _v;
    }
