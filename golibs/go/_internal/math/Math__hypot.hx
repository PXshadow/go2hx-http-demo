package go._internal.math;
import go._internal.math.bits.Bits;
function _hypot(_p:go.GoFloat64, _q:go.GoFloat64):go.GoFloat64 {
        {
            final __tmp__0 = go._internal.math.Math_abs.abs(_p);
            final __tmp__1 = go._internal.math.Math_abs.abs(_q);
            _p = @:binopAssign __tmp__0;
            _q = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/hypot.go#L30"
        if ((go._internal.math.Math_isinf.isInf(_p, (1 : go.GoInt)) || go._internal.math.Math_isinf.isInf(_q, (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/hypot.go#L32"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        } else if ((go._internal.math.Math_isnan.isNaN(_p) || go._internal.math.Math_isnan.isNaN(_q) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/hypot.go#L34"
            return go._internal.math.Math_nan.naN();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/hypot.go#L36"
        if ((_p < _q : Bool)) {
            {
                final __tmp__0 = _q;
                final __tmp__1 = _p;
                _p = @:binopAssign __tmp__0;
                _q = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/hypot.go#L39"
        if (_p == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/hypot.go#L40"
            return (0 : go.GoFloat64);
        };
        _q = (_q / _p : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/hypot.go#L43"
        return (_p * go._internal.math.Math_sqrt.sqrt(((1 : go.GoFloat64) + (_q * _q : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
    }
