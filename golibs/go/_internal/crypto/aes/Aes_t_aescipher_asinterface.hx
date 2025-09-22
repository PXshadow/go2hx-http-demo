package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
class T_aesCipher_asInterface {
    @:keep
    public dynamic function decrypt(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.decrypt(_dst, _src);
    @:keep
    public dynamic function encrypt(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.encrypt(_dst, _src);
    @:keep
    public dynamic function blockSize():go.GoInt return @:_0 __self__.value.blockSize();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.aes.Aes_t_aescipherpointer.T_aesCipherPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
