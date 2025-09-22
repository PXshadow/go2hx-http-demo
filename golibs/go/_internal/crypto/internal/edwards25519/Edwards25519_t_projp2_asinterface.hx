package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
class T_projP2_asInterface {
    @:keep
    public dynamic function fromP3(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> return @:_0 __self__.value.fromP3(_p);
    @:keep
    public dynamic function fromP1xP1(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> return @:_0 __self__.value.fromP1xP1(_p);
    @:keep
    public dynamic function zero():go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2> return @:_0 __self__.value.zero();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2pointer.T_projP2Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
