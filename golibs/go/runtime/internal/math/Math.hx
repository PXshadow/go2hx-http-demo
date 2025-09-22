package go.runtime.internal.math;
/**
    
    
    
**/
var maxUintptr : go.GoUIntptr = 4294967295i64;
class Math {
    /**
        * MulUintptr returns a * b and whether the multiplication overflowed.
        * On supported platforms this is an intrinsic lowered by the compiler.
        * @see https://pkg.go.dev/runtime/internal/math/#MulUintptr
    **/
    static public inline function mulUintptr(_a:go.GoUIntptr, _b:go.GoUIntptr):{ var _0 : go.GoUIntptr; var _1 : Bool; } return go._internal.runtime.internal.math.Math_muluintptr.mulUintptr(_a, _b);
    /**
        * Mul64 returns the 128-bit product of x and y: (hi, lo) = x * y
        * with the product bits' upper half returned in hi and the lower
        * half returned in lo.
        * This is a copy from math/bits.Mul64
        * On supported platforms this is an intrinsic lowered by the compiler.
        * @see https://pkg.go.dev/runtime/internal/math/#Mul64
    **/
    static public inline function mul64(_x:go.GoUInt64, _y:go.GoUInt64):{ var _0 : go.GoUInt64; var _1 : go.GoUInt64; } return go._internal.runtime.internal.math.Math_mul64.mul64(_x, _y);
}
