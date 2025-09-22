package go._internal.crypto.internal.boring;
class PrivateKeyECDH_asInterface {
    @:keep
    public dynamic function publicKey():{ var _0 : go.Ref<go._internal.crypto.internal.boring.Boring_publickeyecdh.PublicKeyECDH>; var _1 : go.Error; } return @:_0 __self__.value.publicKey();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.internal.boring.Boring_privatekeyecdhpointer.PrivateKeyECDHPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
