package go._internal.crypto;
import go._internal.strconv.Strconv;
class Hash_asInterface {
    @:keep
    public dynamic function available():Bool return @:_0 __self__.value.available();
    @:keep
    public dynamic function new_():go._internal.hash.Hash_hash.Hash return @:_0 __self__.value.new_();
    @:keep
    public dynamic function size():go.GoInt return @:_0 __self__.value.size();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function hashFunc():go._internal.crypto.Crypto_hash.Hash return @:_0 __self__.value.hashFunc();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.Crypto_hashpointer.HashPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
