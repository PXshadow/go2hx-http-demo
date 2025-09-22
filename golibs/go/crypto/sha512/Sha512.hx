package go.crypto.sha512;
/**
    * Size is the size, in bytes, of a SHA-512 checksum.
    
    
**/
var size : go.GoUInt64 = 64i64;
/**
    * Size224 is the size, in bytes, of a SHA-512/224 checksum.
    
    
**/
var size224 : go.GoUInt64 = 28i64;
/**
    * Size256 is the size, in bytes, of a SHA-512/256 checksum.
    
    
**/
var size256 : go.GoUInt64 = 32i64;
/**
    * Size384 is the size, in bytes, of a SHA-384 checksum.
    
    
**/
var size384 : go.GoUInt64 = 48i64;
/**
    * BlockSize is the block size, in bytes, of the SHA-512/224,
    * SHA-512/256, SHA-384 and SHA-512 hash functions.
    
    
**/
var blockSize : go.GoUInt64 = 128i64;
/**
    * Package sha512 implements the SHA-384, SHA-512, SHA-512/224, and SHA-512/256
    * hash algorithms as defined in FIPS 180-4.
    * 
    * All the hash.Hash implementations returned by this package also
    * implement encoding.BinaryMarshaler and encoding.BinaryUnmarshaler to
    * marshal and unmarshal the internal state of the hash.
**/
class Sha512 {
    /**
        * New returns a new hash.Hash computing the SHA-512 checksum.
        * @see https://pkg.go.dev/crypto/sha512/#New_
    **/
    static public inline function new_():go._internal.hash.Hash_hash.Hash return go._internal.crypto.sha512.Sha512_new_.new_();
    /**
        * New512_224 returns a new hash.Hash computing the SHA-512/224 checksum.
        * @see https://pkg.go.dev/crypto/sha512/#New512_224
    **/
    static public inline function new512_224():go._internal.hash.Hash_hash.Hash return go._internal.crypto.sha512.Sha512_new512_224.new512_224();
    /**
        * New512_256 returns a new hash.Hash computing the SHA-512/256 checksum.
        * @see https://pkg.go.dev/crypto/sha512/#New512_256
    **/
    static public inline function new512_256():go._internal.hash.Hash_hash.Hash return go._internal.crypto.sha512.Sha512_new512_256.new512_256();
    /**
        * New384 returns a new hash.Hash computing the SHA-384 checksum.
        * @see https://pkg.go.dev/crypto/sha512/#New384
    **/
    static public inline function new384():go._internal.hash.Hash_hash.Hash return go._internal.crypto.sha512.Sha512_new384.new384();
    /**
        * Sum512 returns the SHA512 checksum of the data.
        * @see https://pkg.go.dev/crypto/sha512/#Sum512
    **/
    static public inline function sum512(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.sha512.Sha512_sum512.sum512(_data);
    /**
        * Sum384 returns the SHA384 checksum of the data.
        * @see https://pkg.go.dev/crypto/sha512/#Sum384
    **/
    static public inline function sum384(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.sha512.Sha512_sum384.sum384(_data);
    /**
        * Sum512_224 returns the Sum512/224 checksum of the data.
        * @see https://pkg.go.dev/crypto/sha512/#Sum512_224
    **/
    static public inline function sum512_224(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.sha512.Sha512_sum512_224.sum512_224(_data);
    /**
        * Sum512_256 returns the Sum512/256 checksum of the data.
        * @see https://pkg.go.dev/crypto/sha512/#Sum512_256
    **/
    static public inline function sum512_256(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.sha512.Sha512_sum512_256.sum512_256(_data);
}
