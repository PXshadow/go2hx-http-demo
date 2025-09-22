package go._internal.math;
import go._internal.math.bits.Bits;
function _asin(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L28"
        if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L29"
            return _x;
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L32"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L36"
        if ((_x > (1 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L37"
            return go._internal.math.Math_nan.naN();
        };
        var _temp = (go._internal.math.Math_sqrt.sqrt(((1 : go.GoFloat64) - (_x * _x : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L41"
        if ((_x > (0.7 : go.GoFloat64) : Bool)) {
            _temp = ((1.5707963267948966 : go.GoFloat64) - go._internal.math.Math__satan._satan((_temp / _x : go.GoFloat64)) : go.GoFloat64);
        } else {
            _temp = go._internal.math.Math__satan._satan((_x / _temp : go.GoFloat64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L47"
        if (_sign) {
            _temp = -_temp;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/asin.go#L50"
        return _temp;
    }
