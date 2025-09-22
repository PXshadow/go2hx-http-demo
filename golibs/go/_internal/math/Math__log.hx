package go._internal.math;
import go._internal.math.bits.Bits;
function _log(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log.go#L102"
        if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log.go#L104"
            return _x;
        } else if ((_x < (0 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log.go#L106"
            return go._internal.math.Math_nan.naN();
        } else if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log.go#L108"
            return go._internal.math.Math_inf.inf((-1 : go.GoInt));
        };
        var __tmp__ = go._internal.math.Math_frexp.frexp(_x), _f1:go.GoFloat64 = __tmp__._0, _ki:go.GoInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log.go#L113"
        if ((_f1 < (0.7071067811865476 : go.GoFloat64) : Bool)) {
            _f1 = (_f1 * ((2 : go.GoFloat64)) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log.go#L115"
            _ki--;
        };
        var _f = (_f1 - (1 : go.GoFloat64) : go.GoFloat64);
        var _k = (_ki : go.GoFloat64);
        var _s = (_f / (((2 : go.GoFloat64) + _f : go.GoFloat64)) : go.GoFloat64);
        var _s2 = (_s * _s : go.GoFloat64);
        var _s4 = (_s2 * _s2 : go.GoFloat64);
        var _t1 = (_s2 * (((0.6666666666666735 : go.GoFloat64) + (_s4 * (((0.2857142874366239 : go.GoFloat64) + (_s4 * (((0.1818357216161805 : go.GoFloat64) + (_s4 * (0.14798198605116586 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        var _t2 = (_s4 * (((0.3999999999940942 : go.GoFloat64) + (_s4 * (((0.22222198432149784 : go.GoFloat64) + (_s4 * (0.15313837699209373 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        var r = (_t1 + _t2 : go.GoFloat64);
        var _hfsq = (((0.5 : go.GoFloat64) * _f : go.GoFloat64) * _f : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log.go#L128"
        return ((_k * (0.6931471803691238 : go.GoFloat64) : go.GoFloat64) - ((((_hfsq - (((_s * ((_hfsq + r : go.GoFloat64)) : go.GoFloat64) + (_k * (1.9082149292705877e-10 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64)) - _f : go.GoFloat64)) : go.GoFloat64);
    }
