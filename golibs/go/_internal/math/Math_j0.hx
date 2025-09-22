package go._internal.math;
import go._internal.math.bits.Bits;
function j0(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L94"
        if (go._internal.math.Math_isnan.isNaN(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L96"
            return _x;
        } else if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L98"
            return (0 : go.GoFloat64);
        } else if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L100"
            return (1 : go.GoFloat64);
        };
        _x = go._internal.math.Math_abs.abs(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L104"
        if ((_x >= (2 : go.GoFloat64) : Bool)) {
            var __tmp__ = go._internal.math.Math_sincos.sincos(_x), _s:go.GoFloat64 = __tmp__._0, _c:go.GoFloat64 = __tmp__._1;
            var _ss = (_s - _c : go.GoFloat64);
            var _cc = (_s + _c : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L110"
            if ((_x < (8.988465674311579e+307 : go.GoFloat64) : Bool)) {
                var _z = (-go._internal.math.Math_cos.cos((_x + _x : go.GoFloat64)) : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L112"
                if (((_s * _c : go.GoFloat64) < (0 : go.GoFloat64) : Bool)) {
                    _cc = (_z / _ss : go.GoFloat64);
                } else {
                    _ss = (_z / _cc : go.GoFloat64);
                };
            };
            var _z:go.GoFloat64 = (0 : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L123"
            if ((_x > (6.80564733841877e+38 : go.GoFloat64) : Bool)) {
                _z = (((0.5641895835477563 : go.GoFloat64) * _cc : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            } else {
                var _u = (go._internal.math.Math__pzero._pzero(_x) : go.GoFloat64);
                var _v = (go._internal.math.Math__qzero._qzero(_x) : go.GoFloat64);
                _z = (((0.5641895835477563 : go.GoFloat64) * (((_u * _cc : go.GoFloat64) - (_v * _ss : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L130"
            return _z;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L132"
        if ((_x < (0.0001220703125 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L133"
            if ((_x < (7.450580596923828e-09 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L134"
                return (1 : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L136"
            return ((1 : go.GoFloat64) - (((0.25 : go.GoFloat64) * _x : go.GoFloat64) * _x : go.GoFloat64) : go.GoFloat64);
        };
        var _z = (_x * _x : go.GoFloat64);
        var _r = (_z * (((0.015624999999999995 : go.GoFloat64) + (_z * (((-0.00018997929423885472 : go.GoFloat64) + (_z * (((1.8295404953270067e-06 : go.GoFloat64) + (_z * (-4.618326885321032e-09 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        var _s = ((1 : go.GoFloat64) + (_z * (((0.015619102946489001 : go.GoFloat64) + (_z * (((0.00011692678466333745 : go.GoFloat64) + (_z * (((5.135465502073181e-07 : go.GoFloat64) + (_z * (1.1661400333379e-09 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L141"
        if ((_x < (1 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L142"
            return ((1 : go.GoFloat64) + (_z * (((-0.25 : go.GoFloat64) + ((_r / _s : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        };
        var _u = ((0.5 : go.GoFloat64) * _x : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/j0.go#L145"
        return (((((1 : go.GoFloat64) + _u : go.GoFloat64)) * (((1 : go.GoFloat64) - _u : go.GoFloat64)) : go.GoFloat64) + (_z * ((_r / _s : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
    }
