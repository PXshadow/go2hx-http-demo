package go._internal.math;
import go._internal.math.bits.Bits;
function jn(_n:go.GoInt, _x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L60"
        if (go._internal.math.Math_isnan.isNaN(_x)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L62"
            return _x;
        } else if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L64"
            return (0 : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L69"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L70"
            return go._internal.math.Math_j0.j0(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L72"
        if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L73"
            return (0 : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L75"
        if ((_n < (0 : go.GoInt) : Bool)) {
            {
                final __tmp__0 = -_n;
                final __tmp__1 = -_x;
                _n = @:binopAssign __tmp__0;
                _x = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L78"
        if (_n == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L79"
            return go._internal.math.Math_j1.j1(_x);
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L82"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L84"
            if ((_n & (1 : go.GoInt) : go.GoInt) == ((1 : go.GoInt))) {
                _sign = true;
            };
        };
        var _b:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L89"
        if (((_n : go.GoFloat64) <= _x : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L91"
            if ((_x >= (8.148143905337944e+90 : go.GoFloat64) : Bool)) {
                var _temp:go.GoFloat64 = (0 : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L107"
                {
                    var __tmp__ = go._internal.math.Math_sincos.sincos(_x), _s:go.GoFloat64 = __tmp__._0, _c:go.GoFloat64 = __tmp__._1;
                    {
                        final __value__ = (_n & (3 : go.GoInt) : go.GoInt);
                        if (__value__ == ((0 : go.GoInt))) {
                            _temp = (_c + _s : go.GoFloat64);
                        } else if (__value__ == ((1 : go.GoInt))) {
                            _temp = (-_c + _s : go.GoFloat64);
                        } else if (__value__ == ((2 : go.GoInt))) {
                            _temp = (-_c - _s : go.GoFloat64);
                        } else if (__value__ == ((3 : go.GoInt))) {
                            _temp = (_c - _s : go.GoFloat64);
                        };
                    };
                };
                _b = (((0.5641895835477563 : go.GoFloat64) * _temp : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
            } else {
                _b = go._internal.math.Math_j1.j1(_x);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L120"
                {
                    var __tv0 = (1 : go.GoInt), __tv1 = (go._internal.math.Math_j0.j0(_x) : go.GoFloat64);
var _a = __tv1, _i = __tv0;
                    while ((_i < _n : Bool)) {
                        {
                            final __tmp__0 = _b;
                            final __tmp__1 = ((_b * ((((_i + _i : go.GoInt) : go.GoFloat64) / _x : go.GoFloat64)) : go.GoFloat64) - _a : go.GoFloat64);
                            _a = @:binopAssign __tmp__0;
                            _b = @:binopAssign __tmp__1;
                        };
                        _i++;
                    };
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L125"
            if ((_x < (1.862645149230957e-09 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L129"
                if ((_n > (33 : go.GoInt) : Bool)) {
                    _b = (0 : go.GoFloat64);
                } else {
                    var _temp = (_x * (0.5 : go.GoFloat64) : go.GoFloat64);
                    _b = _temp;
                    var _a = (1 : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L135"
                    {
                        var _i = (2 : go.GoInt);
                        while ((_i <= _n : Bool)) {
                            _a = (_a * ((_i : go.GoFloat64)) : go.GoFloat64);
_b = (_b * (_temp) : go.GoFloat64);
                            _i++;
                        };
                    };
                    _b = (_b / (_a) : go.GoFloat64);
                };
            } else {
                var _w = (((_n + _n : go.GoInt) : go.GoFloat64) / _x : go.GoFloat64);
                var _h = ((2 : go.GoFloat64) / _x : go.GoFloat64);
                var _q0 = (_w : go.GoFloat64);
                var _z = (_w + _h : go.GoFloat64);
                var _q1 = ((_w * _z : go.GoFloat64) - (1 : go.GoFloat64) : go.GoFloat64);
                var _k = (1 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L177"
                while ((_q1 < (1e+09 : go.GoFloat64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L178"
                    _k++;
                    _z = (_z + (_h) : go.GoFloat64);
                    {
                        final __tmp__0 = _q1;
                        final __tmp__1 = ((_z * _q1 : go.GoFloat64) - _q0 : go.GoFloat64);
                        _q0 = @:binopAssign __tmp__0;
                        _q1 = @:binopAssign __tmp__1;
                    };
                };
                var _m = (_n + _n : go.GoInt);
                var _t = (0 : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L184"
                {
                    var _i = ((2 : go.GoInt) * ((_n + _k : go.GoInt)) : go.GoInt);
                    while ((_i >= _m : Bool)) {
                        _t = ((1 : go.GoFloat64) / ((((_i : go.GoFloat64) / _x : go.GoFloat64) - _t : go.GoFloat64)) : go.GoFloat64);
                        _i = (_i - ((2 : go.GoInt)) : go.GoInt);
                    };
                };
                var _a = (_t : go.GoFloat64);
                _b = (1 : go.GoFloat64);
                var _tmp = (_n : go.GoFloat64);
                var _v = ((2 : go.GoFloat64) / _x : go.GoFloat64);
                _tmp = (_tmp * go._internal.math.Math_log.log(go._internal.math.Math_abs.abs((_v * _tmp : go.GoFloat64))) : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L200"
                if ((_tmp < (709.782712893384 : go.GoFloat64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L201"
                    {
                        var _i = (_n - (1 : go.GoInt) : go.GoInt);
                        while ((_i > (0 : go.GoInt) : Bool)) {
                            var _di = ((_i + _i : go.GoInt) : go.GoFloat64);
{
                                final __tmp__0 = _b;
                                final __tmp__1 = (((_b * _di : go.GoFloat64) / _x : go.GoFloat64) - _a : go.GoFloat64);
                                _a = @:binopAssign __tmp__0;
                                _b = @:binopAssign __tmp__1;
                            };
                            _i--;
                        };
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L206"
                    {
                        var _i = (_n - (1 : go.GoInt) : go.GoInt);
                        while ((_i > (0 : go.GoInt) : Bool)) {
                            var _di = ((_i + _i : go.GoInt) : go.GoFloat64);
{
                                final __tmp__0 = _b;
                                final __tmp__1 = (((_b * _di : go.GoFloat64) / _x : go.GoFloat64) - _a : go.GoFloat64);
                                _a = @:binopAssign __tmp__0;
                                _b = @:binopAssign __tmp__1;
                            };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L210"
                            if ((_b > (1e+100 : go.GoFloat64) : Bool)) {
                                _a = (_a / (_b) : go.GoFloat64);
                                _t = (_t / (_b) : go.GoFloat64);
                                _b = (1 : go.GoFloat64);
                            };
                            _i--;
                        };
                    };
                };
                _b = ((_t * go._internal.math.Math_j0.j0(_x) : go.GoFloat64) / _b : go.GoFloat64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L220"
        if (_sign) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L221"
            return -_b;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L223"
        return _b;
    }
