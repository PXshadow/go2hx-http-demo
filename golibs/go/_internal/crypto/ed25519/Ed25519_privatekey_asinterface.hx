package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
class PrivateKey_asInterface {
    @:keep
    public dynamic function sign(_rand:go._internal.io.Io_reader.Reader, _message:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_signeropts.SignerOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.sign(_rand, _message, _opts);
    @:keep
    public dynamic function seed():go.Slice<go.GoUInt8> return @:_0 __self__.value.seed();
    @:keep
    public dynamic function equal(_x:go._internal.crypto.Crypto_privatekey.PrivateKey):Bool return @:_0 __self__.value.equal(_x);
    @:keep
    public dynamic function public_():go._internal.crypto.Crypto_publickey.PublicKey return @:_0 __self__.value.public_();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.ed25519.Ed25519_privatekeypointer.PrivateKeyPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
