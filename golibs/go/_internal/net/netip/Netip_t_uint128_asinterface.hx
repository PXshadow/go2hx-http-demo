package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
class T_uint128_asInterface {
    @:keep
    public dynamic function _bitsClearedFrom(_bit:go.GoUInt8):go._internal.net.netip.Netip_t_uint128.T_uint128 return @:_0 __self__.value._bitsClearedFrom(_bit);
    @:keep
    public dynamic function _bitsSetFrom(_bit:go.GoUInt8):go._internal.net.netip.Netip_t_uint128.T_uint128 return @:_0 __self__.value._bitsSetFrom(_bit);
    @:keep
    public dynamic function _halves():go.GoArray<go.Pointer<go.GoUInt64>> return @:_0 __self__.value._halves();
    @:keep
    public dynamic function _addOne():go._internal.net.netip.Netip_t_uint128.T_uint128 return @:_0 __self__.value._addOne();
    @:keep
    public dynamic function _subOne():go._internal.net.netip.Netip_t_uint128.T_uint128 return @:_0 __self__.value._subOne();
    @:keep
    public dynamic function _not():go._internal.net.netip.Netip_t_uint128.T_uint128 return @:_0 __self__.value._not();
    @:keep
    public dynamic function _or(_m:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 return @:_0 __self__.value._or(_m);
    @:keep
    public dynamic function _xor(_m:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 return @:_0 __self__.value._xor(_m);
    @:keep
    public dynamic function _and(_m:go._internal.net.netip.Netip_t_uint128.T_uint128):go._internal.net.netip.Netip_t_uint128.T_uint128 return @:_0 __self__.value._and(_m);
    @:keep
    public dynamic function _isZero():Bool return @:_0 __self__.value._isZero();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.netip.Netip_t_uint128pointer.T_uint128Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
