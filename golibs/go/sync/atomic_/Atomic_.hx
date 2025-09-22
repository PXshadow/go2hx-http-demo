package go.sync.atomic_;
/**
    * A Bool is an atomic boolean value.
    * The zero value is false.
    
    
    * @see https://pkg.go.dev/sync/atomic_/#Bool_
**/
@:eager typedef Bool_ = go._internal.sync.atomic_.Atomic__bool_.Bool_;
/**
    * A Pointer is an atomic pointer of type *T. The zero value is a nil *T.
    
    
    * @see https://pkg.go.dev/sync/atomic_/#Pointer_
**/
@:eager typedef Pointer_<T_> = go._internal.sync.atomic_.Atomic__pointer_.Pointer_<T_>;
/**
    * An Int32 is an atomic int32. The zero value is zero.
    
    
    * @see https://pkg.go.dev/sync/atomic_/#Int32
**/
@:eager typedef Int32 = go._internal.sync.atomic_.Atomic__int32.Int32;
/**
    * An Int64 is an atomic int64. The zero value is zero.
    
    
    * @see https://pkg.go.dev/sync/atomic_/#Int64_
**/
@:eager typedef Int64_ = go._internal.sync.atomic_.Atomic__int64_.Int64_;
/**
    * A Uint32 is an atomic uint32. The zero value is zero.
    
    
    * @see https://pkg.go.dev/sync/atomic_/#Uint32
**/
@:eager typedef Uint32 = go._internal.sync.atomic_.Atomic__uint32.Uint32;
/**
    * A Uint64 is an atomic uint64. The zero value is zero.
    
    
    * @see https://pkg.go.dev/sync/atomic_/#Uint64
**/
@:eager typedef Uint64 = go._internal.sync.atomic_.Atomic__uint64.Uint64;
/**
    * A Uintptr is an atomic uintptr. The zero value is zero.
    
    
    * @see https://pkg.go.dev/sync/atomic_/#Uintptr
**/
@:eager typedef Uintptr = go._internal.sync.atomic_.Atomic__uintptr.Uintptr;
/**
    * A Value provides an atomic load and store of a consistently typed value.
    * The zero value for a Value returns nil from Load.
    * Once Store has been called, a Value must not be copied.
    * 
    * A Value must not be copied after first use.
    
    
    * @see https://pkg.go.dev/sync/atomic_/#Value
**/
@:eager typedef Value = go._internal.sync.atomic_.Atomic__value.Value;
@:eager typedef Bool__asInterface = go._internal.sync.atomic_.Atomic__bool__asinterface.Bool__asInterface;
@:eager typedef Bool_Pointer = go._internal.sync.atomic_.Atomic__bool_pointer.Bool_Pointer;
@:eager typedef Pointer__asInterface<T_> = go._internal.sync.atomic_.Atomic__pointer__asinterface.Pointer__asInterface<T_>;
@:eager typedef Pointer_Pointer<T_> = go._internal.sync.atomic_.Atomic__pointer_pointer.Pointer_Pointer<T_>;
@:eager typedef Int32_asInterface = go._internal.sync.atomic_.Atomic__int32_asinterface.Int32_asInterface;
@:eager typedef Int32Pointer = go._internal.sync.atomic_.Atomic__int32pointer.Int32Pointer;
@:eager typedef Int64__asInterface = go._internal.sync.atomic_.Atomic__int64__asinterface.Int64__asInterface;
@:eager typedef Int64_Pointer = go._internal.sync.atomic_.Atomic__int64_pointer.Int64_Pointer;
@:eager typedef Uint32_asInterface = go._internal.sync.atomic_.Atomic__uint32_asinterface.Uint32_asInterface;
@:eager typedef Uint32Pointer = go._internal.sync.atomic_.Atomic__uint32pointer.Uint32Pointer;
@:eager typedef Uint64_asInterface = go._internal.sync.atomic_.Atomic__uint64_asinterface.Uint64_asInterface;
@:eager typedef Uint64Pointer = go._internal.sync.atomic_.Atomic__uint64pointer.Uint64Pointer;
@:eager typedef Uintptr_asInterface = go._internal.sync.atomic_.Atomic__uintptr_asinterface.Uintptr_asInterface;
@:eager typedef UintptrPointer = go._internal.sync.atomic_.Atomic__uintptrpointer.UintptrPointer;
@:eager typedef Value_asInterface = go._internal.sync.atomic_.Atomic__value_asinterface.Value_asInterface;
@:eager typedef ValuePointer = go._internal.sync.atomic_.Atomic__valuepointer.ValuePointer;
@:eager typedef Bool_Pointer_asInterface = go._internal.sync.atomic_.Atomic__bool_pointer_asinterface.Bool_Pointer_asInterface;
@:eager typedef Bool_PointerPointer = go._internal.sync.atomic_.Atomic__bool_pointerpointer.Bool_PointerPointer;
@:eager typedef Pointer_Pointer_asInterface<T_> = go._internal.sync.atomic_.Atomic__pointer_pointer_asinterface.Pointer_Pointer_asInterface<T_>;
@:eager typedef Pointer_PointerPointer<T_> = go._internal.sync.atomic_.Atomic__pointer_pointerpointer.Pointer_PointerPointer<T_>;
@:eager typedef Int32Pointer_asInterface = go._internal.sync.atomic_.Atomic__int32pointer_asinterface.Int32Pointer_asInterface;
@:eager typedef Int32PointerPointer = go._internal.sync.atomic_.Atomic__int32pointerpointer.Int32PointerPointer;
@:eager typedef Int64_Pointer_asInterface = go._internal.sync.atomic_.Atomic__int64_pointer_asinterface.Int64_Pointer_asInterface;
@:eager typedef Int64_PointerPointer = go._internal.sync.atomic_.Atomic__int64_pointerpointer.Int64_PointerPointer;
@:eager typedef Uint32Pointer_asInterface = go._internal.sync.atomic_.Atomic__uint32pointer_asinterface.Uint32Pointer_asInterface;
@:eager typedef Uint32PointerPointer = go._internal.sync.atomic_.Atomic__uint32pointerpointer.Uint32PointerPointer;
@:eager typedef Uint64Pointer_asInterface = go._internal.sync.atomic_.Atomic__uint64pointer_asinterface.Uint64Pointer_asInterface;
@:eager typedef Uint64PointerPointer = go._internal.sync.atomic_.Atomic__uint64pointerpointer.Uint64PointerPointer;
@:eager typedef UintptrPointer_asInterface = go._internal.sync.atomic_.Atomic__uintptrpointer_asinterface.UintptrPointer_asInterface;
@:eager typedef UintptrPointerPointer = go._internal.sync.atomic_.Atomic__uintptrpointerpointer.UintptrPointerPointer;
@:eager typedef ValuePointer_asInterface = go._internal.sync.atomic_.Atomic__valuepointer_asinterface.ValuePointer_asInterface;
@:eager typedef ValuePointerPointer = go._internal.sync.atomic_.Atomic__valuepointerpointer.ValuePointerPointer;
/**
    * Package atomic provides low-level atomic memory primitives
    * useful for implementing synchronization algorithms.
    * 
    * These functions require great care to be used correctly.
    * Except for special, low-level applications, synchronization is better
    * done with channels or the facilities of the [sync] package.
    * Share memory by communicating;
    * don't communicate by sharing memory.
    * 
    * The swap operation, implemented by the SwapT functions, is the atomic
    * equivalent of:
    * 
    * 	old = *addr
    * 	*addr = new
    * 	return old
    * 
    * The compare-and-swap operation, implemented by the CompareAndSwapT
    * functions, is the atomic equivalent of:
    * 
    * 	if *addr == old {
    * 		*addr = new
    * 		return true
    * 	}
    * 	return false
    * 
    * The add operation, implemented by the AddT functions, is the atomic
    * equivalent of:
    * 
    * 	*addr += delta
    * 	return *addr
    * 
    * The load and store operations, implemented by the LoadT and StoreT
    * functions, are the atomic equivalents of "return *addr" and
    * "*addr = val".
    * 
    * In the terminology of the Go memory model, if the effect of
    * an atomic operation A is observed by atomic operation B,
    * then A “synchronizes before” B.
    * Additionally, all the atomic operations executed in a program
    * behave as though executed in some sequentially consistent order.
    * This definition provides the same semantics as
    * C++'s sequentially consistent atomics and Java's volatile variables.
**/
class Atomic_ {
    /**
        * SwapInt32 atomically stores new into *addr and returns the previous *addr value.
        * Consider using the more ergonomic and less error-prone [Int32.Swap] instead.
        * @see https://pkg.go.dev/sync/atomic_/#SwapInt32
    **/
    static public inline function swapInt32(_addr:go.Pointer<go.GoInt32>, _new_:go.GoInt32):go.GoInt32 return go._internal.sync.atomic_.Atomic__swapint32.swapInt32(_addr, _new_);
    /**
        * SwapInt64 atomically stores new into *addr and returns the previous *addr value.
        * Consider using the more ergonomic and less error-prone [Int64.Swap] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#SwapInt64
    **/
    static public inline function swapInt64(_addr:go.Pointer<go.GoInt64>, _new_:go.GoInt64):go.GoInt64 return go._internal.sync.atomic_.Atomic__swapint64.swapInt64(_addr, _new_);
    /**
        * SwapUint32 atomically stores new into *addr and returns the previous *addr value.
        * Consider using the more ergonomic and less error-prone [Uint32.Swap] instead.
        * @see https://pkg.go.dev/sync/atomic_/#SwapUint32
    **/
    static public inline function swapUint32(_addr:go.Pointer<go.GoUInt32>, _new_:go.GoUInt32):go.GoUInt32 return go._internal.sync.atomic_.Atomic__swapuint32.swapUint32(_addr, _new_);
    /**
        * SwapUint64 atomically stores new into *addr and returns the previous *addr value.
        * Consider using the more ergonomic and less error-prone [Uint64.Swap] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#SwapUint64
    **/
    static public inline function swapUint64(_addr:go.Pointer<go.GoUInt64>, _new_:go.GoUInt64):go.GoUInt64 return go._internal.sync.atomic_.Atomic__swapuint64.swapUint64(_addr, _new_);
    /**
        * SwapUintptr atomically stores new into *addr and returns the previous *addr value.
        * Consider using the more ergonomic and less error-prone [Uintptr.Swap] instead.
        * @see https://pkg.go.dev/sync/atomic_/#SwapUintptr
    **/
    static public inline function swapUintptr(_addr:go.Pointer<go.GoUIntptr>, _new_:go.GoUIntptr):go.GoUIntptr return go._internal.sync.atomic_.Atomic__swapuintptr.swapUintptr(_addr, _new_);
    /**
        * SwapPointer atomically stores new into *addr and returns the previous *addr value.
        * Consider using the more ergonomic and less error-prone [Pointer.Swap] instead.
        * @see https://pkg.go.dev/sync/atomic_/#SwapPointer
    **/
    static public inline function swapPointer(_addr:go.Pointer<go._internal.unsafe.Unsafe.UnsafePointer>, _new_:go._internal.unsafe.Unsafe.UnsafePointer):go._internal.unsafe.Unsafe.UnsafePointer return go._internal.sync.atomic_.Atomic__swappointer.swapPointer(_addr, _new_);
    /**
        * CompareAndSwapInt32 executes the compare-and-swap operation for an int32 value.
        * Consider using the more ergonomic and less error-prone [Int32.CompareAndSwap] instead.
        * @see https://pkg.go.dev/sync/atomic_/#CompareAndSwapInt32
    **/
    static public inline function compareAndSwapInt32(_addr:go.Pointer<go.GoInt32>, _old:go.GoInt32, _new_:go.GoInt32):Bool return go._internal.sync.atomic_.Atomic__compareandswapint32.compareAndSwapInt32(_addr, _old, _new_);
    /**
        * CompareAndSwapInt64 executes the compare-and-swap operation for an int64 value.
        * Consider using the more ergonomic and less error-prone [Int64.CompareAndSwap] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#CompareAndSwapInt64
    **/
    static public inline function compareAndSwapInt64(_addr:go.Pointer<go.GoInt64>, _old:go.GoInt64, _new_:go.GoInt64):Bool return go._internal.sync.atomic_.Atomic__compareandswapint64.compareAndSwapInt64(_addr, _old, _new_);
    /**
        * CompareAndSwapUint32 executes the compare-and-swap operation for a uint32 value.
        * Consider using the more ergonomic and less error-prone [Uint32.CompareAndSwap] instead.
        * @see https://pkg.go.dev/sync/atomic_/#CompareAndSwapUint32
    **/
    static public inline function compareAndSwapUint32(_addr:go.Pointer<go.GoUInt32>, _old:go.GoUInt32, _new_:go.GoUInt32):Bool return go._internal.sync.atomic_.Atomic__compareandswapuint32.compareAndSwapUint32(_addr, _old, _new_);
    /**
        * CompareAndSwapUint64 executes the compare-and-swap operation for a uint64 value.
        * Consider using the more ergonomic and less error-prone [Uint64.CompareAndSwap] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#CompareAndSwapUint64
    **/
    static public inline function compareAndSwapUint64(_addr:go.Pointer<go.GoUInt64>, _old:go.GoUInt64, _new_:go.GoUInt64):Bool return go._internal.sync.atomic_.Atomic__compareandswapuint64.compareAndSwapUint64(_addr, _old, _new_);
    /**
        * CompareAndSwapUintptr executes the compare-and-swap operation for a uintptr value.
        * Consider using the more ergonomic and less error-prone [Uintptr.CompareAndSwap] instead.
        * @see https://pkg.go.dev/sync/atomic_/#CompareAndSwapUintptr
    **/
    static public inline function compareAndSwapUintptr(_addr:go.Pointer<go.GoUIntptr>, _old:go.GoUIntptr, _new_:go.GoUIntptr):Bool return go._internal.sync.atomic_.Atomic__compareandswapuintptr.compareAndSwapUintptr(_addr, _old, _new_);
    /**
        * CompareAndSwapPointer executes the compare-and-swap operation for a unsafe.Pointer value.
        * Consider using the more ergonomic and less error-prone [Pointer.CompareAndSwap] instead.
        * @see https://pkg.go.dev/sync/atomic_/#CompareAndSwapPointer
    **/
    static public inline function compareAndSwapPointer(_addr:go.Pointer<go._internal.unsafe.Unsafe.UnsafePointer>, _old:go._internal.unsafe.Unsafe.UnsafePointer, _new_:go._internal.unsafe.Unsafe.UnsafePointer):Bool return go._internal.sync.atomic_.Atomic__compareandswappointer.compareAndSwapPointer(_addr, _old, _new_);
    /**
        * AddInt32 atomically adds delta to *addr and returns the new value.
        * Consider using the more ergonomic and less error-prone [Int32.Add] instead.
        * @see https://pkg.go.dev/sync/atomic_/#AddInt32
    **/
    static public inline function addInt32(_addr:go.Pointer<go.GoInt32>, _delta:go.GoInt32):go.GoInt32 return go._internal.sync.atomic_.Atomic__addint32.addInt32(_addr, _delta);
    /**
        * AddUint32 atomically adds delta to *addr and returns the new value.
        * To subtract a signed positive constant value c from x, do AddUint32(&x, ^uint32(c-1)).
        * In particular, to decrement x, do AddUint32(&x, ^uint32(0)).
        * Consider using the more ergonomic and less error-prone [Uint32.Add] instead.
        * @see https://pkg.go.dev/sync/atomic_/#AddUint32
    **/
    static public inline function addUint32(_addr:go.Pointer<go.GoUInt32>, _delta:go.GoUInt32):go.GoUInt32 return go._internal.sync.atomic_.Atomic__adduint32.addUint32(_addr, _delta);
    /**
        * AddInt64 atomically adds delta to *addr and returns the new value.
        * Consider using the more ergonomic and less error-prone [Int64.Add] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#AddInt64
    **/
    static public inline function addInt64(_addr:go.Pointer<go.GoInt64>, _delta:go.GoInt64):go.GoInt64 return go._internal.sync.atomic_.Atomic__addint64.addInt64(_addr, _delta);
    /**
        * AddUint64 atomically adds delta to *addr and returns the new value.
        * To subtract a signed positive constant value c from x, do AddUint64(&x, ^uint64(c-1)).
        * In particular, to decrement x, do AddUint64(&x, ^uint64(0)).
        * Consider using the more ergonomic and less error-prone [Uint64.Add] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#AddUint64
    **/
    static public inline function addUint64(_addr:go.Pointer<go.GoUInt64>, _delta:go.GoUInt64):go.GoUInt64 return go._internal.sync.atomic_.Atomic__adduint64.addUint64(_addr, _delta);
    /**
        * AddUintptr atomically adds delta to *addr and returns the new value.
        * Consider using the more ergonomic and less error-prone [Uintptr.Add] instead.
        * @see https://pkg.go.dev/sync/atomic_/#AddUintptr
    **/
    static public inline function addUintptr(_addr:go.Pointer<go.GoUIntptr>, _delta:go.GoUIntptr):go.GoUIntptr return go._internal.sync.atomic_.Atomic__adduintptr.addUintptr(_addr, _delta);
    /**
        * LoadInt32 atomically loads *addr.
        * Consider using the more ergonomic and less error-prone [Int32.Load] instead.
        * @see https://pkg.go.dev/sync/atomic_/#LoadInt32
    **/
    static public inline function loadInt32(_addr:go.Pointer<go.GoInt32>):go.GoInt32 return go._internal.sync.atomic_.Atomic__loadint32.loadInt32(_addr);
    /**
        * LoadInt64 atomically loads *addr.
        * Consider using the more ergonomic and less error-prone [Int64.Load] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#LoadInt64
    **/
    static public inline function loadInt64(_addr:go.Pointer<go.GoInt64>):go.GoInt64 return go._internal.sync.atomic_.Atomic__loadint64.loadInt64(_addr);
    /**
        * LoadUint32 atomically loads *addr.
        * Consider using the more ergonomic and less error-prone [Uint32.Load] instead.
        * @see https://pkg.go.dev/sync/atomic_/#LoadUint32
    **/
    static public inline function loadUint32(_addr:go.Pointer<go.GoUInt32>):go.GoUInt32 return go._internal.sync.atomic_.Atomic__loaduint32.loadUint32(_addr);
    /**
        * LoadUint64 atomically loads *addr.
        * Consider using the more ergonomic and less error-prone [Uint64.Load] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#LoadUint64
    **/
    static public inline function loadUint64(_addr:go.Pointer<go.GoUInt64>):go.GoUInt64 return go._internal.sync.atomic_.Atomic__loaduint64.loadUint64(_addr);
    /**
        * LoadUintptr atomically loads *addr.
        * Consider using the more ergonomic and less error-prone [Uintptr.Load] instead.
        * @see https://pkg.go.dev/sync/atomic_/#LoadUintptr
    **/
    static public inline function loadUintptr(_addr:go.Pointer<go.GoUIntptr>):go.GoUIntptr return go._internal.sync.atomic_.Atomic__loaduintptr.loadUintptr(_addr);
    /**
        * LoadPointer atomically loads *addr.
        * Consider using the more ergonomic and less error-prone [Pointer.Load] instead.
        * @see https://pkg.go.dev/sync/atomic_/#LoadPointer
    **/
    static public inline function loadPointer(_addr:go.Pointer<go._internal.unsafe.Unsafe.UnsafePointer>):go._internal.unsafe.Unsafe.UnsafePointer return go._internal.sync.atomic_.Atomic__loadpointer.loadPointer(_addr);
    /**
        * StoreInt32 atomically stores val into *addr.
        * Consider using the more ergonomic and less error-prone [Int32.Store] instead.
        * @see https://pkg.go.dev/sync/atomic_/#StoreInt32
    **/
    static public inline function storeInt32(_addr:go.Pointer<go.GoInt32>, _val:go.GoInt32):Void go._internal.sync.atomic_.Atomic__storeint32.storeInt32(_addr, _val);
    /**
        * StoreInt64 atomically stores val into *addr.
        * Consider using the more ergonomic and less error-prone [Int64.Store] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#StoreInt64
    **/
    static public inline function storeInt64(_addr:go.Pointer<go.GoInt64>, _val:go.GoInt64):Void go._internal.sync.atomic_.Atomic__storeint64.storeInt64(_addr, _val);
    /**
        * StoreUint32 atomically stores val into *addr.
        * Consider using the more ergonomic and less error-prone [Uint32.Store] instead.
        * @see https://pkg.go.dev/sync/atomic_/#StoreUint32
    **/
    static public inline function storeUint32(_addr:go.Pointer<go.GoUInt32>, _val:go.GoUInt32):Void go._internal.sync.atomic_.Atomic__storeuint32.storeUint32(_addr, _val);
    /**
        * StoreUint64 atomically stores val into *addr.
        * Consider using the more ergonomic and less error-prone [Uint64.Store] instead
        * (particularly if you target 32-bit platforms; see the bugs section).
        * @see https://pkg.go.dev/sync/atomic_/#StoreUint64
    **/
    static public inline function storeUint64(_addr:go.Pointer<go.GoUInt64>, _val:go.GoUInt64):Void go._internal.sync.atomic_.Atomic__storeuint64.storeUint64(_addr, _val);
    /**
        * StoreUintptr atomically stores val into *addr.
        * Consider using the more ergonomic and less error-prone [Uintptr.Store] instead.
        * @see https://pkg.go.dev/sync/atomic_/#StoreUintptr
    **/
    static public inline function storeUintptr(_addr:go.Pointer<go.GoUIntptr>, _val:go.GoUIntptr):Void go._internal.sync.atomic_.Atomic__storeuintptr.storeUintptr(_addr, _val);
    /**
        * StorePointer atomically stores val into *addr.
        * Consider using the more ergonomic and less error-prone [Pointer.Store] instead.
        * @see https://pkg.go.dev/sync/atomic_/#StorePointer
    **/
    static public inline function storePointer(_addr:go.Pointer<go._internal.unsafe.Unsafe.UnsafePointer>, _val:go._internal.unsafe.Unsafe.UnsafePointer):Void go._internal.sync.atomic_.Atomic__storepointer.storePointer(_addr, _val);
}
