package go.runtime.internal.atomic_;
/**
    * Int32 is an atomically accessed int32 value.
    * 
    * An Int32 must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Int32
**/
@:eager typedef Int32 = go._internal.runtime.internal.atomic_.Atomic__int32.Int32;
/**
    * Int64 is an atomically accessed int64 value.
    * 
    * 8-byte aligned on all platforms, unlike a regular int64.
    * 
    * An Int64 must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Int64_
**/
@:eager typedef Int64_ = go._internal.runtime.internal.atomic_.Atomic__int64_.Int64_;
/**
    * Uint8 is an atomically accessed uint8 value.
    * 
    * A Uint8 must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Uint8
**/
@:eager typedef Uint8 = go._internal.runtime.internal.atomic_.Atomic__uint8.Uint8;
/**
    * Bool is an atomically accessed bool value.
    * 
    * A Bool must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Bool_
**/
@:eager typedef Bool_ = go._internal.runtime.internal.atomic_.Atomic__bool_.Bool_;
/**
    * Uint32 is an atomically accessed uint32 value.
    * 
    * A Uint32 must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Uint32
**/
@:eager typedef Uint32 = go._internal.runtime.internal.atomic_.Atomic__uint32.Uint32;
/**
    * Uint64 is an atomically accessed uint64 value.
    * 
    * 8-byte aligned on all platforms, unlike a regular uint64.
    * 
    * A Uint64 must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Uint64
**/
@:eager typedef Uint64 = go._internal.runtime.internal.atomic_.Atomic__uint64.Uint64;
/**
    * Uintptr is an atomically accessed uintptr value.
    * 
    * A Uintptr must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Uintptr
**/
@:eager typedef Uintptr = go._internal.runtime.internal.atomic_.Atomic__uintptr.Uintptr;
/**
    * Float64 is an atomically accessed float64 value.
    * 
    * 8-byte aligned on all platforms, unlike a regular float64.
    * 
    * A Float64 must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Float64
**/
@:eager typedef Float64 = go._internal.runtime.internal.atomic_.Atomic__float64.Float64;
/**
    * UnsafePointer is an atomically accessed unsafe.Pointer value.
    * 
    * Note that because of the atomicity guarantees, stores to values
    * of this type never trigger a write barrier, and the relevant
    * methods are suffixed with "NoWB" to indicate that explicitly.
    * As a result, this type should be used carefully, and sparingly,
    * mostly with values that do not live in the Go heap anyway.
    * 
    * An UnsafePointer must not be copied.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#UnsafePointer
**/
@:eager typedef UnsafePointer = go._internal.runtime.internal.atomic_.Atomic__unsafepointer.UnsafePointer;
/**
    * Pointer is an atomic pointer of type *T.
    
    
    * @see https://pkg.go.dev/runtime/internal/atomic_/#Pointer_
**/
@:eager typedef Pointer_<T_> = go._internal.runtime.internal.atomic_.Atomic__pointer_.Pointer_<T_>;
@:eager typedef Int32_asInterface = go._internal.runtime.internal.atomic_.Atomic__int32_asinterface.Int32_asInterface;
@:eager typedef Int32Pointer = go._internal.runtime.internal.atomic_.Atomic__int32pointer.Int32Pointer;
@:eager typedef Int64__asInterface = go._internal.runtime.internal.atomic_.Atomic__int64__asinterface.Int64__asInterface;
@:eager typedef Int64_Pointer = go._internal.runtime.internal.atomic_.Atomic__int64_pointer.Int64_Pointer;
@:eager typedef Uint8_asInterface = go._internal.runtime.internal.atomic_.Atomic__uint8_asinterface.Uint8_asInterface;
@:eager typedef Uint8Pointer = go._internal.runtime.internal.atomic_.Atomic__uint8pointer.Uint8Pointer;
@:eager typedef Bool__asInterface = go._internal.runtime.internal.atomic_.Atomic__bool__asinterface.Bool__asInterface;
@:eager typedef Bool_Pointer = go._internal.runtime.internal.atomic_.Atomic__bool_pointer.Bool_Pointer;
@:eager typedef Uint32_asInterface = go._internal.runtime.internal.atomic_.Atomic__uint32_asinterface.Uint32_asInterface;
@:eager typedef Uint32Pointer = go._internal.runtime.internal.atomic_.Atomic__uint32pointer.Uint32Pointer;
@:eager typedef Uint64_asInterface = go._internal.runtime.internal.atomic_.Atomic__uint64_asinterface.Uint64_asInterface;
@:eager typedef Uint64Pointer = go._internal.runtime.internal.atomic_.Atomic__uint64pointer.Uint64Pointer;
@:eager typedef Uintptr_asInterface = go._internal.runtime.internal.atomic_.Atomic__uintptr_asinterface.Uintptr_asInterface;
@:eager typedef UintptrPointer = go._internal.runtime.internal.atomic_.Atomic__uintptrpointer.UintptrPointer;
@:eager typedef Float64_asInterface = go._internal.runtime.internal.atomic_.Atomic__float64_asinterface.Float64_asInterface;
@:eager typedef Float64Pointer = go._internal.runtime.internal.atomic_.Atomic__float64pointer.Float64Pointer;
@:eager typedef UnsafePointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__unsafepointer_asinterface.UnsafePointer_asInterface;
@:eager typedef UnsafePointerPointer = go._internal.runtime.internal.atomic_.Atomic__unsafepointerpointer.UnsafePointerPointer;
@:eager typedef Pointer__asInterface<T_> = go._internal.runtime.internal.atomic_.Atomic__pointer__asinterface.Pointer__asInterface<T_>;
@:eager typedef Pointer_Pointer<T_> = go._internal.runtime.internal.atomic_.Atomic__pointer_pointer.Pointer_Pointer<T_>;
@:eager typedef Int32Pointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__int32pointer_asinterface.Int32Pointer_asInterface;
@:eager typedef Int32PointerPointer = go._internal.runtime.internal.atomic_.Atomic__int32pointerpointer.Int32PointerPointer;
@:eager typedef Int64_Pointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__int64_pointer_asinterface.Int64_Pointer_asInterface;
@:eager typedef Int64_PointerPointer = go._internal.runtime.internal.atomic_.Atomic__int64_pointerpointer.Int64_PointerPointer;
@:eager typedef Uint8Pointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__uint8pointer_asinterface.Uint8Pointer_asInterface;
@:eager typedef Uint8PointerPointer = go._internal.runtime.internal.atomic_.Atomic__uint8pointerpointer.Uint8PointerPointer;
@:eager typedef Bool_Pointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__bool_pointer_asinterface.Bool_Pointer_asInterface;
@:eager typedef Bool_PointerPointer = go._internal.runtime.internal.atomic_.Atomic__bool_pointerpointer.Bool_PointerPointer;
@:eager typedef Uint32Pointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__uint32pointer_asinterface.Uint32Pointer_asInterface;
@:eager typedef Uint32PointerPointer = go._internal.runtime.internal.atomic_.Atomic__uint32pointerpointer.Uint32PointerPointer;
@:eager typedef Uint64Pointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__uint64pointer_asinterface.Uint64Pointer_asInterface;
@:eager typedef Uint64PointerPointer = go._internal.runtime.internal.atomic_.Atomic__uint64pointerpointer.Uint64PointerPointer;
@:eager typedef UintptrPointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__uintptrpointer_asinterface.UintptrPointer_asInterface;
@:eager typedef UintptrPointerPointer = go._internal.runtime.internal.atomic_.Atomic__uintptrpointerpointer.UintptrPointerPointer;
@:eager typedef Float64Pointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__float64pointer_asinterface.Float64Pointer_asInterface;
@:eager typedef Float64PointerPointer = go._internal.runtime.internal.atomic_.Atomic__float64pointerpointer.Float64PointerPointer;
@:eager typedef UnsafePointerPointer_asInterface = go._internal.runtime.internal.atomic_.Atomic__unsafepointerpointer_asinterface.UnsafePointerPointer_asInterface;
@:eager typedef UnsafePointerPointerPointer = go._internal.runtime.internal.atomic_.Atomic__unsafepointerpointerpointer.UnsafePointerPointerPointer;
@:eager typedef Pointer_Pointer_asInterface<T_> = go._internal.runtime.internal.atomic_.Atomic__pointer_pointer_asinterface.Pointer_Pointer_asInterface<T_>;
@:eager typedef Pointer_PointerPointer<T_> = go._internal.runtime.internal.atomic_.Atomic__pointer_pointerpointer.Pointer_PointerPointer<T_>;
/**
    * 
    * Package atomic provides atomic operations, independent of sync/atomic,
    * to the runtime.
    * 
    * On most platforms, the compiler is aware of the functions defined
    * in this package, and they're replaced with platform-specific intrinsics.
    * On other platforms, generic implementations are made available.
    * 
    * Unless otherwise noted, operations defined in this package are sequentially
    * consistent across threads with respect to the values they manipulate. More
    * specifically, operations that happen in a specific order on one thread,
    * will always be observed to happen in exactly that order by another thread.
    * 
**/
class Atomic_ {
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Load
    **/
    static public inline function load(_ptr:go.Pointer<go.GoUInt32>):go.GoUInt32 return go._internal.runtime.internal.atomic_.Atomic__load.load(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Loadp
    **/
    static public inline function loadp(_ptr:go._internal.unsafe.Unsafe.UnsafePointer):go._internal.unsafe.Unsafe.UnsafePointer return go._internal.runtime.internal.atomic_.Atomic__loadp.loadp(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#LoadAcq
    **/
    static public inline function loadAcq(_ptr:go.Pointer<go.GoUInt32>):go.GoUInt32 return go._internal.runtime.internal.atomic_.Atomic__loadacq.loadAcq(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#LoadAcq64
    **/
    static public inline function loadAcq64(_ptr:go.Pointer<go.GoUInt64>):go.GoUInt64 return go._internal.runtime.internal.atomic_.Atomic__loadacq64.loadAcq64(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#LoadAcquintptr
    **/
    static public inline function loadAcquintptr(_ptr:go.Pointer<go.GoUIntptr>):go.GoUIntptr return go._internal.runtime.internal.atomic_.Atomic__loadacquintptr.loadAcquintptr(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Load8
    **/
    static public inline function load8(_ptr:go.Pointer<go.GoUInt8>):go.GoUInt8 return go._internal.runtime.internal.atomic_.Atomic__load8.load8(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Load64
    **/
    static public inline function load64(_ptr:go.Pointer<go.GoUInt64>):go.GoUInt64 return go._internal.runtime.internal.atomic_.Atomic__load64.load64(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xadd
    **/
    static public inline function xadd(_ptr:go.Pointer<go.GoUInt32>, _delta:go.GoInt32):go.GoUInt32 return go._internal.runtime.internal.atomic_.Atomic__xadd.xadd(_ptr, _delta);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xadd64
    **/
    static public inline function xadd64(_ptr:go.Pointer<go.GoUInt64>, _delta:go.GoInt64):go.GoUInt64 return go._internal.runtime.internal.atomic_.Atomic__xadd64.xadd64(_ptr, _delta);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xadduintptr
    **/
    static public inline function xadduintptr(_ptr:go.Pointer<go.GoUIntptr>, _delta:go.GoUIntptr):go.GoUIntptr return go._internal.runtime.internal.atomic_.Atomic__xadduintptr.xadduintptr(_ptr, _delta);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xchg
    **/
    static public inline function xchg(_ptr:go.Pointer<go.GoUInt32>, _new_:go.GoUInt32):go.GoUInt32 return go._internal.runtime.internal.atomic_.Atomic__xchg.xchg(_ptr, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xchg64
    **/
    static public inline function xchg64(_ptr:go.Pointer<go.GoUInt64>, _new_:go.GoUInt64):go.GoUInt64 return go._internal.runtime.internal.atomic_.Atomic__xchg64.xchg64(_ptr, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xchgint32
    **/
    static public inline function xchgint32(_ptr:go.Pointer<go.GoInt32>, _new_:go.GoInt32):go.GoInt32 return go._internal.runtime.internal.atomic_.Atomic__xchgint32.xchgint32(_ptr, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xchgint64
    **/
    static public inline function xchgint64(_ptr:go.Pointer<go.GoInt64>, _new_:go.GoInt64):go.GoInt64 return go._internal.runtime.internal.atomic_.Atomic__xchgint64.xchgint64(_ptr, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xchguintptr
    **/
    static public inline function xchguintptr(_ptr:go.Pointer<go.GoUIntptr>, _new_:go.GoUIntptr):go.GoUIntptr return go._internal.runtime.internal.atomic_.Atomic__xchguintptr.xchguintptr(_ptr, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#And8
    **/
    static public inline function and8(_ptr:go.Pointer<go.GoUInt8>, _val:go.GoUInt8):Void go._internal.runtime.internal.atomic_.Atomic__and8.and8(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Or8
    **/
    static public inline function or8(_ptr:go.Pointer<go.GoUInt8>, _val:go.GoUInt8):Void go._internal.runtime.internal.atomic_.Atomic__or8.or8(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#And
    **/
    static public inline function and(_ptr:go.Pointer<go.GoUInt32>, _val:go.GoUInt32):Void go._internal.runtime.internal.atomic_.Atomic__and.and(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Or
    **/
    static public inline function or(_ptr:go.Pointer<go.GoUInt32>, _val:go.GoUInt32):Void go._internal.runtime.internal.atomic_.Atomic__or.or(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Cas64
    **/
    static public inline function cas64(_ptr:go.Pointer<go.GoUInt64>, _old:go.GoUInt64, _new_:go.GoUInt64):Bool return go._internal.runtime.internal.atomic_.Atomic__cas64.cas64(_ptr, _old, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Store
    **/
    static public inline function store(_ptr:go.Pointer<go.GoUInt32>, _val:go.GoUInt32):Void go._internal.runtime.internal.atomic_.Atomic__store.store(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#StoreRel
    **/
    static public inline function storeRel(_ptr:go.Pointer<go.GoUInt32>, _val:go.GoUInt32):Void go._internal.runtime.internal.atomic_.Atomic__storerel.storeRel(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#StoreRel64
    **/
    static public inline function storeRel64(_ptr:go.Pointer<go.GoUInt64>, _val:go.GoUInt64):Void go._internal.runtime.internal.atomic_.Atomic__storerel64.storeRel64(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#StoreReluintptr
    **/
    static public inline function storeReluintptr(_ptr:go.Pointer<go.GoUIntptr>, _val:go.GoUIntptr):Void go._internal.runtime.internal.atomic_.Atomic__storereluintptr.storeReluintptr(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Store8
    **/
    static public inline function store8(_ptr:go.Pointer<go.GoUInt8>, _val:go.GoUInt8):Void go._internal.runtime.internal.atomic_.Atomic__store8.store8(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Store64
    **/
    static public inline function store64(_ptr:go.Pointer<go.GoUInt64>, _val:go.GoUInt64):Void go._internal.runtime.internal.atomic_.Atomic__store64.store64(_ptr, _val);
    /**
        * StorepNoWB performs *ptr = val atomically and without a write
        * barrier.
        * 
        * NO go:noescape annotation; see atomic_pointer.go.
        * @see https://pkg.go.dev/runtime/internal/atomic_/#StorepNoWB
    **/
    static public inline function storepNoWB(_ptr:go._internal.unsafe.Unsafe.UnsafePointer, _val:go._internal.unsafe.Unsafe.UnsafePointer):Void go._internal.runtime.internal.atomic_.Atomic__storepnowb.storepNoWB(_ptr, _val);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Casint32
    **/
    static public inline function casint32(_ptr:go.Pointer<go.GoInt32>, _old:go.GoInt32, _new_:go.GoInt32):Bool return go._internal.runtime.internal.atomic_.Atomic__casint32.casint32(_ptr, _old, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Casint64
    **/
    static public inline function casint64(_ptr:go.Pointer<go.GoInt64>, _old:go.GoInt64, _new_:go.GoInt64):Bool return go._internal.runtime.internal.atomic_.Atomic__casint64.casint64(_ptr, _old, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Cas
    **/
    static public inline function cas(_ptr:go.Pointer<go.GoUInt32>, _old:go.GoUInt32, _new_:go.GoUInt32):Bool return go._internal.runtime.internal.atomic_.Atomic__cas.cas(_ptr, _old, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Casp1
    **/
    static public inline function casp1(_ptr:go.Pointer<go._internal.unsafe.Unsafe.UnsafePointer>, _old:go._internal.unsafe.Unsafe.UnsafePointer, _new_:go._internal.unsafe.Unsafe.UnsafePointer):Bool return go._internal.runtime.internal.atomic_.Atomic__casp1.casp1(_ptr, _old, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Casuintptr
    **/
    static public inline function casuintptr(_ptr:go.Pointer<go.GoUIntptr>, _old:go.GoUIntptr, _new_:go.GoUIntptr):Bool return go._internal.runtime.internal.atomic_.Atomic__casuintptr.casuintptr(_ptr, _old, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#CasRel
    **/
    static public inline function casRel(_ptr:go.Pointer<go.GoUInt32>, _old:go.GoUInt32, _new_:go.GoUInt32):Bool return go._internal.runtime.internal.atomic_.Atomic__casrel.casRel(_ptr, _old, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Storeint32
    **/
    static public inline function storeint32(_ptr:go.Pointer<go.GoInt32>, _new_:go.GoInt32):Void go._internal.runtime.internal.atomic_.Atomic__storeint32.storeint32(_ptr, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Storeint64
    **/
    static public inline function storeint64(_ptr:go.Pointer<go.GoInt64>, _new_:go.GoInt64):Void go._internal.runtime.internal.atomic_.Atomic__storeint64.storeint64(_ptr, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Storeuintptr
    **/
    static public inline function storeuintptr(_ptr:go.Pointer<go.GoUIntptr>, _new_:go.GoUIntptr):Void go._internal.runtime.internal.atomic_.Atomic__storeuintptr.storeuintptr(_ptr, _new_);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Loaduintptr
    **/
    static public inline function loaduintptr(_ptr:go.Pointer<go.GoUIntptr>):go.GoUIntptr return go._internal.runtime.internal.atomic_.Atomic__loaduintptr.loaduintptr(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Loaduint
    **/
    static public inline function loaduint(_ptr:go.Pointer<go.GoUInt>):go.GoUInt return go._internal.runtime.internal.atomic_.Atomic__loaduint.loaduint(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Loadint32
    **/
    static public inline function loadint32(_ptr:go.Pointer<go.GoInt32>):go.GoInt32 return go._internal.runtime.internal.atomic_.Atomic__loadint32.loadint32(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Loadint64
    **/
    static public inline function loadint64(_ptr:go.Pointer<go.GoInt64>):go.GoInt64 return go._internal.runtime.internal.atomic_.Atomic__loadint64.loadint64(_ptr);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xaddint32
    **/
    static public inline function xaddint32(_ptr:go.Pointer<go.GoInt32>, _delta:go.GoInt32):go.GoInt32 return go._internal.runtime.internal.atomic_.Atomic__xaddint32.xaddint32(_ptr, _delta);
    /**
        * go:nosplit
        * go:noinline
        * @see https://pkg.go.dev/runtime/internal/atomic_/#Xaddint64
    **/
    static public inline function xaddint64(_ptr:go.Pointer<go.GoInt64>, _delta:go.GoInt64):go.GoInt64 return go._internal.runtime.internal.atomic_.Atomic__xaddint64.xaddint64(_ptr, _delta);
}
