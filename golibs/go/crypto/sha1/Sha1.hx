package go.crypto.sha1;
/**
    * The size of a SHA-1 checksum in bytes.
    
    
**/
var size : go.GoUInt64 = 20i64;
/**
    * The blocksize of SHA-1 in bytes.
    
    
**/
var blockSize : go.GoUInt64 = 64i64;
/**
    * Package sha1 implements the SHA-1 hash algorithm as defined in RFC 3174.
    * 
    * SHA-1 is cryptographically broken and should not be used for secure
    * applications.
**/
class Sha1 {
    /**
        * New returns a new hash.Hash computing the SHA1 checksum. The Hash also
        * implements encoding.BinaryMarshaler and encoding.BinaryUnmarshaler to
        * marshal and unmarshal the internal state of the hash.
        * @see https://pkg.go.dev/crypto/sha1/#New_
    **/
    static public inline function new_():go._internal.hash.Hash_hash.Hash return go._internal.crypto.sha1.Sha1_new_.new_();
    /**
        * Sum returns the SHA-1 checksum of the data.
        * @see https://pkg.go.dev/crypto/sha1/#Sum
    **/
    static public inline function sum(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.sha1.Sha1_sum.sum(_data);
}
