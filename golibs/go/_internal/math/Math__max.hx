package go._internal.math;
import go._internal.math.bits.Bits;
function _max(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L49"
        if ((go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt)) || go._internal.math.Math_isinf.isInf(_y, (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L51"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        } else if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isnan.isNaN(_y) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L53"
            return go._internal.math.Math_nan.naN();
        } else if (((_x == (0 : go.GoFloat64)) && (_x == _y) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L55"
            if (go._internal.math.Math_signbit.signbit(_x)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L56"
                return _y;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L58"
            return _x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L60"
        if ((_x > _y : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L61"
            return _x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/dim.go#L63"
        return _y;
    }
