package go.crypto.md5;
/**
    * The size of an MD5 checksum in bytes.
    
    
**/
var size : go.GoUInt64 = 16i64;
/**
    * The blocksize of MD5 in bytes.
    
    
**/
var blockSize : go.GoUInt64 = 64i64;
/**
    * Package md5 implements the MD5 hash algorithm as defined in RFC 1321.
    * 
    * MD5 is cryptographically broken and should not be used for secure
    * applications.
**/
class Md5 {
    /**
        * New returns a new hash.Hash computing the MD5 checksum. The Hash also
        * implements encoding.BinaryMarshaler and encoding.BinaryUnmarshaler to
        * marshal and unmarshal the internal state of the hash.
        * @see https://pkg.go.dev/crypto/md5/#New_
    **/
    static public inline function new_():go._internal.hash.Hash_hash.Hash return go._internal.crypto.md5.Md5_new_.new_();
    /**
        * Sum returns the MD5 checksum of the data.
        * @see https://pkg.go.dev/crypto/md5/#Sum
    **/
    static public inline function sum(_data:go.Slice<go.GoUInt8>):go.GoArray<go.GoUInt8> return go._internal.crypto.md5.Md5_sum.sum(_data);
}
