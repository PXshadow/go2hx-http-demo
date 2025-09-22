package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
class T_gcm_asInterface {
    @:keep
    public dynamic function _auth(_out:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>, _tagMask:go.Ref<go.GoArray<go.GoUInt8>>):Void @:_0 __self__.value._auth(_out, _ciphertext, _additionalData, _tagMask);
    @:keep
    public dynamic function _deriveCounter(_counter:go.Ref<go.GoArray<go.GoUInt8>>, _nonce:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._deriveCounter(_counter, _nonce);
    @:keep
    public dynamic function _counterCrypt(_out:go.Slice<go.GoUInt8>, _in:go.Slice<go.GoUInt8>, _counter:go.Ref<go.GoArray<go.GoUInt8>>):Void @:_0 __self__.value._counterCrypt(_out, _in, _counter);
    @:keep
    public dynamic function _update(_y:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>, _data:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._update(_y, _data);
    @:keep
    public dynamic function _updateBlocks(_y:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>, _blocks:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._updateBlocks(_y, _blocks);
    @:keep
    public dynamic function _mul(_y:go.Ref<go._internal.crypto.cipher.Cipher_t_gcmfieldelement.T_gcmFieldElement>):Void @:_0 __self__.value._mul(_y);
    @:keep
    public dynamic function open(_dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.open(_dst, _nonce, _ciphertext, _data);
    @:keep
    public dynamic function seal(_dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _data:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.seal(_dst, _nonce, _plaintext, _data);
    @:keep
    public dynamic function overhead():go.GoInt return @:_0 __self__.value.overhead();
    @:keep
    public dynamic function nonceSize():go.GoInt return @:_0 __self__.value.nonceSize();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.cipher.Cipher_t_gcmpointer.T_gcmPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
