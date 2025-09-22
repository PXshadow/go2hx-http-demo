package go._internal.math;
import go._internal.math.bits.Bits;
function sincos(_x:go.GoFloat64):{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } {
        var _sin = (0 : go.GoFloat64), _cos = (0 : go.GoFloat64);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L23"
        if (_x == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L25"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } = { _0 : _x, _1 : (1 : go.GoFloat64) };
                _sin = __tmp__._0;
                _cos = __tmp__._1;
                __tmp__;
            };
        } else if ((go._internal.math.Math_isnan.isNaN(_x) || go._internal.math.Math_isinf.isInf(_x, (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L27"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : go.GoFloat64; } = { _0 : go._internal.math.Math_nan.naN(), _1 : go._internal.math.Math_nan.naN() };
                _sin = __tmp__._0;
                _cos = __tmp__._1;
                __tmp__;
            };
        };
        var __tv0 = (false : Bool), __tv1 = (false : Bool);
var _cosSign = __tv1, _sinSign = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L32"
        if ((_x < (0 : go.GoFloat64) : Bool)) {
            _x = -_x;
            _sinSign = true;
        };
        var _j:go.GoUInt64 = (0 : go.GoUInt64);
        var _y:go.GoFloat64 = (0 : go.GoFloat64), _z:go.GoFloat64 = (0 : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L39"
        if ((_x >= (5.36870912e+08 : go.GoFloat64) : Bool)) {
            {
                var __tmp__ = go._internal.math.Math__trigreduce._trigReduce(_x);
                _j = @:tmpset0 __tmp__._0;
                _z = @:tmpset0 __tmp__._1;
            };
        } else {
            _j = ((_x * (1.2732395447351628 : go.GoFloat64) : go.GoFloat64) : go.GoUInt64);
            _y = (_j : go.GoFloat64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L45"
            if ((_j & (1i64 : go.GoUInt64) : go.GoUInt64) == ((1i64 : go.GoUInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L46"
                _j++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L47"
                _y++;
            };
            _j = (_j & ((7i64 : go.GoUInt64)) : go.GoUInt64);
            _z = (((((_x - (_y * (0.7853981256484985 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) - (_y * (3.774894707930798e-08 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64)) - (_y * (2.6951514290790595e-15 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L52"
        if ((_j > (3i64 : go.GoUInt64) : Bool)) {
            _j = (_j - ((4i64 : go.GoUInt64)) : go.GoUInt64);
            {
                final __tmp__0 = !_sinSign;
                final __tmp__1 = !_cosSign;
                _sinSign = @:binopAssign __tmp__0;
                _cosSign = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L56"
        if ((_j > (1i64 : go.GoUInt64) : Bool)) {
            _cosSign = !_cosSign;
        };
        var _zz = (_z * _z : go.GoFloat64);
        _cos = (((1 : go.GoFloat64) - ((0.5 : go.GoFloat64) * _zz : go.GoFloat64) : go.GoFloat64) + ((_zz * _zz : go.GoFloat64) * ((((((((((((((((go._internal.math.Math___cos.__cos[(0 : go.GoInt)] * _zz : go.GoFloat64)) + go._internal.math.Math___cos.__cos[(1 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___cos.__cos[(2 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___cos.__cos[(3 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___cos.__cos[(4 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___cos.__cos[(5 : go.GoInt)] : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        _sin = (_z + ((_z * _zz : go.GoFloat64) * ((((((((((((((((go._internal.math.Math___sin.__sin[(0 : go.GoInt)] * _zz : go.GoFloat64)) + go._internal.math.Math___sin.__sin[(1 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___sin.__sin[(2 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___sin.__sin[(3 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___sin.__sin[(4 : go.GoInt)] : go.GoFloat64)) * _zz : go.GoFloat64) + go._internal.math.Math___sin.__sin[(5 : go.GoInt)] : go.GoFloat64)) : go.GoFloat64) : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L63"
        if (((_j == (1i64 : go.GoUInt64)) || (_j == (2i64 : go.GoUInt64)) : Bool)) {
            {
                final __tmp__0 = _cos;
                final __tmp__1 = _sin;
                _sin = @:binopAssign __tmp__0;
                _cos = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L66"
        if (_cosSign) {
            _cos = -_cos;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L69"
        if (_sinSign) {
            _sin = -_sin;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/sincos.go#L72"
        return { _0 : _sin, _1 : _cos };
    }
