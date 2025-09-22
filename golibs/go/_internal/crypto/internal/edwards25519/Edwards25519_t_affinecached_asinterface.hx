package go._internal.crypto.internal.edwards25519;
import go._internal.math.bits.Bits;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.subtle.Subtle;
class T_affineCached_asInterface {
    @:keep
    public dynamic function condNeg(_cond:go.GoInt):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached> return @:_0 __self__.value.condNeg(_cond);
    @:keep
    public dynamic function select(_a:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>, _b:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached>, _cond:go.GoInt):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached> return @:_0 __self__.value.select(_a, _b, _cond);
    @:keep
    public dynamic function fromP3(_p:go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_point.Point>):go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached> return @:_0 __self__.value.fromP3(_p);
    @:keep
    public dynamic function zero():go.Ref<go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecached.T_affineCached> return @:_0 __self__.value.zero();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.edwards25519.Edwards25519_t_affinecachedpointer.T_affineCachedPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
