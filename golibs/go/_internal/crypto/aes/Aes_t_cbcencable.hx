package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:interface typedef T_cbcEncAble = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function newCBCEncrypter(_iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode;
};
