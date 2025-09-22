package go.crypto.sha256;
/**
    * The size of a SHA256 checksum in bytes.
    
    
**/
var size : go.GoUInt64 = 32i64;
/**
    * The size of a SHA224 checksum in bytes.
    
    
**/
var size224 : go.GoUInt64 = 28i64;
/**
    * The blocksize of SHA256 and SHA224 in bytes.
    
    
**/
var blockSize : go.GoUInt64 = 64i64;
/**
    * Package sha256 implements the SHA224 and SHA256 hash algorithms as defined
    * in FIPS 180-4.
**/
class Sha256 {
    /**
        * New returns a new hash.Hash computing the SHA256 checksum. The Hash
        * also implements encoding.BinaryMarshaler and
        * encoding.BinaryUnmarshaler to marshal and unmarshal the internal
        * state of the hash.
        * @see https://pkg.go.dev/crypto/sha256/#New_
    **/
    static public inline function new_():go._internal.hash.Hash_hash.Hash return go._internal.crypto.sha256.Sha256_new_.new_();
    /**
        * New224 returns a new hash.Hash computing the SHA224 checksum.
        * @see https://pkg.go.dev/crypto/sha256/#New224
    **/
    static public inline function new224():go._internal.hash.Hash_hash.Hash return go._internal.crypto.sha256.Sha256_new224.new224();
    /**
        * Sum256 returns the SHA256 checksum of the data.
        * @see https://pkg.go.dev/crypto/sha256/#Sum256
    **/
    static public inline function sum256(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.sha256.Sha256_sum256.sum256(_data);
    /**
        * Sum224 returns the SHA224 checksum of the data.
        * @see https://pkg.go.dev/crypto/sha256/#Sum224
    **/
    static public inline function sum224(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.sha256.Sha256_sum224.sum224(_data);
}
