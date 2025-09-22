package go.crypto.subtle;
/**
    * Package subtle implements functions that are often useful in cryptographic
    * code but require careful thought to use correctly.
**/
class Subtle {
    /**
        * ConstantTimeCompare returns 1 if the two slices, x and y, have equal contents
        * and 0 otherwise. The time taken is a function of the length of the slices and
        * is independent of the contents. If the lengths of x and y do not match it
        * returns 0 immediately.
        * @see https://pkg.go.dev/crypto/subtle/#ConstantTimeCompare
    **/
    static public inline function constantTimeCompare(_x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):go.GoInt return go._internal.crypto.subtle.Subtle_constanttimecompare.constantTimeCompare(_x, _y);
    /**
        * ConstantTimeSelect returns x if v == 1 and y if v == 0.
        * Its behavior is undefined if v takes any other value.
        * @see https://pkg.go.dev/crypto/subtle/#ConstantTimeSelect
    **/
    static public inline function constantTimeSelect(_v:go.GoInt, _x:go.GoInt, _y:go.GoInt):go.GoInt return go._internal.crypto.subtle.Subtle_constanttimeselect.constantTimeSelect(_v, _x, _y);
    /**
        * ConstantTimeByteEq returns 1 if x == y and 0 otherwise.
        * @see https://pkg.go.dev/crypto/subtle/#ConstantTimeByteEq
    **/
    static public inline function constantTimeByteEq(_x:go.GoUInt8, _y:go.GoUInt8):go.GoInt return go._internal.crypto.subtle.Subtle_constanttimebyteeq.constantTimeByteEq(_x, _y);
    /**
        * ConstantTimeEq returns 1 if x == y and 0 otherwise.
        * @see https://pkg.go.dev/crypto/subtle/#ConstantTimeEq
    **/
    static public inline function constantTimeEq(_x:go.GoInt32, _y:go.GoInt32):go.GoInt return go._internal.crypto.subtle.Subtle_constanttimeeq.constantTimeEq(_x, _y);
    /**
        * ConstantTimeCopy copies the contents of y into x (a slice of equal length)
        * if v == 1. If v == 0, x is left unchanged. Its behavior is undefined if v
        * takes any other value.
        * @see https://pkg.go.dev/crypto/subtle/#ConstantTimeCopy
    **/
    static public inline function constantTimeCopy(_v:go.GoInt, _x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):Void go._internal.crypto.subtle.Subtle_constanttimecopy.constantTimeCopy(_v, _x, _y);
    /**
        * ConstantTimeLessOrEq returns 1 if x <= y and 0 otherwise.
        * Its behavior is undefined if x or y are negative or > 2**31 - 1.
        * @see https://pkg.go.dev/crypto/subtle/#ConstantTimeLessOrEq
    **/
    static public inline function constantTimeLessOrEq(_x:go.GoInt, _y:go.GoInt):go.GoInt return go._internal.crypto.subtle.Subtle_constanttimelessoreq.constantTimeLessOrEq(_x, _y);
    /**
        * XORBytes sets dst[i] = x[i] ^ y[i] for all i < n = min(len(x), len(y)),
        * returning n, the number of bytes written to dst.
        * If dst does not have length at least n,
        * XORBytes panics without writing anything to dst.
        * @see https://pkg.go.dev/crypto/subtle/#XORBytes
    **/
    static public inline function xORBytes(_dst:go.Slice<go.GoUInt8>, _x:go.Slice<go.GoUInt8>, _y:go.Slice<go.GoUInt8>):go.GoInt return go._internal.crypto.subtle.Subtle_xorbytes.xORBytes(_dst, _x, _y);
}
