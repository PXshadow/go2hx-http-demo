package go._internal.math;
import go._internal.math.bits.Bits;
function _asinh(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asinh.go#L54"
        if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/asinh.go#L55"
            return _x;
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asinh.go#L58"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        var _temp:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asinh.go#L63"
        if ((_x > (2.68435456e+08 : go.GoFloat64) : Bool)) {
            _temp = (go._internal.math.Math_log.log(_x) + (0.6931471805599453 : go.GoFloat64) : go.GoFloat64);
        } else if ((_x > (2 : go.GoFloat64) : Bool)) {
            _temp = go._internal.math.Math_log.log((((2 : go.GoFloat64) * _x : go.GoFloat64) + ((1 : go.GoFloat64) / ((go._internal.math.Math_sqrt.sqrt(((_x * _x : go.GoFloat64) + (1 : go.GoFloat64) : go.GoFloat64)) + _x : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64));
        } else if ((_x < (3.725290298461914e-09 : go.GoFloat64) : Bool)) {
            _temp = _x;
        } else {
            _temp = go._internal.math.Math_log1p.log1p((_x + ((_x * _x : go.GoFloat64) / (((1 : go.GoFloat64) + go._internal.math.Math_sqrt.sqrt(((1 : go.GoFloat64) + (_x * _x : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asinh.go#L73"
        if (_sign) {
            _temp = -_temp;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asinh.go#L76"
        return _temp;
    }
