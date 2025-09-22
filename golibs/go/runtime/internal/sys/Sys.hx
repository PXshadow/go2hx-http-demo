package go.runtime.internal.sys;
/**
    * AIX requires a larger stack for syscalls.
    * The race build also needs more stack. See issue 54291.
    * This arithmetic must match that in cmd/internal/objabi/stack.go:stackGuardMultiplier.
    
    
**/
var stackGuardMultiplier : go.GoUInt64 = 1i64;
/**
    * DefaultPhysPageSize is the default physical page size.
    
    
**/
var defaultPhysPageSize : go.GoUInt64 = 65536i64;
/**
    * PCQuantum is the minimal unit for a program counter (1 on x86, 4 on most other systems).
    * The various PC tables record PC deltas pre-divided by PCQuantum.
    
    
**/
var pCQuantum : go.GoUInt64 = 1i64;
/**
    * Int64Align is the required alignment for a 64-bit integer (4 on 32-bit systems, 8 on 64-bit).
    
    
**/
var int64Align : go.GoUInt64 = 4i64;
/**
    * MinFrameSize is the size of the system-reserved words at the bottom
    * of a frame (just above the architectural stack pointer).
    * It is zero on x86 and PtrSize on most non-x86 (LR-based) systems.
    * On PowerPC it is larger, to cover three more reserved words:
    * the compiler word, the link editor word, and the TOC save word.
    
    
**/
var minFrameSize : go.GoUInt64 = 0i64;
/**
    * StackAlign is the required alignment of the SP register.
    * The stack must be at least word aligned, but some architectures require more.
    
    
**/
var stackAlign : go.GoUInt64 = 4i64;
/**
    * NotInHeap is a type must never be allocated from the GC'd heap or on the stack,
    * and is called not-in-heap.
    * 
    * Other types can embed NotInHeap to make it not-in-heap. Specifically, pointers
    * to these types must always fail the `runtime.inheap` check. The type may be used
    * for global variables, or for objects in unmanaged memory (e.g., allocated with
    * `sysAlloc`, `persistentalloc`, r`fixalloc`, or from a manually-managed span).
    * 
    * Specifically:
    * 
    * 1. `new(T)`, `make([]T)`, `append([]T, ...)` and implicit heap
    * allocation of T are disallowed. (Though implicit allocations are
    * disallowed in the runtime anyway.)
    * 
    * 2. A pointer to a regular type (other than `unsafe.Pointer`) cannot be
    * converted to a pointer to a not-in-heap type, even if they have the
    * same underlying type.
    * 
    * 3. Any type that containing a not-in-heap type is itself considered as not-in-heap.
    * 
    * - Structs and arrays are not-in-heap if their elements are not-in-heap.
    * - Maps and channels contains no-in-heap types are disallowed.
    * 
    * 4. Write barriers on pointers to not-in-heap types can be omitted.
    * 
    * The last point is the real benefit of NotInHeap. The runtime uses
    * it for low-level internal structures to avoid memory barriers in the
    * scheduler and the memory allocator where they are illegal or simply
    * inefficient. This mechanism is reasonably safe and does not compromise
    * the readability of the runtime.
    
    
    * @see https://pkg.go.dev/runtime/internal/sys/#NotInHeap
**/
@:eager typedef NotInHeap = go._internal.runtime.internal.sys.Sys_notinheap.NotInHeap;
@:eager typedef NotInHeap_asInterface = go._internal.runtime.internal.sys.Sys_notinheap_asinterface.NotInHeap_asInterface;
@:eager typedef NotInHeapPointer = go._internal.runtime.internal.sys.Sys_notinheappointer.NotInHeapPointer;
@:eager typedef NotInHeapPointer_asInterface = go._internal.runtime.internal.sys.Sys_notinheappointer_asinterface.NotInHeapPointer_asInterface;
@:eager typedef NotInHeapPointerPointer = go._internal.runtime.internal.sys.Sys_notinheappointerpointer.NotInHeapPointerPointer;
/**
    * package sys contains system- and configuration- and architecture-specific
    * constants used by the runtime.
**/
class Sys {
    /**
        * TrailingZeros32 returns the number of trailing zero bits in x; the result is 32 for x == 0.
        * @see https://pkg.go.dev/runtime/internal/sys/#TrailingZeros32
    **/
    static public inline function trailingZeros32(_x:go.GoUInt32):go.GoInt return go._internal.runtime.internal.sys.Sys_trailingzeros32.trailingZeros32(_x);
    /**
        * TrailingZeros64 returns the number of trailing zero bits in x; the result is 64 for x == 0.
        * @see https://pkg.go.dev/runtime/internal/sys/#TrailingZeros64
    **/
    static public inline function trailingZeros64(_x:go.GoUInt64):go.GoInt return go._internal.runtime.internal.sys.Sys_trailingzeros64.trailingZeros64(_x);
    /**
        * TrailingZeros8 returns the number of trailing zero bits in x; the result is 8 for x == 0.
        * @see https://pkg.go.dev/runtime/internal/sys/#TrailingZeros8
    **/
    static public inline function trailingZeros8(_x:go.GoUInt8):go.GoInt return go._internal.runtime.internal.sys.Sys_trailingzeros8.trailingZeros8(_x);
    /**
        * Len64 returns the minimum number of bits required to represent x; the result is 0 for x == 0.
        * 
        * nosplit because this is used in src/runtime/histogram.go, which make run in sensitive contexts.
        * 
        * go:nosplit
        * @see https://pkg.go.dev/runtime/internal/sys/#Len64
    **/
    static public inline function len64(_x:go.GoUInt64):go.GoInt return go._internal.runtime.internal.sys.Sys_len64.len64(_x);
    /**
        * OnesCount64 returns the number of one bits ("population count") in x.
        * @see https://pkg.go.dev/runtime/internal/sys/#OnesCount64
    **/
    static public inline function onesCount64(_x:go.GoUInt64):go.GoInt return go._internal.runtime.internal.sys.Sys_onescount64.onesCount64(_x);
    /**
        * LeadingZeros64 returns the number of leading zero bits in x; the result is 64 for x == 0.
        * @see https://pkg.go.dev/runtime/internal/sys/#LeadingZeros64
    **/
    static public inline function leadingZeros64(_x:go.GoUInt64):go.GoInt return go._internal.runtime.internal.sys.Sys_leadingzeros64.leadingZeros64(_x);
    /**
        * LeadingZeros8 returns the number of leading zero bits in x; the result is 8 for x == 0.
        * @see https://pkg.go.dev/runtime/internal/sys/#LeadingZeros8
    **/
    static public inline function leadingZeros8(_x:go.GoUInt8):go.GoInt return go._internal.runtime.internal.sys.Sys_leadingzeros8.leadingZeros8(_x);
    /**
        * Len8 returns the minimum number of bits required to represent x; the result is 0 for x == 0.
        * @see https://pkg.go.dev/runtime/internal/sys/#Len8
    **/
    static public inline function len8(_x:go.GoUInt8):go.GoInt return go._internal.runtime.internal.sys.Sys_len8.len8(_x);
    /**
        * Bswap64 returns its input with byte order reversed
        * 0x0102030405060708 -> 0x0807060504030201
        * @see https://pkg.go.dev/runtime/internal/sys/#Bswap64
    **/
    static public inline function bswap64(_x:go.GoUInt64):go.GoUInt64 return go._internal.runtime.internal.sys.Sys_bswap64.bswap64(_x);
    /**
        * Bswap32 returns its input with byte order reversed
        * 0x01020304 -> 0x04030201
        * @see https://pkg.go.dev/runtime/internal/sys/#Bswap32
    **/
    static public inline function bswap32(_x:go.GoUInt32):go.GoUInt32 return go._internal.runtime.internal.sys.Sys_bswap32.bswap32(_x);
    /**
        * Prefetch prefetches data from memory addr to cache
        * 
        * AMD64: Produce PREFETCHT0 instruction
        * 
        * ARM64: Produce PRFM instruction with PLDL1KEEP option
        * @see https://pkg.go.dev/runtime/internal/sys/#Prefetch
    **/
    static public inline function prefetch(_addr:go.GoUIntptr):Void go._internal.runtime.internal.sys.Sys_prefetch.prefetch(_addr);
    /**
        * PrefetchStreamed prefetches data from memory addr, with a hint that this data is being streamed.
        * That is, it is likely to be accessed very soon, but only once. If possible, this will avoid polluting the cache.
        * 
        * AMD64: Produce PREFETCHNTA instruction
        * 
        * ARM64: Produce PRFM instruction with PLDL1STRM option
        * @see https://pkg.go.dev/runtime/internal/sys/#PrefetchStreamed
    **/
    static public inline function prefetchStreamed(_addr:go.GoUIntptr):Void go._internal.runtime.internal.sys.Sys_prefetchstreamed.prefetchStreamed(_addr);
}
