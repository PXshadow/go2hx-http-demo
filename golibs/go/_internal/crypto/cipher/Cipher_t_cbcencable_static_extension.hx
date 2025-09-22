package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep class T_cbcEncAble_static_extension {
    @:interfacetypeffun
    static public function newCBCEncrypter(t:go._internal.crypto.cipher.Cipher_t_cbcencable.T_cbcEncAble, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode return t.newCBCEncrypter(_iv);
}
