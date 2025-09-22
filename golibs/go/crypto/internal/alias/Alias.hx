package go.crypto.internal.alias;
/**
    * Package alias implements memory aliasing tests.
    * This code also exists as golang.org/x/crypto/internal/alias.
**/
class Alias {
    /**
        * AnyOverlap reports whether x and y share memory at any (not necessarily
        * corresponding) index. The memory beyond the slice length is ignored.
        * @see https://pkg.go.dev/crypto/internal/alias/#AnyOverlap
    **/
    static public inline function anyOverlap(_x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):Bool return go._internal.crypto.internal.alias.Alias_anyoverlap.anyOverlap(_x, _y);
    /**
        * InexactOverlap reports whether x and y share memory at any non-corresponding
        * index. The memory beyond the slice length is ignored. Note that x and y can
        * have different lengths and still not have any inexact overlap.
        * 
        * InexactOverlap can be used to implement the requirements of the crypto/cipher
        * AEAD, Block, BlockMode and Stream interfaces.
        * @see https://pkg.go.dev/crypto/internal/alias/#InexactOverlap
    **/
    static public inline function inexactOverlap(_x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):Bool return go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap(_x, _y);
}
