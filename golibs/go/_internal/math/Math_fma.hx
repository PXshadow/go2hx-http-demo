package go._internal.math;
import go._internal.math.bits.Bits;
function fMA(_x:go.GoFloat64, _y:go.GoFloat64, _z:go.GoFloat64):go.GoFloat64 {
        var __tv0 = (go._internal.math.Math_float64bits.float64bits(_x) : go.GoUInt64), __tv1 = (go._internal.math.Math_float64bits.float64bits(_y) : go.GoUInt64), __tv2 = (go._internal.math.Math_float64bits.float64bits(_z) : go.GoUInt64);
var _bz = __tv2, _by = __tv1, _bx = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L99"
        if (((((_x == ((0 : go.GoFloat64)) || _y == ((0 : go.GoFloat64)) : Bool) || _z == ((0 : go.GoFloat64)) : Bool) || (_bx & (9218868437227405312i64 : go.GoUInt64) : go.GoUInt64) == ((9218868437227405312i64 : go.GoUInt64)) : Bool) || ((_by & (9218868437227405312i64 : go.GoUInt64) : go.GoUInt64) == (9218868437227405312i64 : go.GoUInt64)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L100"
            return ((_x * _y : go.GoFloat64) + _z : go.GoFloat64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L104"
        if ((_bz & (9218868437227405312i64 : go.GoUInt64) : go.GoUInt64) == ((9218868437227405312i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L105"
            return _z;
        };
        var __tmp__ = go._internal.math.Math__split._split(_bx), _xs:go.GoUInt32 = __tmp__._0, _xe:go.GoInt32 = __tmp__._1, _xm:go.GoUInt64 = __tmp__._2;
        var __tmp__ = go._internal.math.Math__split._split(_by), _ys:go.GoUInt32 = __tmp__._0, _ye:go.GoInt32 = __tmp__._1, _ym:go.GoUInt64 = __tmp__._2;
        var __tmp__ = go._internal.math.Math__split._split(_bz), _zs:go.GoUInt32 = __tmp__._0, _ze:go.GoInt32 = __tmp__._1, _zm:go.GoUInt64 = __tmp__._2;
        var _pe = (((_xe + _ye : go.GoInt32) - (1023 : go.GoInt32) : go.GoInt32) + (1 : go.GoInt32) : go.GoInt32);
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64((_xm << (10i64 : go.GoUInt64) : go.GoUInt64), (_ym << (11i64 : go.GoUInt64) : go.GoUInt64)), _pm1:go.GoUInt64 = __tmp__._0, _pm2:go.GoUInt64 = __tmp__._1;
        var __tv0 = (_zm << (10i64 : go.GoUInt64) : go.GoUInt64), __tv1 = ((0i64 : go.GoUInt64) : go.GoUInt64);
var _zm2 = __tv1, _zm1 = __tv0;
        var _ps = (_xs ^ _ys : go.GoUInt32);
        var _is62zero = (((((-1 ^ _pm1) >> (62i64 : go.GoUInt64) : go.GoUInt64)) & (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt);
        {
            var __tmp__ = go._internal.math.Math__shl._shl(_pm1, _pm2, _is62zero);
            _pm1 = @:tmpset0 __tmp__._0;
            _pm2 = @:tmpset0 __tmp__._1;
        };
        _pe = (_pe - ((_is62zero : go.GoInt32)) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L131"
        if (((_pe < _ze : Bool) || (_pe == (_ze) && (_pm1 < _zm1 : Bool) : Bool) : Bool)) {
            {
                final __tmp__0 = _zs;
                final __tmp__1 = _ze;
                final __tmp__2 = _zm1;
                final __tmp__3 = _zm2;
                final __tmp__4 = _ps;
                final __tmp__5 = _pe;
                final __tmp__6 = _pm1;
                final __tmp__7 = _pm2;
                _ps = @:binopAssign __tmp__0;
                _pe = @:binopAssign __tmp__1;
                _pm1 = @:binopAssign __tmp__2;
                _pm2 = @:binopAssign __tmp__3;
                _zs = @:binopAssign __tmp__4;
                _ze = @:binopAssign __tmp__5;
                _zm1 = @:binopAssign __tmp__6;
                _zm2 = @:binopAssign __tmp__7;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L136"
        if ((((_ps != (_zs) && _pe == (_ze) : Bool) && _pm1 == (_zm1) : Bool) && (_pm2 == _zm2) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L137"
            return (0 : go.GoFloat64);
        };
        {
            var __tmp__ = go._internal.math.Math__shrcompress._shrcompress(_zm1, _zm2, ((_pe - _ze : go.GoInt32) : go.GoUInt));
            _zm1 = @:tmpset0 __tmp__._0;
            _zm2 = @:tmpset0 __tmp__._1;
        };
        var _m:go.GoUInt64 = (0 : go.GoUInt64), _c:go.GoUInt64 = (0 : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L145"
        if (_ps == (_zs)) {
            {
                var __tmp__ = go._internal.math.bits.Bits_add64.add64(_pm2, _zm2, (0i64 : go.GoUInt64));
                _pm2 = @:tmpset0 __tmp__._0;
                _c = @:tmpset0 __tmp__._1;
            };
            {
                var __tmp__ = go._internal.math.bits.Bits_add64.add64(_pm1, _zm1, _c);
                _pm1 = @:tmpset0 __tmp__._0;
            };
            _pe = (_pe - ((((-1 ^ _pm1) >> (63i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt32)) : go.GoInt32);
            {
                var __tmp__ = go._internal.math.Math__shrcompress._shrcompress(_pm1, _pm2, (((64i64 : go.GoUInt64) + (_pm1 >> (63i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoUInt));
                _pm1 = @:tmpset0 __tmp__._0;
                _m = @:tmpset0 __tmp__._1;
            };
        } else {
            {
                var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_pm2, _zm2, (0i64 : go.GoUInt64));
                _pm2 = @:tmpset0 __tmp__._0;
                _c = @:tmpset0 __tmp__._1;
            };
            {
                var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_pm1, _zm1, _c);
                _pm1 = @:tmpset0 __tmp__._0;
            };
            var _nz = (go._internal.math.Math__lz._lz(_pm1, _pm2) : go.GoInt32);
            _pe = (_pe - (_nz) : go.GoInt32);
            {
                var __tmp__ = go._internal.math.Math__shl._shl(_pm1, _pm2, ((_nz - (1 : go.GoInt32) : go.GoInt32) : go.GoUInt));
                _m = @:tmpset0 __tmp__._0;
                _pm2 = @:tmpset0 __tmp__._1;
            };
            _m = (_m | (go._internal.math.Math__nonzero._nonzero(_pm2)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L163"
        if (((_pe > (2045 : go.GoInt32) : Bool) || (_pe == ((2045 : go.GoInt32)) && (((_m + (512i64 : go.GoUInt64) : go.GoUInt64)) >> (63i64 : go.GoUInt64) : go.GoUInt64) == ((1i64 : go.GoUInt64)) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L165"
            return go._internal.math.Math_float64frombits.float64frombits((((_ps : go.GoUInt64) << (63i64 : go.GoUInt64) : go.GoUInt64) | (9218868437227405312i64 : go.GoUInt64) : go.GoUInt64));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L167"
        if ((_pe < (0 : go.GoInt32) : Bool)) {
            var _n = (-_pe : go.GoUInt);
            _m = ((_m >> _n : go.GoUInt64) | go._internal.math.Math__nonzero._nonzero((_m & ((((1i64 : go.GoUInt64) << _n : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64)) : go.GoUInt64);
            _pe = (0 : go.GoInt32);
        };
        _m = (((((_m + (512i64 : go.GoUInt64) : go.GoUInt64)) >> (10i64 : go.GoUInt64) : go.GoUInt64)) & (-1 ^ go._internal.math.Math__zero._zero((((_m & (1023i64 : go.GoUInt64) : go.GoUInt64)) ^ (512i64 : go.GoUInt64) : go.GoUInt64))) : go.GoUInt64);
        _pe = (_pe & (-(go._internal.math.Math__nonzero._nonzero(_m) : go.GoInt32)) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/fma.go#L174"
        return go._internal.math.Math_float64frombits.float64frombits(((((_ps : go.GoUInt64) << (63i64 : go.GoUInt64) : go.GoUInt64) + ((_pe : go.GoUInt64) << (52i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) + _m : go.GoUInt64));
    }
