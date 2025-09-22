package go.crypto.rand;
/**
    * Reader is a global, shared instance of a cryptographically
    * secure random number generator.
    * 
    * On Linux, FreeBSD, Dragonfly, NetBSD and Solaris, Reader uses getrandom(2) if
    * available, /dev/urandom otherwise.
    * On OpenBSD and macOS, Reader uses getentropy(2).
    * On other Unix-like systems, Reader reads from /dev/urandom.
    * On Windows systems, Reader uses the RtlGenRandom API.
    * On JS/Wasm, Reader uses the Web Crypto API.
    * On WASIP1/Wasm, Reader uses random_get from wasi_snapshot_preview1.
    
    
**/
var reader(get, set) : go._internal.io.Io_reader.Reader;
private function get_reader():go._internal.io.Io_reader.Reader return go._internal.crypto.rand.Rand_reader.reader;
private function set_reader(v:go._internal.io.Io_reader.Reader):go._internal.io.Io_reader.Reader {
    go._internal.crypto.rand.Rand_reader.reader = v;
    return v;
}
/**
    * Package rand implements a cryptographically secure
    * random number generator.
**/
class Rand {
    /**
        * Read is a helper function that calls Reader.Read using io.ReadFull.
        * On return, n == len(b) if and only if err == nil.
        * @see https://pkg.go.dev/crypto/rand/#Read
    **/
    static public inline function read(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return go._internal.crypto.rand.Rand_read.read(_b);
    /**
        * Prime returns a number of the given bit length that is prime with high probability.
        * Prime will return error for any error returned by rand.Read or if bits < 2.
        * @see https://pkg.go.dev/crypto/rand/#Prime
    **/
    static public inline function prime(_rand:go._internal.io.Io_reader.Reader, _bits:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Error; } return go._internal.crypto.rand.Rand_prime.prime(_rand, _bits);
    /**
        * Int returns a uniform random value in [0, max). It panics if max <= 0.
        * @see https://pkg.go.dev/crypto/rand/#Int_
    **/
    static public inline function int_(_rand:go._internal.io.Io_reader.Reader, _max:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Error; } return go._internal.crypto.rand.Rand_int_.int_(_rand, _max);
}
