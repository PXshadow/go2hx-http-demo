package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:interface typedef Block = go.StructType & {
    /**
        * BlockSize returns the cipher's block size.
        
        
    **/
    @:interfacetypeffun
    public dynamic function blockSize():go.GoInt;
    /**
        * Encrypt encrypts the first block in src into dst.
        * Dst and src must overlap entirely or not at all.
        
        
    **/
    @:interfacetypeffun
    public dynamic function encrypt(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void;
    /**
        * Decrypt decrypts the first block in src into dst.
        * Dst and src must overlap entirely or not at all.
        
        
    **/
    @:interfacetypeffun
    public dynamic function decrypt(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void;
};
