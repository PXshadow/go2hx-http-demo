package go._internal.crypto;
import go._internal.strconv.Strconv;
@:interface typedef SignerOpts = go.StructType & {
    /**
        * HashFunc returns an identifier for the hash function used to produce
        * the message passed to Signer.Sign, or else zero to indicate that no
        * hashing was done.
        
        
    **/
    @:interfacetypeffun
    public dynamic function hashFunc():go._internal.crypto.Crypto_hash.Hash;
};
