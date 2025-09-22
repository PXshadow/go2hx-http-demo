package go.internal.bytealg;
/**
    * MaxLen is the maximum length of the string to be searched for (argument b) in Index.
    * If MaxLen is not 0, make sure MaxLen >= 4.
    
    
**/
var maxLen(get, set) : go.GoInt;
private function get_maxLen():go.GoInt return go._internal.internal.bytealg.Bytealg_maxlen.maxLen;
private function set_maxLen(v:go.GoInt):go.GoInt {
    go._internal.internal.bytealg.Bytealg_maxlen.maxLen = v;
    return v;
}
/**
    * PrimeRK is the prime base used in Rabin-Karp algorithm.
    
    
**/
var primeRK : go.GoUInt64 = 16777619i64;
/**
    
    
    
**/
var maxBruteForce : go.GoUInt64 = 0i64;
class Bytealg {
    /**
        * HashStrBytes returns the hash and the appropriate multiplicative
        * factor for use in Rabin-Karp algorithm.
        * @see https://pkg.go.dev/internal/bytealg/#HashStrBytes
    **/
    static public inline function hashStrBytes(_sep:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } return go._internal.internal.bytealg.Bytealg_hashstrbytes.hashStrBytes(_sep);
    /**
        * HashStr returns the hash and the appropriate multiplicative
        * factor for use in Rabin-Karp algorithm.
        * @see https://pkg.go.dev/internal/bytealg/#HashStr
    **/
    static public inline function hashStr(_sep:go.GoString):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } return go._internal.internal.bytealg.Bytealg_hashstr.hashStr(_sep);
    /**
        * HashStrRevBytes returns the hash of the reverse of sep and the
        * appropriate multiplicative factor for use in Rabin-Karp algorithm.
        * @see https://pkg.go.dev/internal/bytealg/#HashStrRevBytes
    **/
    static public inline function hashStrRevBytes(_sep:go.Slice<go.GoUInt8>):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } return go._internal.internal.bytealg.Bytealg_hashstrrevbytes.hashStrRevBytes(_sep);
    /**
        * HashStrRev returns the hash of the reverse of sep and the
        * appropriate multiplicative factor for use in Rabin-Karp algorithm.
        * @see https://pkg.go.dev/internal/bytealg/#HashStrRev
    **/
    static public inline function hashStrRev(_sep:go.GoString):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } return go._internal.internal.bytealg.Bytealg_hashstrrev.hashStrRev(_sep);
    /**
        * IndexRabinKarpBytes uses the Rabin-Karp search algorithm to return the index of the
        * first occurrence of substr in s, or -1 if not present.
        * @see https://pkg.go.dev/internal/bytealg/#IndexRabinKarpBytes
    **/
    static public inline function indexRabinKarpBytes(_s:go.Slice<go.GoUInt8>, _sep:go.Slice<go.GoUInt8>):go.GoInt return go._internal.internal.bytealg.Bytealg_indexrabinkarpbytes.indexRabinKarpBytes(_s, _sep);
    /**
        * IndexRabinKarp uses the Rabin-Karp search algorithm to return the index of the
        * first occurrence of substr in s, or -1 if not present.
        * @see https://pkg.go.dev/internal/bytealg/#IndexRabinKarp
    **/
    static public inline function indexRabinKarp(_s:go.GoString, _substr:go.GoString):go.GoInt return go._internal.internal.bytealg.Bytealg_indexrabinkarp.indexRabinKarp(_s, _substr);
    /**
        * MakeNoZero makes a slice of length and capacity n without zeroing the bytes.
        * It is the caller's responsibility to ensure uninitialized bytes
        * do not leak to the end user.
        * @see https://pkg.go.dev/internal/bytealg/#MakeNoZero
    **/
    static public inline function makeNoZero(_n:go.GoInt):go.Slice<go.GoUInt8> return go._internal.internal.bytealg.Bytealg_makenozero.makeNoZero(_n);
    /**
        * go:noescape
        * @see https://pkg.go.dev/internal/bytealg/#Compare
    **/
    static public inline function compare(_a:go.Slice<go.GoUInt8>, _b:go.Slice<go.GoUInt8>):go.GoInt return go._internal.internal.bytealg.Bytealg_compare.compare(_a, _b);
    /**
        
        * @see https://pkg.go.dev/internal/bytealg/#Count
    **/
    static public inline function count(_b:go.Slice<go.GoUInt8>, _c:go.GoUInt8):go.GoInt return go._internal.internal.bytealg.Bytealg_count.count(_b, _c);
    /**
        
        * @see https://pkg.go.dev/internal/bytealg/#CountString
    **/
    static public inline function countString(_s:go.GoString, _c:go.GoUInt8):go.GoInt return go._internal.internal.bytealg.Bytealg_countstring.countString(_s, _c);
    /**
        * Equal reports whether a and b
        * are the same length and contain the same bytes.
        * A nil argument is equivalent to an empty slice.
        * 
        * Equal is equivalent to bytes.Equal.
        * It is provided here for convenience,
        * because some packages cannot depend on bytes.
        * @see https://pkg.go.dev/internal/bytealg/#Equal
    **/
    static public inline function equal(_a:go.Slice<go.GoUInt8>, _b:go.Slice<go.GoUInt8>):Bool return go._internal.internal.bytealg.Bytealg_equal.equal(_a, _b);
    /**
        * Index returns the index of the first instance of b in a, or -1 if b is not present in a.
        * Requires 2 <= len(b) <= MaxLen.
        * @see https://pkg.go.dev/internal/bytealg/#Index
    **/
    static public inline function index(_a:go.Slice<go.GoUInt8>, _b:go.Slice<go.GoUInt8>):go.GoInt return go._internal.internal.bytealg.Bytealg_index.index(_a, _b);
    /**
        * IndexString returns the index of the first instance of b in a, or -1 if b is not present in a.
        * Requires 2 <= len(b) <= MaxLen.
        * @see https://pkg.go.dev/internal/bytealg/#IndexString
    **/
    static public inline function indexString(_a:go.GoString, _b:go.GoString):go.GoInt return go._internal.internal.bytealg.Bytealg_indexstring.indexString(_a, _b);
    /**
        * Cutover reports the number of failures of IndexByte we should tolerate
        * before switching over to Index.
        * n is the number of bytes processed so far.
        * See the bytes.Index implementation for details.
        * @see https://pkg.go.dev/internal/bytealg/#Cutover
    **/
    static public inline function cutover(_n:go.GoInt):go.GoInt return go._internal.internal.bytealg.Bytealg_cutover.cutover(_n);
    /**
        * go:noescape
        * @see https://pkg.go.dev/internal/bytealg/#IndexByte
    **/
    static public inline function indexByte(_b:go.Slice<go.GoUInt8>, _c:go.GoUInt8):go.GoInt return go._internal.internal.bytealg.Bytealg_indexbyte.indexByte(_b, _c);
    /**
        * go:noescape
        * @see https://pkg.go.dev/internal/bytealg/#IndexByteString
    **/
    static public inline function indexByteString(_s:go.GoString, _c:go.GoUInt8):go.GoInt return go._internal.internal.bytealg.Bytealg_indexbytestring.indexByteString(_s, _c);
}
