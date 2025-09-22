package go._internal.math;
import go._internal.math.bits.Bits;
function _mod(_x:go.GoFloat64, _y:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/mod.go#L30"
        if ((((_y == ((0 : go.GoFloat64)) || go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt)) : Bool) || go._internal.math.Math_isnan.isNaN(_x) : Bool) || go._internal.math.Math_isnan.isNaN(_y) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/mod.go#L31"
            return go._internal.math.Math_nan.naN();
        };
        _y = go._internal.math.Math_abs.abs(_y);
        var __tmp__ = go._internal.math.Math_frexp.frexp(_y), _yfr:go.GoFloat64 = __tmp__._0, _yexp:go.GoInt = __tmp__._1;
        var _r = (_x : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/mod.go#L37"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _r = -_x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/mod.go#L41"
        while ((_r >= _y : Bool)) {
            var __tmp__ = go._internal.math.Math_frexp.frexp(_r), _rfr:go.GoFloat64 = __tmp__._0, _rexp:go.GoInt = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/mod.go#L43"
            if ((_rfr < _yfr : Bool)) {
                _rexp = (_rexp - (1 : go.GoInt) : go.GoInt);
            };
            _r = (_r - go._internal.math.Math_ldexp.ldexp(_y, (_rexp - _yexp : go.GoInt)) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/mod.go#L48"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _r = -_r;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/mod.go#L51"
        return _r;
    }
