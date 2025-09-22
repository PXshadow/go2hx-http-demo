package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
@:keep @:allow(go._internal.net.netip.Netip.T_uint128_asInterface) class T_uint128_static_extension {
    @:keep
    @:tdfield
    static public function _bitsClearedFrom( _u:go._internal.net.netip.Netip_t_uint128.T_uint128, _bit:go.GoUInt8):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L80"
        return _u._and(go._internal.net.netip.Netip__mask6._mask6((_bit : go.GoInt))?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _bitsSetFrom( _u:go._internal.net.netip.Netip_t_uint128.T_uint128, _bit:go.GoUInt8):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L74"
        return _u._or(go._internal.net.netip.Netip__mask6._mask6((_bit : go.GoInt))._not()?.__copy__())?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _halves( _u:go.Ref<go._internal.net.netip.Netip_t_uint128.T_uint128>):go.GoArray<go.Pointer<go.GoUInt64>> {
        @:recv var _u:go.Ref<go._internal.net.netip.Netip_t_uint128.T_uint128> = _u;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L68"
        return (new go.GoArray<go.Pointer<go.GoUInt64>>(2, 2, ...[go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._hi), go.Go.pointer((@:checkr _u ?? throw "null pointer dereference")._lo)]) : go.GoArray<go.Pointer<go.GoUInt64>>);
    }
    @:keep
    @:tdfield
    static public function _addOne( _u:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        var __tmp__ = go._internal.math.bits.Bits_add64.add64(_u._lo, (1i64 : go.GoUInt64), (0i64 : go.GoUInt64)), _lo:go.GoUInt64 = __tmp__._0, _carry:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L60"
        return (new go._internal.net.netip.Netip_t_uint128.T_uint128((_u._hi + _carry : go.GoUInt64), _lo) : go._internal.net.netip.Netip_t_uint128.T_uint128);
    }
    @:keep
    @:tdfield
    static public function _subOne( _u:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        var __tmp__ = go._internal.math.bits.Bits_sub64.sub64(_u._lo, (1i64 : go.GoUInt64), (0i64 : go.GoUInt64)), _lo:go.GoUInt64 = __tmp__._0, _borrow:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L54"
        return (new go._internal.net.netip.Netip_t_uint128.T_uint128((_u._hi - _borrow : go.GoUInt64), _lo) : go._internal.net.netip.Netip_t_uint128.T_uint128);
    }
    @:keep
    @:tdfield
    static public function _not( _u:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L48"
        return (new go._internal.net.netip.Netip_t_uint128.T_uint128((-1 ^ _u._hi), (-1 ^ _u._lo)) : go._internal.net.netip.Netip_t_uint128.T_uint128);
    }
    @:keep
    @:tdfield
    static public function _or( _u:go._internal.net.netip.Netip_t_uint128.T_uint128, _m:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L43"
        return (new go._internal.net.netip.Netip_t_uint128.T_uint128((_u._hi | _m._hi : go.GoUInt64), (_u._lo | _m._lo : go.GoUInt64)) : go._internal.net.netip.Netip_t_uint128.T_uint128);
    }
    @:keep
    @:tdfield
    static public function _xor( _u:go._internal.net.netip.Netip_t_uint128.T_uint128, _m:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L38"
        return (new go._internal.net.netip.Netip_t_uint128.T_uint128((_u._hi ^ _m._hi : go.GoUInt64), (_u._lo ^ _m._lo : go.GoUInt64)) : go._internal.net.netip.Netip_t_uint128.T_uint128);
    }
    @:keep
    @:tdfield
    static public function _and( _u:go._internal.net.netip.Netip_t_uint128.T_uint128, _m:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L33"
        return (new go._internal.net.netip.Netip_t_uint128.T_uint128((_u._hi & _m._hi : go.GoUInt64), (_u._lo & _m._lo : go.GoUInt64)) : go._internal.net.netip.Netip_t_uint128.T_uint128);
    }
    @:keep
    @:tdfield
    static public function _isZero( _u:go._internal.net.netip.Netip_t_uint128.T_uint128):Bool {
        @:recv var _u:go._internal.net.netip.Netip_t_uint128.T_uint128 = _u?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/netip/uint128.go#L29"
        return (_u._hi | _u._lo : go.GoUInt64) == ((0i64 : go.GoUInt64));
    }
}
