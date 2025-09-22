package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
function _quotToFloat64(_a:go._internal.math.big.Big_t_nat.T_nat, _b:go._internal.math.big.Big_t_nat.T_nat):{ var _0 : go.GoFloat64; var _1 : Bool; } {
        var _f = (0 : go.GoFloat64), _exact = false;
        {};
        var _alen = (_a._bitLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L194"
        if (_alen == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L195"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : true };
                _f = __tmp__._0;
                _exact = __tmp__._1;
                __tmp__;
            };
        };
        var _blen = (_b._bitLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L198"
        if (_blen == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L199"
            throw new go.AnyInterface(("division by zero" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _exp = (_alen - _blen : go.GoInt);
        var _a2:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _b2:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        _a2 = _a2._set(_a);
        _b2 = _b2._set(_b);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L212"
        {
            var _shift = ((54 : go.GoInt) - _exp : go.GoInt);
            if ((_shift > (0 : go.GoInt) : Bool)) {
                _a2 = _a2._shl(_a2, (_shift : go.GoUInt));
            } else if ((_shift < (0 : go.GoInt) : Bool)) {
                _b2 = _b2._shl(_b2, (-_shift : go.GoUInt));
            };
        };
        var _q:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var __tmp__ = _q._div(_a2, _a2, _b2), _q:go._internal.math.big.Big_t_nat.T_nat = __tmp__._0, _r:go._internal.math.big.Big_t_nat.T_nat = __tmp__._1;
        var _mantissa = (go._internal.math.big.Big__low64._low64(_q) : go.GoUInt64);
        var _haveRem = ((_r.length) > (0 : go.GoInt) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L228"
        if ((_mantissa >> (54i64 : go.GoUInt64) : go.GoUInt64) == ((1i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L229"
            if ((_mantissa & (1i64 : go.GoUInt64) : go.GoUInt64) == ((1i64 : go.GoUInt64))) {
                _haveRem = true;
            };
            _mantissa = (_mantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L233"
            _exp++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L235"
        if ((_mantissa >> (53i64 : go.GoUInt64) : go.GoUInt64) != ((1i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L236"
            throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("expected exactly %d bits of result" : go.GoString), new go.AnyInterface((54 : go.GoInt), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L240"
        if ((((-1074 : go.GoInt) <= _exp : Bool) && (_exp <= (-1022 : go.GoInt) : Bool) : Bool)) {
            var _shift = (((-1022 : go.GoInt) - ((_exp - (1 : go.GoInt) : go.GoInt)) : go.GoInt) : go.GoUInt);
            var _lostbits = (_mantissa & ((((1i64 : go.GoUInt64) << _shift : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
            _haveRem = (_haveRem || (_lostbits != (0i64 : go.GoUInt64)) : Bool);
            _mantissa = (_mantissa >> (_shift) : go.GoUInt64);
            _exp = (-1021 : go.GoInt);
        };
        _exact = !_haveRem;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L250"
        if ((_mantissa & (1i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            _exact = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L252"
            if ((_haveRem || ((_mantissa & (2i64 : go.GoUInt64) : go.GoUInt64) != (0i64 : go.GoUInt64)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L253"
                {
                    _mantissa++;
                    if ((_mantissa >= (18014398509481984i64 : go.GoUInt64) : Bool)) {
                        _mantissa = (_mantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L256"
                        _exp++;
                    };
                };
            };
        };
        _mantissa = (_mantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
        _f = go._internal.math.Math_ldexp.ldexp((_mantissa : go.GoFloat64), (_exp - (53 : go.GoInt) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L263"
        if (go._internal.math.Math_isinf.isInf(_f, (0 : go.GoInt))) {
            _exact = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L266"
        return { _0 : _f, _1 : _exact };
    }
