package go._internal.math;
import go._internal.math.bits.Bits;
function _ldexp(_frac:go.GoFloat64, _exp:go.GoInt):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L24"
        if (_frac == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L26"
            return _frac;
        } else if ((go._internal.math.Math_isinf.isInf(_frac, (0 : go.GoInt)) || go._internal.math.Math_isnan.isNaN(_frac) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L28"
            return _frac;
        };
        var __tmp__ = go._internal.math.Math__normalize._normalize(_frac), _frac:go.GoFloat64 = __tmp__._0, _e:go.GoInt = __tmp__._1;
        _exp = (_exp + (_e) : go.GoInt);
        var _x = (go._internal.math.Math_float64bits.float64bits(_frac) : go.GoUInt64);
        _exp = (_exp + (((((_x >> (52i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt) & (2047 : go.GoInt) : go.GoInt) - (1023 : go.GoInt) : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L34"
        if ((_exp < (-1075 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L35"
            return go._internal.math.Math_copysign.copysign((0 : go.GoFloat64), _frac);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L37"
        if ((_exp > (1023 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L38"
            if ((_frac < (0 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L39"
                return go._internal.math.Math_inf.inf((-1 : go.GoInt));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L41"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        };
        var _m:go.GoFloat64 = (1 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L44"
        if ((_exp < (-1022 : go.GoInt) : Bool)) {
            _exp = (_exp + ((53 : go.GoInt)) : go.GoInt);
            _m = (1.1102230246251565e-16 : go.GoFloat64);
        };
        _x = (_x & ((((9218868437227405312i64 : go.GoUInt64)) ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64);
        _x = (_x | ((((_exp + (1023 : go.GoInt) : go.GoInt) : go.GoUInt64) << (52i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/ldexp.go#L50"
        return (_m * go._internal.math.Math_float64frombits.float64frombits(_x) : go.GoFloat64);
    }
