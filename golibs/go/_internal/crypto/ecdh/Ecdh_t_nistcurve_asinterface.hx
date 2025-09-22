package go._internal.crypto.ecdh;
class T_nistCurve_asInterface<Point> {
    public var newPublicKey__tp__0 : (_key:go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_publickey.PublicKey>; var _1 : go.Error; };
    public var newPrivateKey__tp__0 : (_key:go.Slice<go.GoUInt8>) -> { var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; };
    public var generateKey__tp__0 : (_rand:go._internal.io.Io_reader.Reader) -> { var _0 : go.Ref<go._internal.crypto.ecdh.Ecdh_privatekey.PrivateKey>; var _1 : go.Error; };
    public var string__tp__0 : () -> go.GoString;
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.ecdh.Ecdh_t_nistcurvepointer.T_nistCurvePointer<Point>;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
