package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep class T_cbcEncAble_static_extension {
    @:interfacetypeffun
    static public function newCBCEncrypter(t:go._internal.crypto.aes.Aes_t_cbcencable.T_cbcEncAble, _iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode return t.newCBCEncrypter(_iv);
}
