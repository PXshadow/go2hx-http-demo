package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
class T_projP1xP1_asInterface {
    @:keep
    public dynamic function double(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp2.T_projP2>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1> return @:_0 __self__.value.double(_p);
    @:keep
    public dynamic function subAffine(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1> return @:_0 __self__.value.subAffine(_p, _q);
    @:keep
    public dynamic function addAffine(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1> return @:_0 __self__.value.addAffine(_p, _q);
    @:keep
    public dynamic function sub(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1> return @:_0 __self__.value.sub(_p, _q);
    @:keep
    public dynamic function add(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>, _q:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projcached.T_projCached>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1.T_projP1xP1> return @:_0 __self__.value.add(_p, _q);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.edwards25519.Edwards25519_t_projp1xp1pointer.T_projP1xP1Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
