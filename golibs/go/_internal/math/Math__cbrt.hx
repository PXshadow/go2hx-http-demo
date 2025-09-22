package go._internal.math;
import go._internal.math.bits.Bits;
function _cbrt(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/cbrt.go#L45"
        if (((_x == ((0 : go.GoFloat64)) || go._internal.math.Math_isnan.isNaN(_x) : Bool) || go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/cbrt.go#L47"
            return _x;
        };
        var _sign = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/cbrt.go#L51"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sign = true;
        };
        var _t = (go._internal.math.Math_float64frombits.float64frombits(((go._internal.math.Math_float64bits.float64bits(_x) / (3i64 : go.GoUInt64) : go.GoUInt64) + (3071306043645493248i64 : go.GoUInt64) : go.GoUInt64)) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/cbrt.go#L58"
        if ((_x < (2.2250738585072014e-308 : go.GoFloat64) : Bool)) {
            _t = (1.8014398509481984e+16 : go.GoFloat64);
            _t = (_t * (_x) : go.GoFloat64);
            _t = go._internal.math.Math_float64frombits.float64frombits(((go._internal.math.Math_float64bits.float64bits(_t) / (3i64 : go.GoUInt64) : go.GoUInt64) + (2990241250352824320i64 : go.GoUInt64) : go.GoUInt64));
        };
        var _r = ((_t * _t : go.GoFloat64) / _x : go.GoFloat64);
        var _s = ((0.5428571428571428 : go.GoFloat64) + (_r * _t : go.GoFloat64) : go.GoFloat64);
        _t = (_t * (((0.35714285714285715 : go.GoFloat64) + ((1.6071428571428572 : go.GoFloat64) / (((_s + (1.4142857142857144 : go.GoFloat64) : go.GoFloat64) + ((-0.7053061224489796 : go.GoFloat64) / _s : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        _t = go._internal.math.Math_float64frombits.float64frombits(((go._internal.math.Math_float64bits.float64bits(_t) & (-1073741824i64 : go.GoUInt64) : go.GoUInt64) + (1073741824i64 : go.GoUInt64) : go.GoUInt64));
        _s = (_t * _t : go.GoFloat64);
        _r = (_x / _s : go.GoFloat64);
        var _w = (_t + _t : go.GoFloat64);
        _r = (((_r - _t : go.GoFloat64)) / ((_w + _r : go.GoFloat64)) : go.GoFloat64);
        _t = (_t + (_t * _r : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/cbrt.go#L81"
        if (_sign) {
            _t = -_t;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/cbrt.go#L84"
        return _t;
    }
