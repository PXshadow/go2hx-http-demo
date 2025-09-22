package go._internal.math;
import go._internal.math.bits.Bits;
function _atan2(_y:go.GoFloat64, _x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L39"
        if ((go._internal.math.Math_isnan.isNaN(_y) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L41"
            return go._internal.math.Math_nan.naN();
        } else if (_y == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L43"
            if (((_x >= (0 : go.GoFloat64) : Bool) && !go._internal.math.Math_signbit.signbit(_x) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L44"
                return go._internal.math.Math_copysign.copysign((0 : go.GoFloat64), _y);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L46"
            return go._internal.math.Math_copysign.copysign((3.141592653589793 : go.GoFloat64), _y);
        } else if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L48"
            return go._internal.math.Math_copysign.copysign((1.5707963267948966 : go.GoFloat64), _y);
        } else if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L50"
            if (go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L51"
                if (go._internal.math.Math_isinf.isInf(_y, (0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L53"
                    return go._internal.math.Math_copysign.copysign((0.7853981633974483 : go.GoFloat64), _y);
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L55"
                    return go._internal.math.Math_copysign.copysign((0 : go.GoFloat64), _y);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L58"
            if (go._internal.math.Math_isinf.isInf(_y, (0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L60"
                return go._internal.math.Math_copysign.copysign((2.356194490192345 : go.GoFloat64), _y);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L62"
                return go._internal.math.Math_copysign.copysign((3.141592653589793 : go.GoFloat64), _y);
            };
        } else if (go._internal.math.Math_isinf.isInf(_y, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L65"
            return go._internal.math.Math_copysign.copysign((1.5707963267948966 : go.GoFloat64), _y);
        };
        var _q = (go._internal.math.Math_atan.atan((_y / _x : go.GoFloat64)) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L70"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L71"
            if ((_q <= (0 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L72"
                return (_q + (3.141592653589793 : go.GoFloat64) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L74"
            return (_q - (3.141592653589793 : go.GoFloat64) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atan2.go#L76"
        return _q;
    }
