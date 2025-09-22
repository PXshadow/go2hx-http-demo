package go._internal.math;
import go._internal.math.bits.Bits;
function _log1p(_x:go.GoFloat64):go.GoFloat64 {
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L122"
        if (((_x < (-1 : go.GoFloat64) : Bool) || go._internal.math.Math_isnan.isNaN(_x) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L124"
            return go._internal.math.Math_nan.naN();
        } else if (_x == ((-1 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L126"
            return go._internal.math.Math_inf.inf((-1 : go.GoInt));
        } else if (go._internal.math.Math_isinf.isInf(_x, (1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L128"
            return go._internal.math.Math_inf.inf((1 : go.GoInt));
        };
        var _absx = (go._internal.math.Math_abs.abs(_x) : go.GoFloat64);
        var _f:go.GoFloat64 = (0 : go.GoFloat64);
        var _iu:go.GoUInt64 = (0 : go.GoUInt64);
        var _k = (1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L136"
        if ((_absx < (0.41421356237309503 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L137"
            if ((_absx < (1.862645149230957e-09 : go.GoFloat64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L138"
                if ((_absx < (5.551115123125783e-17 : go.GoFloat64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L139"
                    return _x;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L141"
                return (_x - ((_x * _x : go.GoFloat64) * (0.5 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L143"
            if ((_x > (-0.2928932188134525 : go.GoFloat64) : Bool)) {
                _k = (0 : go.GoInt);
                _f = _x;
                _iu = (1i64 : go.GoUInt64);
            };
        };
        var _c:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L151"
        if (_k != ((0 : go.GoInt))) {
            var _u:go.GoFloat64 = (0 : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L153"
            if ((_absx < (9.007199254740992e+15 : go.GoFloat64) : Bool)) {
                _u = ((1 : go.GoFloat64) + _x : go.GoFloat64);
                _iu = go._internal.math.Math_float64bits.float64bits(_u);
                _k = ((((_iu >> (52i64 : go.GoUInt64) : go.GoUInt64)) - (1023i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L158"
                if ((_k > (0 : go.GoInt) : Bool)) {
                    _c = ((1 : go.GoFloat64) - ((_u - _x : go.GoFloat64)) : go.GoFloat64);
                } else {
                    _c = (_x - ((_u - (1 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                };
                _c = (_c / (_u) : go.GoFloat64);
            } else {
                _u = _x;
                _iu = go._internal.math.Math_float64bits.float64bits(_u);
                _k = ((((_iu >> (52i64 : go.GoUInt64) : go.GoUInt64)) - (1023i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
                _c = (0 : go.GoFloat64);
            };
            _iu = (_iu & ((4503599627370495i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L171"
            if ((_iu < (1865452045155277i64 : go.GoUInt64) : Bool)) {
                _u = go._internal.math.Math_float64frombits.float64frombits((_iu | (4607182418800017408i64 : go.GoUInt64) : go.GoUInt64));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L174"
                _k++;
                _u = go._internal.math.Math_float64frombits.float64frombits((_iu | (4602678819172646912i64 : go.GoUInt64) : go.GoUInt64));
                _iu = ((((4503599627370496i64 : go.GoUInt64) - _iu : go.GoUInt64)) >> (2i64 : go.GoUInt64) : go.GoUInt64);
            };
            _f = (_u - (1 : go.GoFloat64) : go.GoFloat64);
        };
        var _hfsq = (((0.5 : go.GoFloat64) * _f : go.GoFloat64) * _f : go.GoFloat64);
        var _s:go.GoFloat64 = (0 : go.GoFloat64), r:go.GoFloat64 = (0 : go.GoFloat64), _z:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L182"
        if (_iu == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L183"
            if (_f == ((0 : go.GoFloat64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L184"
                if (_k == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L185"
                    return (0 : go.GoFloat64);
                };
                _c = (_c + (((_k : go.GoFloat64) * (1.9082149292705877e-10 : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L188"
                return (((_k : go.GoFloat64) * (0.6931471803691238 : go.GoFloat64) : go.GoFloat64) + _c : go.GoFloat64);
            };
            r = (_hfsq * (((1 : go.GoFloat64) - ((0.6666666666666666 : go.GoFloat64) * _f : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L191"
            if (_k == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L192"
                return (_f - r : go.GoFloat64);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L194"
            return (((_k : go.GoFloat64) * (0.6931471803691238 : go.GoFloat64) : go.GoFloat64) - ((((r - ((((_k : go.GoFloat64) * (1.9082149292705877e-10 : go.GoFloat64) : go.GoFloat64) + _c : go.GoFloat64)) : go.GoFloat64)) - _f : go.GoFloat64)) : go.GoFloat64);
        };
        _s = (_f / (((2 : go.GoFloat64) + _f : go.GoFloat64)) : go.GoFloat64);
        _z = (_s * _s : go.GoFloat64);
        r = (_z * (((0.6666666666666735 : go.GoFloat64) + (_z * (((0.3999999999940942 : go.GoFloat64) + (_z * (((0.2857142874366239 : go.GoFloat64) + (_z * (((0.22222198432149784 : go.GoFloat64) + (_z * (((0.1818357216161805 : go.GoFloat64) + (_z * (((0.15313837699209373 : go.GoFloat64) + (_z * (0.14798198605116586 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L199"
        if (_k == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L200"
            return (_f - ((_hfsq - (_s * ((_hfsq + r : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64)) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/log1p.go#L202"
        return (((_k : go.GoFloat64) * (0.6931471803691238 : go.GoFloat64) : go.GoFloat64) - ((((_hfsq - (((_s * ((_hfsq + r : go.GoFloat64)) : go.GoFloat64) + ((((_k : go.GoFloat64) * (1.9082149292705877e-10 : go.GoFloat64) : go.GoFloat64) + _c : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64)) - _f : go.GoFloat64)) : go.GoFloat64);
    }
