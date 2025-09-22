package go._internal.math;
import go._internal.math.bits.Bits;
function _sinh(_x:go.GoFloat64):go.GoFloat64 {
        {};
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sinh.go#L46"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        var _temp:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sinh.go#L52"
        if ((_x > (21 : go.GoFloat64) : Bool)) {
            _temp = (go._internal.math.Math_exp.exp(_x) * (0.5 : go.GoFloat64) : go.GoFloat64);
        } else if ((_x > (0.5 : go.GoFloat64) : Bool)) {
            var _ex = (go._internal.math.Math_exp.exp(_x) : go.GoFloat64);
            _temp = (((_ex - ((1 : go.GoFloat64) / _ex : go.GoFloat64) : go.GoFloat64)) * (0.5 : go.GoFloat64) : go.GoFloat64);
        } else {
            var _sq = (_x * _x : go.GoFloat64);
            _temp = (((((((((((-26.30563213397497 : go.GoFloat64) * _sq : go.GoFloat64) + (-2894.211355989564 : go.GoFloat64) : go.GoFloat64)) * _sq : go.GoFloat64) + (-89912.72022039509 : go.GoFloat64) : go.GoFloat64)) * _sq : go.GoFloat64) + (-630767.3640497717 : go.GoFloat64) : go.GoFloat64)) * _x : go.GoFloat64);
            _temp = (_temp / ((((((((_sq + (-173.6789535582337 : go.GoFloat64) : go.GoFloat64)) * _sq : go.GoFloat64) + (15215.17378790019 : go.GoFloat64) : go.GoFloat64)) * _sq : go.GoFloat64) + (-630767.3640497717 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sinh.go#L66"
        if (_sign) {
            _temp = -_temp;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sinh.go#L69"
        return _temp;
    }
