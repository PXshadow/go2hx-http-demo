package go._internal.math;
import go._internal.math.bits.Bits;
function _trigReduce(_x:go.GoFloat64):{ var _0 : go.GoUInt64; var _1 : go.GoFloat64; } {
        var _j = (0 : go.GoUInt64), _z = (0 : go.GoFloat64);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/trig_reduce.go#L33"
        if ((_x < (0.7853981633974483 : go.GoFloat64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/trig_reduce.go#L34"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoFloat64; } = { _0 : (0i64 : go.GoUInt64), _1 : _x };
                _j = __tmp__._0;
                _z = __tmp__._1;
                __tmp__;
            };
        };
        var _ix = (go._internal.math.Math_float64bits.float64bits(_x) : go.GoUInt64);
        var _exp = (((((_ix >> (52i64 : go.GoUInt64) : go.GoUInt64) & (2047i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt) - (1023 : go.GoInt) : go.GoInt) - (52 : go.GoInt) : go.GoInt);
        _ix = (_ix & ((((9218868437227405312i64 : go.GoUInt64)) ^ (-1i64 : go.GoInt32) : go.GoUInt64)) : go.GoUInt64);
        _ix = (_ix | ((4503599627370496i64 : go.GoUInt64)) : go.GoUInt64);
        var __tv0 = (((_exp + (61 : go.GoInt) : go.GoInt) : go.GoUInt) / (64u32 : go.GoUInt) : go.GoUInt), __tv1 = (((_exp + (61 : go.GoInt) : go.GoInt) : go.GoUInt) % (64u32 : go.GoUInt) : go.GoUInt);
var _bitshift = __tv1, _digit = __tv0;
        var _z0 = (((go._internal.math.Math__mpi4._mPi4[(_digit : go.GoInt)] << _bitshift : go.GoUInt64)) | ((go._internal.math.Math__mpi4._mPi4[((_digit + (1u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] >> (((64u32 : go.GoUInt) - _bitshift : go.GoUInt)) : go.GoUInt64)) : go.GoUInt64);
        var _z1 = (((go._internal.math.Math__mpi4._mPi4[((_digit + (1u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] << _bitshift : go.GoUInt64)) | ((go._internal.math.Math__mpi4._mPi4[((_digit + (2u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] >> (((64u32 : go.GoUInt) - _bitshift : go.GoUInt)) : go.GoUInt64)) : go.GoUInt64);
        var _z2 = (((go._internal.math.Math__mpi4._mPi4[((_digit + (2u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] << _bitshift : go.GoUInt64)) | ((go._internal.math.Math__mpi4._mPi4[((_digit + (3u32 : go.GoUInt) : go.GoUInt) : go.GoInt)] >> (((64u32 : go.GoUInt) - _bitshift : go.GoUInt)) : go.GoUInt64)) : go.GoUInt64);
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_z2, _ix), _z2hi:go.GoUInt64 = __tmp__._0, __0:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_z1, _ix), _z1hi:go.GoUInt64 = __tmp__._0, _z1lo:go.GoUInt64 = __tmp__._1;
        var _z0lo = (_z0 * _ix : go.GoUInt64);
        var __tmp__ = go._internal.math.bits.Bits_add64.add64(_z1lo, _z2hi, (0i64 : go.GoUInt64)), _lo:go.GoUInt64 = __tmp__._0, _c:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_add64.add64(_z0lo, _z1hi, _c), _hi:go.GoUInt64 = __tmp__._0, __1:go.GoUInt64 = __tmp__._1;
        _j = (_hi >> (61i64 : go.GoUInt64) : go.GoUInt64);
        _hi = ((_hi << (3i64 : go.GoUInt64) : go.GoUInt64) | (_lo >> (61i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        var _lz = (go._internal.math.bits.Bits_leadingzeros64.leadingZeros64(_hi) : go.GoUInt);
        var _e = (((1023u32 : go.GoUInt) - ((_lz + (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt) : go.GoUInt64);
        _hi = (((_hi << ((_lz + (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt64)) | ((_lo >> (((64u32 : go.GoUInt) - ((_lz + (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt)) : go.GoUInt64)) : go.GoUInt64);
        _hi = (_hi >> ((12i64 : go.GoUInt64)) : go.GoUInt64);
        _hi = (_hi | ((_e << (52i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _z = go._internal.math.Math_float64frombits.float64frombits(_hi);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/trig_reduce.go#L68"
        if ((_j & (1i64 : go.GoUInt64) : go.GoUInt64) == ((1i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/trig_reduce.go#L69"
            _j++;
            _j = (_j & ((7i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/trig_reduce.go#L71"
            _z--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/trig_reduce.go#L74"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoFloat64; } = { _0 : _j, _1 : (_z * (0.7853981633974483 : go.GoFloat64) : go.GoFloat64) };
            _j = __tmp__._0;
            _z = __tmp__._1;
            __tmp__;
        };
    }
