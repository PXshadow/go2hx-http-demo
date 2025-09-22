package go._internal.math;
import go._internal.math.bits.Bits;
function _atanh(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atanh.go#L58"
        if ((((_x < (-1 : go.GoFloat64) : Bool) || (_x > (1 : go.GoFloat64) : Bool) : Bool) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atanh.go#L60"
            return go._internal.math.Math_nan.naN();
        } else if (_x == ((1 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atanh.go#L62"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        } else if (_x == ((-1 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/atanh.go#L64"
            return go._internal.math.Math_inf.inf((-1 : go.GoInt));
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atanh.go#L67"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        var _temp:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atanh.go#L72"
        if ((_x < (3.725290298461914e-09 : go.GoFloat64) : Bool)) {
            _temp = _x;
        } else if ((_x < (0.5 : go.GoFloat64) : Bool)) {
            _temp = (_x + _x : go.GoFloat64);
            _temp = ((0.5 : go.GoFloat64) * go._internal.math.Math_log1p.log1p((_temp + ((_temp * _x : go.GoFloat64) / (((1 : go.GoFloat64) - _x : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        } else {
            _temp = ((0.5 : go.GoFloat64) * go._internal.math.Math_log1p.log1p((((_x + _x : go.GoFloat64)) / (((1 : go.GoFloat64) - _x : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atanh.go#L81"
        if (_sign) {
            _temp = -_temp;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/atanh.go#L84"
        return _temp;
    }
