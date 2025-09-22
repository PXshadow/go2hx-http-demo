package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep class T_gcmAble_static_extension {
    @:interfacetypeffun
    static public function newGCM(t:go._internal.crypto.cipher.Cipher_t_gcmable.T_gcmAble, _nonceSize:go.GoInt, _tagSize:go.GoInt):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } return t.newGCM(_nonceSize, _tagSize);
}
