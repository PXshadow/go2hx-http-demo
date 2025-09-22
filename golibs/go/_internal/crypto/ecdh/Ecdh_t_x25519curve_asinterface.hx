package go._internal.crypto.ecdh;
class T_x25519Curve_asInterface {
    @:keep
    public dynamic function newPublicKey(_key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>; var _1 : go.Error; } return @:_0 __self__.value.newPublicKey(_key);
    @:keep
    public dynamic function newPrivateKey(_key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } return @:_0 __self__.value.newPrivateKey(_key);
    @:keep
    public dynamic function generateKey(_rand:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; } return @:_0 __self__.value.generateKey(_rand);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.ecdh.Ecdh_t_x25519curvepointer.T_x25519CurvePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
