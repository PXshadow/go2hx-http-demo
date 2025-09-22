package go._internal.math;
import go._internal.math.bits.Bits;
function _min(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L85"
        if ((go._internal.math.Math_isinf.isInf(_x, (-1 : go.GoInt)) || go._internal.math.Math_isinf.isInf(_y, (-1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L87"
            return go._internal.math.Math_inf.inf((-1 : go.GoInt));
        } else if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isnan.isNaN(_y) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L89"
            return go._internal.math.Math_nan.naN();
        } else if (((_x == (0 : go.GoFloat64)) && (_x == _y) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L91"
            if (go._internal.math.Math_signbit.signbit(_x)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L92"
                return _x;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L94"
            return _y;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L96"
        if ((_x < _y : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L97"
            return _x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L99"
        return _y;
    }
