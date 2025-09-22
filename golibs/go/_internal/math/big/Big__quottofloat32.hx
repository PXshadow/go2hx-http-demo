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
function _quotToFloat32(_a:go._internal.math.big.Big_t_nat.T_nat, _b:go._internal.math.big.Big_t_nat.T_nat):{ var _0 : go.GoFloat32; var _1 : Bool; } {
        var _f = (0 : go.GoFloat32), _exact = false;
        {};
        var _alen = (_a._bitLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L96"
        if (_alen == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L97"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : true };
                _f = __tmp__._0;
                _exact = __tmp__._1;
                __tmp__;
            };
        };
        var _blen = (_b._bitLen() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L100"
        if (_blen == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L101"
            throw new go.AnyInterface(("division by zero" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _exp = (_alen - _blen : go.GoInt);
        var _a2:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _b2:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        _a2 = _a2._set(_a);
        _b2 = _b2._set(_b);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L114"
        {
            var _shift = ((25 : go.GoInt) - _exp : go.GoInt);
            if ((_shift > (0 : go.GoInt) : Bool)) {
                _a2 = _a2._shl(_a2, (_shift : go.GoUInt));
            } else if ((_shift < (0 : go.GoInt) : Bool)) {
                _b2 = _b2._shl(_b2, (-_shift : go.GoUInt));
            };
        };
        var _q:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var __tmp__ = _q._div(_a2, _a2, _b2), _q:go._internal.math.big.Big_t_nat.T_nat = __tmp__._0, _r:go._internal.math.big.Big_t_nat.T_nat = __tmp__._1;
        var _mantissa = (go._internal.math.big.Big__low32._low32(_q) : go.GoUInt32);
        var _haveRem = ((_r.length) > (0 : go.GoInt) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L130"
        if ((_mantissa >> (25i64 : go.GoUInt64) : go.GoUInt32) == ((1u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L131"
            if ((_mantissa & (1u32 : go.GoUInt32) : go.GoUInt32) == ((1u32 : go.GoUInt32))) {
                _haveRem = true;
            };
            _mantissa = (_mantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L135"
            _exp++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L137"
        if ((_mantissa >> (24i64 : go.GoUInt64) : go.GoUInt32) != ((1u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L138"
            throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("expected exactly %d bits of result" : go.GoString), new go.AnyInterface((25 : go.GoInt), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L142"
        if ((((-149 : go.GoInt) <= _exp : Bool) && (_exp <= (-126 : go.GoInt) : Bool) : Bool)) {
            var _shift = (((-126 : go.GoInt) - ((_exp - (1 : go.GoInt) : go.GoInt)) : go.GoInt) : go.GoUInt);
            var _lostbits = (_mantissa & ((((1u32 : go.GoUInt32) << _shift : go.GoUInt32) - (1u32 : go.GoUInt32) : go.GoUInt32)) : go.GoUInt32);
            _haveRem = (_haveRem || (_lostbits != (0u32 : go.GoUInt32)) : Bool);
            _mantissa = (_mantissa >> (_shift) : go.GoUInt32);
            _exp = (-125 : go.GoInt);
        };
        _exact = !_haveRem;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L152"
        if ((_mantissa & (1u32 : go.GoUInt32) : go.GoUInt32) != ((0u32 : go.GoUInt32))) {
            _exact = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L154"
            if ((_haveRem || ((_mantissa & (2u32 : go.GoUInt32) : go.GoUInt32) != (0u32 : go.GoUInt32)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L155"
                {
                    _mantissa++;
                    if ((_mantissa >= (33554432u32 : go.GoUInt32) : Bool)) {
                        _mantissa = (_mantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L158"
                        _exp++;
                    };
                };
            };
        };
        _mantissa = (_mantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt32);
        _f = (go._internal.math.Math_ldexp.ldexp((_mantissa : go.GoFloat64), (_exp - (24 : go.GoInt) : go.GoInt)) : go.GoFloat32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L165"
        if (go._internal.math.Math_isinf.isInf((_f : go.GoFloat64), (0 : go.GoInt))) {
            _exact = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/rat.go#L168"
        return { _0 : _f, _1 : _exact };
    }
