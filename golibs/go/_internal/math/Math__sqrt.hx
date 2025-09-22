package go._internal.math;
import go._internal.math.bits.Bits;
inline function _sqrt(_x:go.GoFloat64):go.GoFloat64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L102"
        if (((_x == ((0 : go.GoFloat64)) || go._internal.math.Math_isnan.isNaN(_x) : Bool) || go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L104"
            return _x;
        } else if ((_x < (0 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L106"
            return go._internal.math.Math_nan.naN();
        };
        var _ix = (go._internal.math.Math_float64bits.float64bits(_x) : go.GoUInt64);
        var _exp = ((((_ix >> (52i64 : go.GoUInt64) : go.GoUInt64)) & (2047i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L111"
        if (_exp == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L112"
            while ((_ix & (4503599627370496i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64))) {
                _ix = (_ix << ((1i64 : go.GoUInt64)) : go.GoUInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L114"
                _exp--;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L116"
            _exp++;
        };
        _exp = (_exp - ((1023 : go.GoInt)) : go.GoInt);
        _ix = (_ix & ((((9218868437227405312i64 : go.GoUInt64)) ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64);
        _ix = (_ix | ((4503599627370496i64 : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L121"
        if ((_exp & (1 : go.GoInt) : go.GoInt) == ((1 : go.GoInt))) {
            _ix = (_ix << ((1i64 : go.GoUInt64)) : go.GoUInt64);
        };
        _exp = (_exp >> ((1i64 : go.GoUInt64)) : go.GoInt);
        _ix = (_ix << ((1i64 : go.GoUInt64)) : go.GoUInt64);
        var _q:go.GoUInt64 = (0 : go.GoUInt64), _s:go.GoUInt64 = (0 : go.GoUInt64);
        var _r = ((9007199254740992i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L129"
        while (_r != ((0i64 : go.GoUInt64))) {
            var _t = (_s + _r : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L131"
            if ((_t <= _ix : Bool)) {
                _s = (_t + _r : go.GoUInt64);
                _ix = (_ix - (_t) : go.GoUInt64);
                _q = (_q + (_r) : go.GoUInt64);
            };
            _ix = (_ix << ((1i64 : go.GoUInt64)) : go.GoUInt64);
            _r = (_r >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L140"
        if (_ix != ((0i64 : go.GoUInt64))) {
            _q = (_q + ((_q & (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        };
        _ix = ((_q >> (1i64 : go.GoUInt64) : go.GoUInt64) + ((((_exp - (1 : go.GoInt) : go.GoInt) + (1023 : go.GoInt) : go.GoInt) : go.GoUInt64) << (52i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sqrt.go#L144"
        return go._internal.math.Math_float64frombits.float64frombits(_ix);
    }
