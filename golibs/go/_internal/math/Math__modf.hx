package go._internal.math;
import go._internal.math.bits.Bits;
function _modf(_f:go.GoFloat64):{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } {
        var _int = (0 : go.GoFloat64), _frac = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L22"
        if ((_f < (1 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L23"
            if ((_f < (0 : go.GoFloat64) : Bool)) {
                {
                    var __tmp__ = go._internal.math.Math_modf.modf(-_f);
                    _int = @:tmpset0 __tmp__._0;
                    _frac = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L26"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } = { _0 : -_int, _1 : -_frac };
                    _int = __tmp__._0;
                    _frac = __tmp__._1;
                    __tmp__;
                };
            } else if (_f == ((0 : go.GoFloat64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L28"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } = { _0 : _f, _1 : _f };
                    _int = __tmp__._0;
                    _frac = __tmp__._1;
                    __tmp__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L30"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } = { _0 : (0 : go.GoFloat64), _1 : _f };
                _int = __tmp__._0;
                _frac = __tmp__._1;
                __tmp__;
            };
        };
        var _x = (go._internal.math.Math_float64bits.float64bits(_f) : go.GoUInt64);
        var _e = ((((_x >> (52i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt) & (2047u32 : go.GoUInt) : go.GoUInt) - (1023u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L37"
        if ((_e < (52u32 : go.GoUInt) : Bool)) {
            _x = (_x & ((((((1i64 : go.GoUInt64) << (((52u32 : go.GoUInt) - _e : go.GoUInt)) : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64);
        };
        _int = go._internal.math.Math_float64frombits.float64frombits(_x);
        _frac = (_f - _int : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/modf.go#L42"
        return { _0 : _int, _1 : _frac };
    }
