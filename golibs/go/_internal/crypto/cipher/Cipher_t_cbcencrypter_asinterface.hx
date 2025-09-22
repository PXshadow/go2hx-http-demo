package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
class T_cbcEncrypter_asInterface {
    @:keep
    public dynamic function setIV(_iv:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.setIV(_iv);
    @:keep
    public dynamic function cryptBlocks(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.cryptBlocks(_dst, _src);
    @:keep
    public dynamic function blockSize():go.GoInt return @:_0 __self__.value.blockSize();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.cipher.Cipher_t_cbcencrypterpointer.T_cbcEncrypterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
