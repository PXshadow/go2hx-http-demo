package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
class PublicKey_asInterface {
    @:keep
    public dynamic function equal(_x:go._internal.crypto.Crypto_publickey.PublicKey):Bool return @:_0 __self__.value.equal(_x);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.ed25519.Ed25519_publickeypointer.PublicKeyPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
