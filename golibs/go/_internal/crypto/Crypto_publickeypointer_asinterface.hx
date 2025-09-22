package go._internal.crypto;
import go._internal.strconv.Strconv;
class PublicKeyPointer_asInterface {
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.Crypto_publickeypointerpointer.PublicKeyPointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
