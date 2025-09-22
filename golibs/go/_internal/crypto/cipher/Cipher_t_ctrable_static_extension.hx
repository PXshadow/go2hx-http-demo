package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep class T_ctrAble_static_extension {
    @:interfacetypeffun
    static public function newCTR(t:go._internal.crypto.cipher.Cipher_t_ctrable.T_ctrAble, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_stream.Stream return t.newCTR(_iv);
}
