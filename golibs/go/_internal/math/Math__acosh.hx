package go._internal.math;
import go._internal.math.bits.Bits;
function _acosh(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/acosh.go#L53"
        if (((_x < (1 : go.GoFloat64) : Bool) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/acosh.go#L55"
            return go._internal.math.Math_nan.naN();
        } else if (_x == ((1 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/acosh.go#L57"
            return (0 : go.GoFloat64);
        } else if ((_x >= (2.68435456e+08 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/acosh.go#L59"
            return (go._internal.math.Math_log.log(_x) + (0.6931471805599453 : go.GoFloat64) : go.GoFloat64);
        } else if ((_x > (2 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/acosh.go#L61"
            return go._internal.math.Math_log.log((((2 : go.GoFloat64) * _x : go.GoFloat64) - ((1 : go.GoFloat64) / ((_x + go._internal.math.Math_sqrt.sqrt(((_x * _x : go.GoFloat64) - (1 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64));
        };
        var _t = (_x - (1 : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/acosh.go#L64"
        return go._internal.math.Math_log1p.log1p((_t + go._internal.math.Math_sqrt.sqrt((((2 : go.GoFloat64) * _t : go.GoFloat64) + (_t * _t : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64));
    }
