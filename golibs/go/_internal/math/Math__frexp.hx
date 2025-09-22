package go._internal.math;
import go._internal.math.bits.Bits;
function _frexp(_f:go.GoFloat64):{ var _0 : go.GoFloat64; var _1 : go.GoInt; } {
        var _frac = (0 : go.GoFloat64), _exp = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/frexp.go#L26"
        if (_f == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/frexp.go#L28"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; } = { _0 : _f, _1 : (0 : go.GoInt) };
                _frac = __tmp__._0;
                _exp = __tmp__._1;
                __tmp__;
            };
        } else if ((go._internal.math.Math_isinf.isInf(_f, (0 : go.GoInt)) || go._internal.math.Math_isnan.isNaN(_f) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/frexp.go#L30"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoInt; } = { _0 : _f, _1 : (0 : go.GoInt) };
                _frac = __tmp__._0;
                _exp = __tmp__._1;
                __tmp__;
            };
        };
        {
            var __tmp__ = go._internal.math.Math__normalize._normalize(_f);
            _f = @:tmpset0 __tmp__._0;
            _exp = @:tmpset0 __tmp__._1;
        };
        var _x = (go._internal.math.Math_float64bits.float64bits(_f) : go.GoUInt64);
        _exp = (_exp + (((((((_x >> (52i64 : go.GoUInt64) : go.GoUInt64)) & (2047i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt) - (1023 : go.GoInt) : go.GoInt) + (1 : go.GoInt) : go.GoInt)) : go.GoInt);
        _x = (_x & ((((9218868437227405312i64 : go.GoUInt64)) ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64);
        _x = (_x | ((4602678819172646912i64 : go.GoUInt64)) : go.GoUInt64);
        _frac = go._internal.math.Math_float64frombits.float64frombits(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/frexp.go#L38"
        return { _0 : _frac, _1 : _exp };
    }
