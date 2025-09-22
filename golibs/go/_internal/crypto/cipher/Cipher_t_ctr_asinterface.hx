package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
class T_ctr_asInterface {
    @:keep
    public dynamic function xORKeyStream(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.xORKeyStream(_dst, _src);
    @:keep
    public dynamic function _refill():Void @:_0 __self__.value._refill();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.cipher.Cipher_t_ctrpointer.T_ctrPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
