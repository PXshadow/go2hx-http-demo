package go._internal.crypto.ecdh;
class PrivateKey_asInterface {
    @:keep
    public dynamic function public_():go._internal.crypto.Crypto_publickey.PublicKey return @:_0 __self__.value.public_();
    @:keep
    public dynamic function publicKey():go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey> return @:_0 __self__.value.publicKey();
    @:keep
    public dynamic function curve():go._internal.crypto.ecdh.Ecdh_curve.Curve return @:_0 __self__.value.curve();
    @:keep
    public dynamic function equal(_x:go._internal.crypto.Crypto_privatekey.PrivateKey):Bool return @:_0 __self__.value.equal(_x);
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function eCDH(_remote:go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.eCDH(_remote);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.ecdh.Ecdh_privatekeypointer.PrivateKeyPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
