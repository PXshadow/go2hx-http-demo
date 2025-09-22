package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:interface typedef T_cbcDecAble = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function newCBCDecrypter(_iv:go.Slice<go.GoUInt8>):go._internal.crypto.cipher.Cipher_blockmode.BlockMode;
};
