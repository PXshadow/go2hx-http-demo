package go._internal.math;
import go._internal.math.bits.Bits;
function yn(_n:go.GoInt, _x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L238"
        if (((_x < (0 : go.GoFloat64) : Bool) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L240"
            return go._internal.math.Math_nan.naN();
        } else if (go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L242"
            return (0 : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L245"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L246"
            return go._internal.math.Math_y0.y0(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L248"
        if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L249"
            if (((_n < (0 : go.GoInt) : Bool) && ((_n & (1 : go.GoInt) : go.GoInt) == (1 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L250"
                return go._internal.math.Math_inf.inf((1 : go.GoInt));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L252"
            return go._internal.math.Math_inf.inf((-1 : go.GoInt));
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L255"
        if ((_n < (0 : go.GoInt) : Bool)) {
            _n = -_n;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L257"
            if ((_n & (1 : go.GoInt) : go.GoInt) == ((1 : go.GoInt))) {
                _sign = true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L261"
        if (_n == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L262"
            if (_sign) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L263"
                return -go._internal.math.Math_y1.y1(_x);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L265"
            return go._internal.math.Math_y1.y1(_x);
        };
        var _b:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L268"
        if ((_x >= (8.148143905337944e+90 : go.GoFloat64) : Bool)) {
            var _temp:go.GoFloat64 = (0 : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L283"
            {
                var __tmp__ = go._internal.math.Math_sincos.sincos(_x), _s:go.GoFloat64 = __tmp__._0, _c:go.GoFloat64 = __tmp__._1;
                {
                    final __value__ = (_n & (3 : go.GoInt) : go.GoInt);
                    if (__value__ == ((0 : go.GoInt))) {
                        _temp = (_s - _c : go.GoFloat64);
                    } else if (__value__ == ((1 : go.GoInt))) {
                        _temp = (-_s - _c : go.GoFloat64);
                    } else if (__value__ == ((2 : go.GoInt))) {
                        _temp = (-_s + _c : go.GoFloat64);
                    } else if (__value__ == ((3 : go.GoInt))) {
                        _temp = (_s + _c : go.GoFloat64);
                    };
                };
            };
            _b = (((0.5641895835477563 : go.GoFloat64) * _temp : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
        } else {
            var _a = (go._internal.math.Math_y0.y0(_x) : go.GoFloat64);
            _b = go._internal.math.Math_y1.y1(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L298"
            {
                var _i = (1 : go.GoInt);
                while (((_i < _n : Bool) && !go._internal.math.Math_isinf.isInf(_b, (-1 : go.GoInt)) : Bool)) {
                    {
                        final __tmp__0 = _b;
                        final __tmp__1 = ((((((_i + _i : go.GoInt) : go.GoFloat64) / _x : go.GoFloat64)) * _b : go.GoFloat64) - _a : go.GoFloat64);
                        _a = @:binopAssign __tmp__0;
                        _b = @:binopAssign __tmp__1;
                    };
                    _i++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L302"
        if (_sign) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L303"
            return -_b;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/jn.go#L305"
        return _b;
    }
