package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep class T_ctrAble_static_extension {
    @:interfacetypeffun
    static public function newCTR(t:go._internal.crypto.aes.Aes_t_ctrable.T_ctrAble, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream return t.newCTR(_iv);
}
