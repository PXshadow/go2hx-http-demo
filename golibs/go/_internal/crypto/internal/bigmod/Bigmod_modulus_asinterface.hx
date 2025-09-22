package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
class Modulus_asInterface {
    @:keep
    public dynamic function nat():go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> return @:_0 __self__.value.nat();
    @:keep
    public dynamic function bitLen():go.GoInt return @:_0 __self__.value.bitLen();
    @:keep
    public dynamic function size():go.GoInt return @:_0 __self__.value.size();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.bigmod.Bigmod_moduluspointer.ModulusPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
