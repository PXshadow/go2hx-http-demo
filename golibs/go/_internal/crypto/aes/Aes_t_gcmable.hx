package go._internal.crypto.aes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:interface typedef T_gcmAble = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function newGCM(_nonceSize:go.GoInt, _tagSize:go.GoInt):{ var _0 : go._internal.crypto.cipher.Cipher_aead.AEAD; var _1 : go.Error; };
};
