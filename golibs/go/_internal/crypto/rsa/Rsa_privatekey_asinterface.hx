package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
class PrivateKey_asInterface {
    @:keep
    public dynamic function precompute():Void @:_0 __self__.value.precompute();
    @:keep
    public dynamic function validate():go.Error return @:_0 __self__.value.validate();
    @:keep
    public dynamic function decrypt(_rand:go._internal.io.Io_reader.Reader, _ciphertext:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_decrypteropts.DecrypterOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.decrypt(_rand, _ciphertext, _opts);
    @:keep
    public dynamic function sign(_rand:go._internal.io.Io_reader.Reader, _digest:go.Slice<go.GoUInt8>, _opts:go._internal.crypto.Crypto_signeropts.SignerOpts):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.sign(_rand, _digest, _opts);
    @:keep
    public dynamic function equal(_x:go._internal.crypto.Crypto_privatekey.PrivateKey):Bool return @:_0 __self__.value.equal(_x);
    @:keep
    public dynamic function public_():go._internal.crypto.Crypto_publickey.PublicKey return @:_0 __self__.value.public_();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function size():go.GoInt return @:_0 __self__.value.size();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.rsa.Rsa_privatekeypointer.PrivateKeyPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
