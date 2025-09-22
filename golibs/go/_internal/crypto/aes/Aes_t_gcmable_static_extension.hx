package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep class T_gcmAble_static_extension {
    @:interfacetypeffun
    static public function newGCM(t:go._internal.crypto.aes.Aes_t_gcmable.T_gcmAble, _nonceSize:go.GoInt, _tagSize:go.GoInt):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; } return t.newGCM(_nonceSize, _tagSize);
}
