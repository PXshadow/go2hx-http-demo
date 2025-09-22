package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep class AEAD_static_extension {
    @:interfacetypeffun
    static public function open(t:go._internal.crypto.cipher.Cipher_aead.AEAD, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return t.open(_dst, _nonce, _ciphertext, _additionalData);
    @:interfacetypeffun
    static public function seal(t:go._internal.crypto.cipher.Cipher_aead.AEAD, _dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return t.seal(_dst, _nonce, _plaintext, _additionalData);
    @:interfacetypeffun
    static public function overhead(t:go._internal.crypto.cipher.Cipher_aead.AEAD):go.GoInt return t.overhead();
    @:interfacetypeffun
    static public function nonceSize(t:go._internal.crypto.cipher.Cipher_aead.AEAD):go.GoInt return t.nonceSize();
}
