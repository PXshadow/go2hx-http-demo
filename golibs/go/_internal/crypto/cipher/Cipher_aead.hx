package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:interface typedef AEAD = go.StructType & {
    /**
        * NonceSize returns the size of the nonce that must be passed to Seal
        * and Open.
        
        
    **/
    @:interfacetypeffun
    public dynamic function nonceSize():go.GoInt;
    /**
        * Overhead returns the maximum difference between the lengths of a
        * plaintext and its ciphertext.
        
        
    **/
    @:interfacetypeffun
    public dynamic function overhead():go.GoInt;
    /**
        * Seal encrypts and authenticates plaintext, authenticates the
        * additional data and appends the result to dst, returning the updated
        * slice. The nonce must be NonceSize() bytes long and unique for all
        * time, for a given key.
        * 
        * To reuse plaintext's storage for the encrypted output, use plaintext[:0]
        * as dst. Otherwise, the remaining capacity of dst must not overlap plaintext.
        
        
    **/
    @:interfacetypeffun
    public dynamic function seal(_dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _plaintext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8>;
    /**
        * Open decrypts and authenticates ciphertext, authenticates the
        * additional data and, if successful, appends the resulting plaintext
        * to dst, returning the updated slice. The nonce must be NonceSize()
        * bytes long and both it and the additional data must match the
        * value passed to Seal.
        * 
        * To reuse ciphertext's storage for the decrypted output, use ciphertext[:0]
        * as dst. Otherwise, the remaining capacity of dst must not overlap plaintext.
        * 
        * Even if the function fails, the contents of dst, up to its capacity,
        * may be overwritten.
        
        
    **/
    @:interfacetypeffun
    public dynamic function open(_dst:go.Slice<go.GoUInt8>, _nonce:go.Slice<go.GoUInt8>, _ciphertext:go.Slice<go.GoUInt8>, _additionalData:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; };
};
