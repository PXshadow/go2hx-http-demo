package go._internal.math;
import go._internal.math.bits.Bits;
function _pow(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L56"
        if (((_y == (0 : go.GoFloat64)) || (_x == (1 : go.GoFloat64)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L58"
            return (1 : go.GoFloat64);
        } else if (_y == ((1 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L60"
            return _x;
        } else if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isnan.isNaN(_y) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L62"
            return go._internal.math.Math_nan.naN();
        } else if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L64"
            if ((_y < (0 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L66"
                if ((go._internal.math.Math_signbit.signbit(_x) && go._internal.math.Math__isoddint._isOddInt(_y) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L67"
                    return go._internal.math.Math_inf.inf((-1 : go.GoInt));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L69"
                return go._internal.math.Math_inf.inf((1 : go.GoInt));
            } else if ((_y > (0 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L71"
                if ((go._internal.math.Math_signbit.signbit(_x) && go._internal.math.Math__isoddint._isOddInt(_y) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L72"
                    return _x;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L74"
                return (0 : go.GoFloat64);
            };
        } else if (go._internal.math.Math_isinf.isInf(_y, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L77"
            if (_x == ((-1 : go.GoFloat64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L79"
                return (1 : go.GoFloat64);
            } else if (((go._internal.math.Math_abs.abs(_x) < (1 : go.GoFloat64) : Bool)) == (go._internal.math.Math_isinf.isInf(_y, (1 : go.GoInt)))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L81"
                return (0 : go.GoFloat64);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L83"
                return go._internal.math.Math_inf.inf((1 : go.GoInt));
            };
        } else if (go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L86"
            if (go._internal.math.Math_isinf.isInf(_x, (-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L87"
                return go._internal.math.Math_pow.pow(((1 : go.GoFloat64) / _x : go.GoFloat64), -_y);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L89"
            if ((_y < (0 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L91"
                return (0 : go.GoFloat64);
            } else if ((_y > (0 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L93"
                return go._internal.math.Math_inf.inf((1 : go.GoInt));
            };
        } else if (_y == ((0.5 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L96"
            return go._internal.math.Math_sqrt.sqrt(_x);
        } else if (_y == ((-0.5 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L98"
            return ((1 : go.GoFloat64) / go._internal.math.Math_sqrt.sqrt(_x) : go.GoFloat64);
        };
        var __tmp__ = go._internal.math.Math_modf.modf(go._internal.math.Math_abs.abs(_y)), _yi:go.GoFloat64 = __tmp__._0, _yf:go.GoFloat64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L102"
        if (((_yf != (0 : go.GoFloat64)) && (_x < (0 : go.GoFloat64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L103"
            return go._internal.math.Math_nan.naN();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L105"
        if ((_yi >= (9.223372036854776e+18 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L108"
            if (_x == ((-1 : go.GoFloat64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L110"
                return (1 : go.GoFloat64);
            } else if (((go._internal.math.Math_abs.abs(_x) < (1 : go.GoFloat64) : Bool)) == ((_y > (0 : go.GoFloat64) : Bool))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L112"
                return (0 : go.GoFloat64);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L114"
                return go._internal.math.Math_inf.inf((1 : go.GoInt));
            };
        };
        var _a1 = (1 : go.GoFloat64);
        var _ae = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L123"
        if (_yf != ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L124"
            if ((_yf > (0.5 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L125"
                _yf--;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L126"
                _yi++;
            };
            _a1 = go._internal.math.Math_exp.exp((_yf * go._internal.math.Math_log.log(_x) : go.GoFloat64));
        };
        var __tmp__ = go._internal.math.Math_frexp.frexp(_x), _x1:go.GoFloat64 = __tmp__._0, _xe:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L136"
        {
            var _i = (_yi : go.GoInt64);
            while (_i != ((0i64 : go.GoInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L137"
                if (((_xe < (-4096 : go.GoInt) : Bool) || ((4096 : go.GoInt) < _xe : Bool) : Bool)) {
                    _ae = (_ae + (_xe) : go.GoInt);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L144"
                    break;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L146"
                if ((_i & (1i64 : go.GoInt64) : go.GoInt64) == ((1i64 : go.GoInt64))) {
                    _a1 = (_a1 * (_x1) : go.GoFloat64);
                    _ae = (_ae + (_xe) : go.GoInt);
                };
_x1 = (_x1 * (_x1) : go.GoFloat64);
_xe = (_xe << ((1i64 : go.GoUInt64)) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L152"
                if ((_x1 < (0.5 : go.GoFloat64) : Bool)) {
                    _x1 = (_x1 + (_x1) : go.GoFloat64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L154"
                    _xe--;
                };
                _i = (_i >> ((1i64 : go.GoUInt64)) : go.GoInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L161"
        if ((_y < (0 : go.GoFloat64) : Bool)) {
            _a1 = ((1 : go.GoFloat64) / _a1 : go.GoFloat64);
            _ae = -_ae;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/pow.go#L165"
        return go._internal.math.Math_ldexp.ldexp(_a1, _ae);
    }
