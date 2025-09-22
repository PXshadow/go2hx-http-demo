package go._internal.math;
import go._internal.math.bits.Bits;
function j1(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L91"
        if (go._internal.math.Math_isnan.isNaN(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L93"
            return _x;
        } else if ((go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt)) || (_x == (0 : go.GoFloat64)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L95"
            return (0 : go.GoFloat64);
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L99"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L103"
        if ((_x >= (2 : go.GoFloat64) : Bool)) {
            var __tmp__ = go._internal.math.Math_sincos.sincos(_x), _s:go.GoFloat64 = __tmp__._0, _c:go.GoFloat64 = __tmp__._1;
            var _ss = (-_s - _c : go.GoFloat64);
            var _cc = (_s - _c : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L109"
            if ((_x < (8.988465674311579e+307 : go.GoFloat64) : Bool)) {
                var _z = (go._internal.math.Math_cos.cos((_x + _x : go.GoFloat64)) : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L111"
                if (((_s * _c : go.GoFloat64) > (0 : go.GoFloat64) : Bool)) {
                    _cc = (_z / _ss : go.GoFloat64);
                } else {
                    _ss = (_z / _cc : go.GoFloat64);
                };
            };
            var _z:go.GoFloat64 = (0 : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L122"
            if ((_x > (6.80564733841877e+38 : go.GoFloat64) : Bool)) {
                _z = (((0.5641895835477563 : go.GoFloat64) * _cc : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            } else {
                var _u = (go._internal.math.Math__pone._pone(_x) : go.GoFloat64);
                var _v = (go._internal.math.Math__qone._qone(_x) : go.GoFloat64);
                _z = (((0.5641895835477563 : go.GoFloat64) * (((_u * _cc : go.GoFloat64) - (_v * _ss : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L129"
            if (_sign) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L130"
                return -_z;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L132"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L134"
        if ((_x < (7.450580596923828e-09 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L135"
            return ((0.5 : go.GoFloat64) * _x : go.GoFloat64);
        };
        var _z = (_x * _x : go.GoFloat64);
        var _r = (_z * (((-0.0625 : go.GoFloat64) + (_z * (((0.001407056669551897 : go.GoFloat64) + (_z * (((-1.599556310840356e-05 : go.GoFloat64) + (_z * (4.9672799960958445e-08 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        var _s = ((1 : go.GoFloat64) + (_z * (((0.019153759953836346 : go.GoFloat64) + (_z * (((0.00018594678558863092 : go.GoFloat64) + (_z * (((1.1771846404262368e-06 : go.GoFloat64) + (_z * (((5.0463625707621704e-09 : go.GoFloat64) + (_z * (1.2354227442613791e-11 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        _r = (_r * (_x) : go.GoFloat64);
        _z = (((0.5 : go.GoFloat64) * _x : go.GoFloat64) + (_r / _s : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L142"
        if (_sign) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L143"
            return -_z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j1.go#L145"
        return _z;
    }
