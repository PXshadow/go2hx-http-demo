package go.internal.abi;
/**
    * IntArgRegs is the number of registers dedicated
    * to passing integer argument values. Result registers are identical
    * to argument registers, so this number is used for those too.
    
    
**/
var intArgRegs : go.GoUInt64 = 0i64;
/**
    * FloatArgRegs is the number of registers dedicated
    * to passing floating-point argument values. Result registers are
    * identical to argument registers, so this number is used for
    * those too.
    
    
**/
var floatArgRegs : go.GoUInt64 = 0i64;
/**
    * EffectiveFloatRegSize describes the width of floating point
    * registers on the current platform from the ABI's perspective.
    * 
    * Since Go only supports 32-bit and 64-bit floating point primitives,
    * this number should be either 0, 4, or 8. 0 indicates no floating
    * point registers for the ABI or that floating point values will be
    * passed via the softfloat ABI.
    * 
    * For platforms that support larger floating point register widths,
    * such as x87's 80-bit "registers" (not that we support x87 currently),
    * use 8.
    
    
**/
var effectiveFloatRegSize : go.GoUInt64 = 0i64;
/**
    * Map constants common to several packages
    * runtime/runtime-gdb.py:MapTypePrinter contains its own copy
    
    * log2 of number of elements in a bucket.
**/
var mapBucketCountBits : go.GoUInt64 = 3i64;
/**
    * Map constants common to several packages
    * runtime/runtime-gdb.py:MapTypePrinter contains its own copy
    
    
**/
var mapBucketCount : go.GoUInt64 = 8i64;
/**
    * Map constants common to several packages
    * runtime/runtime-gdb.py:MapTypePrinter contains its own copy
    
    * Must fit in a uint8.
**/
var mapMaxKeyBytes : go.GoUInt64 = 128i64;
/**
    * Map constants common to several packages
    * runtime/runtime-gdb.py:MapTypePrinter contains its own copy
    
    * Must fit in a uint8.
**/
var mapMaxElemBytes : go.GoUInt64 = 128i64;
/**
    * StackNosplitBase is the base maximum number of bytes that a chain of
    * NOSPLIT functions can use.
    * 
    * This value must be multiplied by the stack guard multiplier, so do not
    * use it directly. See runtime/stack.go:stackNosplit and
    * cmd/internal/objabi/stack.go:StackNosplit.
    
    
**/
var stackNosplitBase : go.GoUInt64 = 800i64;
/**
    * After a stack split check the SP is allowed to be StackSmall bytes below
    * the stack guard.
    * 
    * Functions that need frames <= StackSmall can perform the stack check
    * using a single comparison directly between the stack guard and the SP
    * because we ensure that StackSmall bytes of stack space are available
    * beyond the stack guard.
    
    
**/
var stackSmall : go.GoUInt64 = 128i64;
/**
    * Functions that need frames <= StackBig can assume that neither
    * SP-framesize nor stackGuard-StackSmall will underflow, and thus use a
    * more efficient check. In order to ensure this, StackBig must be <= the
    * size of the unmapped space at zero.
    
    
**/
var stackBig : go.GoUInt64 = 4096i64;
/**
    * FuncFlagTopFrame indicates a function that appears at the top of its stack.
    * The traceback routine stop at such a function and consider that a
    * successful, complete traversal of the stack.
    * Examples of TopFrame functions include goexit, which appears
    * at the top of a user goroutine stack, and mstart, which appears
    * at the top of a system goroutine stack.
    
    
**/
var funcFlagTopFrame : FuncFlag = 1i64;
/**
    * FuncFlagSPWrite indicates a function that writes an arbitrary value to SP
    * (any write other than adding or subtracting a constant amount).
    * The traceback routines cannot encode such changes into the
    * pcsp tables, so the function traceback cannot safely unwind past
    * SPWrite functions. Stopping at an SPWrite function is considered
    * to be an incomplete unwinding of the stack. In certain contexts
    * (in particular garbage collector stack scans) that is a fatal error.
    
    
**/
var funcFlagSPWrite : FuncFlag = 2i64;
/**
    * FuncFlagAsm indicates that a function was implemented in assembly.
    
    
**/
var funcFlagAsm : FuncFlag = 4i64;
/**
    
    
    * not a special function
**/
var funcIDNormal : FuncID = 0i64;
/**
    
    
    
**/
var funcID_abort : FuncID = 1i64;
/**
    
    
    
**/
var funcID_asmcgocall : FuncID = 2i64;
/**
    
    
    
**/
var funcID_asyncPreempt : FuncID = 3i64;
/**
    
    
    
**/
var funcID_cgocallback : FuncID = 4i64;
/**
    
    
    
**/
var funcID_debugCallV2 : FuncID = 5i64;
/**
    
    
    
**/
var funcID_gcBgMarkWorker : FuncID = 6i64;
/**
    
    
    
**/
var funcID_goexit : FuncID = 7i64;
/**
    
    
    
**/
var funcID_gogo : FuncID = 8i64;
/**
    
    
    
**/
var funcID_gopanic : FuncID = 9i64;
/**
    
    
    
**/
var funcID_handleAsyncEvent : FuncID = 10i64;
/**
    
    
    
**/
var funcID_mcall : FuncID = 11i64;
/**
    
    
    
**/
var funcID_morestack : FuncID = 12i64;
/**
    
    
    
**/
var funcID_mstart : FuncID = 13i64;
/**
    
    
    
**/
var funcID_panicwrap : FuncID = 14i64;
/**
    
    
    
**/
var funcID_rt0_go : FuncID = 15i64;
/**
    
    
    
**/
var funcID_runfinq : FuncID = 16i64;
/**
    
    
    
**/
var funcID_runtime_main : FuncID = 17i64;
/**
    
    
    
**/
var funcID_sigpanic : FuncID = 18i64;
/**
    
    
    
**/
var funcID_systemstack : FuncID = 19i64;
/**
    
    
    
**/
var funcID_systemstack_switch : FuncID = 20i64;
/**
    
    
    * any autogenerated code (hash/eq algorithms, method wrappers, etc.)
**/
var funcIDWrapper : FuncID = 21i64;
/**
    * ArgsSizeUnknown is set in Func.argsize to mark all functions
    * whose argument size is unknown (C vararg functions, and
    * assembly code without an explicit specification).
    * This value is generated by the compiler, assembler, or linker.
    
    
**/
var argsSizeUnknown : go.GoUInt64 = -2147483648i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var pCDATA_UnsafePoint : go.GoUInt64 = 0i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var pCDATA_StackMapIndex : go.GoUInt64 = 1i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var pCDATA_InlTreeIndex : go.GoUInt64 = 2i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var pCDATA_ArgLiveIndex : go.GoUInt64 = 3i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var fUNCDATA_ArgsPointerMaps : go.GoUInt64 = 0i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var fUNCDATA_LocalsPointerMaps : go.GoUInt64 = 1i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var fUNCDATA_StackObjects : go.GoUInt64 = 2i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var fUNCDATA_InlTree : go.GoUInt64 = 3i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var fUNCDATA_OpenCodedDeferInfo : go.GoUInt64 = 4i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var fUNCDATA_ArgInfo : go.GoUInt64 = 5i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var fUNCDATA_ArgLiveInfo : go.GoUInt64 = 6i64;
/**
    * IDs for PCDATA and FUNCDATA tables in Go binaries.
    * 
    * These must agree with ../../../runtime/funcdata.h.
    
    
**/
var fUNCDATA_WrapInfo : go.GoUInt64 = 7i64;
/**
    * Special values for the PCDATA_UnsafePoint table.
    
    * Safe for async preemption
**/
var unsafePointSafe : go.GoUInt64 = -1i64;
/**
    * Special values for the PCDATA_UnsafePoint table.
    
    * Unsafe for async preemption
**/
var unsafePointUnsafe : go.GoUInt64 = -2i64;
/**
    * UnsafePointRestart1(2) apply on a sequence of instructions, within
    * which if an async preemption happens, we should back off the PC
    * to the start of the sequence when resuming.
    * We need two so we can distinguish the start/end of the sequence
    * in case that two sequences are next to each other.
    
    
**/
var unsafePointRestart1 : go.GoUInt64 = -3i64;
/**
    * Special values for the PCDATA_UnsafePoint table.
    
    
**/
var unsafePointRestart2 : go.GoUInt64 = -4i64;
/**
    * Like UnsafePointRestart1, but back to function entry if async preempted.
    
    
**/
var unsafePointRestartAtEntry : go.GoUInt64 = -5i64;
/**
    
    
    
**/
var invalid : Kind = 0i64;
/**
    
    
    
**/
var bool_ : Kind = 1i64;
/**
    
    
    
**/
var int_ : Kind = 2i64;
/**
    
    
    
**/
var int8 : Kind = 3i64;
/**
    
    
    
**/
var int16 : Kind = 4i64;
/**
    
    
    
**/
var int32 : Kind = 5i64;
/**
    
    
    
**/
var int64 : Kind = 6i64;
/**
    
    
    
**/
var uint : Kind = 7i64;
/**
    
    
    
**/
var uint8 : Kind = 8i64;
/**
    
    
    
**/
var uint16 : Kind = 9i64;
/**
    
    
    
**/
var uint32 : Kind = 10i64;
/**
    
    
    
**/
var uint64 : Kind = 11i64;
/**
    
    
    
**/
var uintptr : Kind = 12i64;
/**
    
    
    
**/
var float32 : Kind = 13i64;
/**
    
    
    
**/
var float64 : Kind = 14i64;
/**
    
    
    
**/
var complex64 : Kind = 15i64;
/**
    
    
    
**/
var complex128 : Kind = 16i64;
/**
    
    
    
**/
var array : Kind = 17i64;
/**
    
    
    
**/
var chan : Kind = 18i64;
/**
    
    
    
**/
var func : Kind = 19i64;
/**
    
    
    
**/
var interface_ : Kind = 20i64;
/**
    
    
    
**/
var map_ : Kind = 21i64;
/**
    
    
    
**/
var pointer : Kind = 22i64;
/**
    
    
    
**/
var slice : Kind = 23i64;
/**
    
    
    
**/
var string : Kind = 24i64;
/**
    
    
    
**/
var struct_ : Kind = 25i64;
/**
    
    
    
**/
var unsafePointer : Kind = 26i64;
/**
    * TODO (khr, drchase) why aren't these in TFlag?  Investigate, fix if possible.
    
    
**/
var kindDirectIface : go.GoUInt64 = 32i64;
/**
    
    
    * Type.gc points to GC program
**/
var kindGCProg : go.GoUInt64 = 64i64;
/**
    
    
    
**/
var kindMask : go.GoUInt64 = 31i64;
/**
    * TFlagUncommon means that there is a data with a type, UncommonType,
    * just beyond the shared-per-type common data.  That is, the data
    * for struct types will store their UncommonType at one offset, the
    * data for interface types will store their UncommonType at a different
    * offset.  UncommonType is always accessed via a pointer that is computed
    * using trust-us-we-are-the-implementors pointer arithmetic.
    * 
    * For example, if t.Kind() == Struct and t.tflag&TFlagUncommon != 0,
    * then t has UncommonType data and it can be accessed as:
    * 
    * 	type structTypeUncommon struct {
    * 		structType
    * 		u UncommonType
    * 	}
    * 	u := &(*structTypeUncommon)(unsafe.Pointer(t)).u
    
    
**/
var tFlagUncommon : TFlag = 1i64;
/**
    * TFlagExtraStar means the name in the str field has an
    * extraneous '*' prefix. This is because for most types T in
    * a program, the type *T also exists and reusing the str data
    * saves binary size.
    
    
**/
var tFlagExtraStar : TFlag = 2i64;
/**
    * TFlagNamed means the type has a name.
    
    
**/
var tFlagNamed : TFlag = 4i64;
/**
    * TFlagRegularMemory means that equal and hash functions can treat
    * this type as a single region of t.size bytes.
    
    
**/
var tFlagRegularMemory : TFlag = 8i64;
/**
    
    
    * <-chan
**/
var recvDir : ChanDir = 1i64;
/**
    
    
    * chan<-
**/
var sendDir : ChanDir = 2i64;
/**
    
    
    * chan
**/
var bothDir : ChanDir = 3i64;
/**
    
    
    
**/
var invalidDir : ChanDir = 0i64;
/**
    * RegArgs is a struct that has space for each argument
    * and return value register on the current architecture.
    * 
    * Assembly code knows the layout of the first two fields
    * of RegArgs.
    * 
    * RegArgs also contains additional space to hold pointers
    * when it may not be safe to keep them only in the integer
    * register space otherwise.
    
    
    * @see https://pkg.go.dev/internal/abi/#RegArgs
**/
@:eager typedef RegArgs = go._internal.internal.abi.Abi_regargs.RegArgs;
/**
    * Offset is for computing offsets of type data structures at compile/link time;
    * the target platform may not be the host platform.  Its state includes the
    * current offset, necessary alignment for the sequence of types, and the size
    * of pointers and alignment of slices, interfaces, and strings (this is for tearing-
    * resistant access to these types, if/when that is supported).
    
    
    * @see https://pkg.go.dev/internal/abi/#Offset
**/
@:eager typedef Offset = go._internal.internal.abi.Abi_offset.Offset;
/**
    * Type is the runtime representation of a Go type.
    * 
    * Type is also referenced implicitly
    * (in the form of expressions involving constants and arch.PtrSize)
    * in cmd/compile/internal/reflectdata/reflect.go
    * and cmd/link/internal/ld/decodesym.go
    * (e.g. data[2*arch.PtrSize+4] references the TFlag field)
    * unsafe.OffsetOf(Type{}.TFlag) cannot be used directly in those
    * places because it varies with cross compilation and experiments.
    
    
    * @see https://pkg.go.dev/internal/abi/#Type_
**/
@:eager typedef Type_ = go._internal.internal.abi.Abi_type_.Type_;
/**
    * Method on non-interface type
    
    
    * @see https://pkg.go.dev/internal/abi/#Method
**/
@:eager typedef Method = go._internal.internal.abi.Abi_method.Method;
/**
    * UncommonType is present only for defined types or types with methods
    * (if T is a defined type, the uncommonTypes for T and *T have methods).
    * Using a pointer to this struct reduces the overall size required
    * to describe a non-defined type with no methods.
    
    
    * @see https://pkg.go.dev/internal/abi/#UncommonType
**/
@:eager typedef UncommonType = go._internal.internal.abi.Abi_uncommontype.UncommonType;
/**
    * Imethod represents a method on an interface type
    
    
    * @see https://pkg.go.dev/internal/abi/#Imethod
**/
@:eager typedef Imethod = go._internal.internal.abi.Abi_imethod.Imethod;
/**
    * ArrayType represents a fixed array type.
    
    
    * @see https://pkg.go.dev/internal/abi/#ArrayType
**/
@:eager typedef ArrayType = go._internal.internal.abi.Abi_arraytype.ArrayType;
/**
    * ChanType represents a channel type
    
    
    * @see https://pkg.go.dev/internal/abi/#ChanType
**/
@:eager typedef ChanType = go._internal.internal.abi.Abi_chantype.ChanType;
/**
    
    
    
    * @see https://pkg.go.dev/internal/abi/#InterfaceType
**/
@:eager typedef InterfaceType = go._internal.internal.abi.Abi_interfacetype.InterfaceType;
/**
    
    
    
    * @see https://pkg.go.dev/internal/abi/#MapType
**/
@:eager typedef MapType = go._internal.internal.abi.Abi_maptype.MapType;
/**
    
    
    
    * @see https://pkg.go.dev/internal/abi/#SliceType
**/
@:eager typedef SliceType = go._internal.internal.abi.Abi_slicetype.SliceType;
/**
    * funcType represents a function type.
    * 
    * A *Type for each in and out parameter is stored in an array that
    * directly follows the funcType (and possibly its uncommonType). So
    * a function type with one method, one input, and one output is:
    * 
    * 	struct {
    * 		funcType
    * 		uncommonType
    * 		[2]*rtype    // [0] is in, [1] is out
    * 	}
    
    
    * @see https://pkg.go.dev/internal/abi/#FuncType
**/
@:eager typedef FuncType = go._internal.internal.abi.Abi_functype.FuncType;
/**
    
    
    
    * @see https://pkg.go.dev/internal/abi/#PtrType
**/
@:eager typedef PtrType = go._internal.internal.abi.Abi_ptrtype.PtrType;
/**
    
    
    
    * @see https://pkg.go.dev/internal/abi/#StructField
**/
@:eager typedef StructField = go._internal.internal.abi.Abi_structfield.StructField;
/**
    
    
    
    * @see https://pkg.go.dev/internal/abi/#StructType
**/
@:eager typedef StructType = go._internal.internal.abi.Abi_structtype.StructType;
/**
    
    
    
    * @see https://pkg.go.dev/internal/abi/#Name
**/
@:eager typedef Name = go._internal.internal.abi.Abi_name.Name;
/**
    * IntArgRegBitmap is a bitmap large enough to hold one bit per
    * integer argument/return register.
    * @see https://pkg.go.dev/internal/abi/#IntArgRegBitmap
**/
@:eager typedef IntArgRegBitmap = go._internal.internal.abi.Abi_intargregbitmap.IntArgRegBitmap;
/**
    * A FuncFlag records bits about a function, passed to the runtime.
    * @see https://pkg.go.dev/internal/abi/#FuncFlag
**/
@:eager typedef FuncFlag = go._internal.internal.abi.Abi_funcflag.FuncFlag;
/**
    * A FuncID identifies particular functions that need to be treated
    * specially by the runtime.
    * Note that in some situations involving plugins, there may be multiple
    * copies of a particular special runtime function.
    * @see https://pkg.go.dev/internal/abi/#FuncID
**/
@:eager typedef FuncID = go._internal.internal.abi.Abi_funcid.FuncID;
/**
    * A Kind represents the specific kind of type that a Type represents.
    * The zero Kind is not a valid kind.
    * @see https://pkg.go.dev/internal/abi/#Kind
**/
@:eager typedef Kind = go._internal.internal.abi.Abi_kind.Kind;
/**
    * TFlag is used by a Type to signal what extra type information is
    * available in the memory directly following the Type value.
    * @see https://pkg.go.dev/internal/abi/#TFlag
**/
@:eager typedef TFlag = go._internal.internal.abi.Abi_tflag.TFlag;
/**
    * NameOff is the offset to a name from moduledata.types.  See resolveNameOff in runtime.
    * @see https://pkg.go.dev/internal/abi/#NameOff
**/
@:eager typedef NameOff = go._internal.internal.abi.Abi_nameoff.NameOff;
/**
    * TypeOff is the offset to a type from moduledata.types.  See resolveTypeOff in runtime.
    * @see https://pkg.go.dev/internal/abi/#TypeOff
**/
@:eager typedef TypeOff = go._internal.internal.abi.Abi_typeoff.TypeOff;
/**
    * TextOff is an offset from the top of a text section.  See (rtype).textOff in runtime.
    * @see https://pkg.go.dev/internal/abi/#TextOff
**/
@:eager typedef TextOff = go._internal.internal.abi.Abi_textoff.TextOff;
/**
    
    * @see https://pkg.go.dev/internal/abi/#ChanDir
**/
@:eager typedef ChanDir = go._internal.internal.abi.Abi_chandir.ChanDir;
@:eager typedef RegArgs_asInterface = go._internal.internal.abi.Abi_regargs_asinterface.RegArgs_asInterface;
@:eager typedef RegArgsPointer = go._internal.internal.abi.Abi_regargspointer.RegArgsPointer;
@:eager typedef Offset_asInterface = go._internal.internal.abi.Abi_offset_asinterface.Offset_asInterface;
@:eager typedef OffsetPointer = go._internal.internal.abi.Abi_offsetpointer.OffsetPointer;
@:eager typedef Type__asInterface = go._internal.internal.abi.Abi_type__asinterface.Type__asInterface;
@:eager typedef Type_Pointer = go._internal.internal.abi.Abi_type_pointer.Type_Pointer;
@:eager typedef Method_asInterface = go._internal.internal.abi.Abi_method_asinterface.Method_asInterface;
@:eager typedef MethodPointer = go._internal.internal.abi.Abi_methodpointer.MethodPointer;
@:eager typedef UncommonType_asInterface = go._internal.internal.abi.Abi_uncommontype_asinterface.UncommonType_asInterface;
@:eager typedef UncommonTypePointer = go._internal.internal.abi.Abi_uncommontypepointer.UncommonTypePointer;
@:eager typedef Imethod_asInterface = go._internal.internal.abi.Abi_imethod_asinterface.Imethod_asInterface;
@:eager typedef ImethodPointer = go._internal.internal.abi.Abi_imethodpointer.ImethodPointer;
@:eager typedef ArrayType_asInterface = go._internal.internal.abi.Abi_arraytype_asinterface.ArrayType_asInterface;
@:eager typedef ArrayTypePointer = go._internal.internal.abi.Abi_arraytypepointer.ArrayTypePointer;
@:eager typedef ChanType_asInterface = go._internal.internal.abi.Abi_chantype_asinterface.ChanType_asInterface;
@:eager typedef ChanTypePointer = go._internal.internal.abi.Abi_chantypepointer.ChanTypePointer;
@:eager typedef InterfaceType_asInterface = go._internal.internal.abi.Abi_interfacetype_asinterface.InterfaceType_asInterface;
@:eager typedef InterfaceTypePointer = go._internal.internal.abi.Abi_interfacetypepointer.InterfaceTypePointer;
@:eager typedef MapType_asInterface = go._internal.internal.abi.Abi_maptype_asinterface.MapType_asInterface;
@:eager typedef MapTypePointer = go._internal.internal.abi.Abi_maptypepointer.MapTypePointer;
@:eager typedef SliceType_asInterface = go._internal.internal.abi.Abi_slicetype_asinterface.SliceType_asInterface;
@:eager typedef SliceTypePointer = go._internal.internal.abi.Abi_slicetypepointer.SliceTypePointer;
@:eager typedef FuncType_asInterface = go._internal.internal.abi.Abi_functype_asinterface.FuncType_asInterface;
@:eager typedef FuncTypePointer = go._internal.internal.abi.Abi_functypepointer.FuncTypePointer;
@:eager typedef PtrType_asInterface = go._internal.internal.abi.Abi_ptrtype_asinterface.PtrType_asInterface;
@:eager typedef PtrTypePointer = go._internal.internal.abi.Abi_ptrtypepointer.PtrTypePointer;
@:eager typedef StructField_asInterface = go._internal.internal.abi.Abi_structfield_asinterface.StructField_asInterface;
@:eager typedef StructFieldPointer = go._internal.internal.abi.Abi_structfieldpointer.StructFieldPointer;
@:eager typedef StructType_asInterface = go._internal.internal.abi.Abi_structtype_asinterface.StructType_asInterface;
@:eager typedef StructTypePointer = go._internal.internal.abi.Abi_structtypepointer.StructTypePointer;
@:eager typedef Name_asInterface = go._internal.internal.abi.Abi_name_asinterface.Name_asInterface;
@:eager typedef NamePointer = go._internal.internal.abi.Abi_namepointer.NamePointer;
@:eager typedef IntArgRegBitmap_asInterface = go._internal.internal.abi.Abi_intargregbitmap_asinterface.IntArgRegBitmap_asInterface;
@:eager typedef IntArgRegBitmapPointer = go._internal.internal.abi.Abi_intargregbitmappointer.IntArgRegBitmapPointer;
@:eager typedef FuncFlag_asInterface = go._internal.internal.abi.Abi_funcflag_asinterface.FuncFlag_asInterface;
@:eager typedef FuncFlagPointer = go._internal.internal.abi.Abi_funcflagpointer.FuncFlagPointer;
@:eager typedef FuncID_asInterface = go._internal.internal.abi.Abi_funcid_asinterface.FuncID_asInterface;
@:eager typedef FuncIDPointer = go._internal.internal.abi.Abi_funcidpointer.FuncIDPointer;
@:eager typedef Kind_asInterface = go._internal.internal.abi.Abi_kind_asinterface.Kind_asInterface;
@:eager typedef KindPointer = go._internal.internal.abi.Abi_kindpointer.KindPointer;
@:eager typedef TFlag_asInterface = go._internal.internal.abi.Abi_tflag_asinterface.TFlag_asInterface;
@:eager typedef TFlagPointer = go._internal.internal.abi.Abi_tflagpointer.TFlagPointer;
@:eager typedef NameOff_asInterface = go._internal.internal.abi.Abi_nameoff_asinterface.NameOff_asInterface;
@:eager typedef NameOffPointer = go._internal.internal.abi.Abi_nameoffpointer.NameOffPointer;
@:eager typedef TypeOff_asInterface = go._internal.internal.abi.Abi_typeoff_asinterface.TypeOff_asInterface;
@:eager typedef TypeOffPointer = go._internal.internal.abi.Abi_typeoffpointer.TypeOffPointer;
@:eager typedef TextOff_asInterface = go._internal.internal.abi.Abi_textoff_asinterface.TextOff_asInterface;
@:eager typedef TextOffPointer = go._internal.internal.abi.Abi_textoffpointer.TextOffPointer;
@:eager typedef ChanDir_asInterface = go._internal.internal.abi.Abi_chandir_asinterface.ChanDir_asInterface;
@:eager typedef ChanDirPointer = go._internal.internal.abi.Abi_chandirpointer.ChanDirPointer;
@:eager typedef RegArgsPointer_asInterface = go._internal.internal.abi.Abi_regargspointer_asinterface.RegArgsPointer_asInterface;
@:eager typedef RegArgsPointerPointer = go._internal.internal.abi.Abi_regargspointerpointer.RegArgsPointerPointer;
@:eager typedef OffsetPointer_asInterface = go._internal.internal.abi.Abi_offsetpointer_asinterface.OffsetPointer_asInterface;
@:eager typedef OffsetPointerPointer = go._internal.internal.abi.Abi_offsetpointerpointer.OffsetPointerPointer;
@:eager typedef Type_Pointer_asInterface = go._internal.internal.abi.Abi_type_pointer_asinterface.Type_Pointer_asInterface;
@:eager typedef Type_PointerPointer = go._internal.internal.abi.Abi_type_pointerpointer.Type_PointerPointer;
@:eager typedef MethodPointer_asInterface = go._internal.internal.abi.Abi_methodpointer_asinterface.MethodPointer_asInterface;
@:eager typedef MethodPointerPointer = go._internal.internal.abi.Abi_methodpointerpointer.MethodPointerPointer;
@:eager typedef UncommonTypePointer_asInterface = go._internal.internal.abi.Abi_uncommontypepointer_asinterface.UncommonTypePointer_asInterface;
@:eager typedef UncommonTypePointerPointer = go._internal.internal.abi.Abi_uncommontypepointerpointer.UncommonTypePointerPointer;
@:eager typedef ImethodPointer_asInterface = go._internal.internal.abi.Abi_imethodpointer_asinterface.ImethodPointer_asInterface;
@:eager typedef ImethodPointerPointer = go._internal.internal.abi.Abi_imethodpointerpointer.ImethodPointerPointer;
@:eager typedef ArrayTypePointer_asInterface = go._internal.internal.abi.Abi_arraytypepointer_asinterface.ArrayTypePointer_asInterface;
@:eager typedef ArrayTypePointerPointer = go._internal.internal.abi.Abi_arraytypepointerpointer.ArrayTypePointerPointer;
@:eager typedef ChanTypePointer_asInterface = go._internal.internal.abi.Abi_chantypepointer_asinterface.ChanTypePointer_asInterface;
@:eager typedef ChanTypePointerPointer = go._internal.internal.abi.Abi_chantypepointerpointer.ChanTypePointerPointer;
@:eager typedef InterfaceTypePointer_asInterface = go._internal.internal.abi.Abi_interfacetypepointer_asinterface.InterfaceTypePointer_asInterface;
@:eager typedef InterfaceTypePointerPointer = go._internal.internal.abi.Abi_interfacetypepointerpointer.InterfaceTypePointerPointer;
@:eager typedef MapTypePointer_asInterface = go._internal.internal.abi.Abi_maptypepointer_asinterface.MapTypePointer_asInterface;
@:eager typedef MapTypePointerPointer = go._internal.internal.abi.Abi_maptypepointerpointer.MapTypePointerPointer;
@:eager typedef SliceTypePointer_asInterface = go._internal.internal.abi.Abi_slicetypepointer_asinterface.SliceTypePointer_asInterface;
@:eager typedef SliceTypePointerPointer = go._internal.internal.abi.Abi_slicetypepointerpointer.SliceTypePointerPointer;
@:eager typedef FuncTypePointer_asInterface = go._internal.internal.abi.Abi_functypepointer_asinterface.FuncTypePointer_asInterface;
@:eager typedef FuncTypePointerPointer = go._internal.internal.abi.Abi_functypepointerpointer.FuncTypePointerPointer;
@:eager typedef PtrTypePointer_asInterface = go._internal.internal.abi.Abi_ptrtypepointer_asinterface.PtrTypePointer_asInterface;
@:eager typedef PtrTypePointerPointer = go._internal.internal.abi.Abi_ptrtypepointerpointer.PtrTypePointerPointer;
@:eager typedef StructFieldPointer_asInterface = go._internal.internal.abi.Abi_structfieldpointer_asinterface.StructFieldPointer_asInterface;
@:eager typedef StructFieldPointerPointer = go._internal.internal.abi.Abi_structfieldpointerpointer.StructFieldPointerPointer;
@:eager typedef StructTypePointer_asInterface = go._internal.internal.abi.Abi_structtypepointer_asinterface.StructTypePointer_asInterface;
@:eager typedef StructTypePointerPointer = go._internal.internal.abi.Abi_structtypepointerpointer.StructTypePointerPointer;
@:eager typedef NamePointer_asInterface = go._internal.internal.abi.Abi_namepointer_asinterface.NamePointer_asInterface;
@:eager typedef NamePointerPointer = go._internal.internal.abi.Abi_namepointerpointer.NamePointerPointer;
@:eager typedef IntArgRegBitmapPointer_asInterface = go._internal.internal.abi.Abi_intargregbitmappointer_asinterface.IntArgRegBitmapPointer_asInterface;
@:eager typedef IntArgRegBitmapPointerPointer = go._internal.internal.abi.Abi_intargregbitmappointerpointer.IntArgRegBitmapPointerPointer;
@:eager typedef FuncFlagPointer_asInterface = go._internal.internal.abi.Abi_funcflagpointer_asinterface.FuncFlagPointer_asInterface;
@:eager typedef FuncFlagPointerPointer = go._internal.internal.abi.Abi_funcflagpointerpointer.FuncFlagPointerPointer;
@:eager typedef FuncIDPointer_asInterface = go._internal.internal.abi.Abi_funcidpointer_asinterface.FuncIDPointer_asInterface;
@:eager typedef FuncIDPointerPointer = go._internal.internal.abi.Abi_funcidpointerpointer.FuncIDPointerPointer;
@:eager typedef KindPointer_asInterface = go._internal.internal.abi.Abi_kindpointer_asinterface.KindPointer_asInterface;
@:eager typedef KindPointerPointer = go._internal.internal.abi.Abi_kindpointerpointer.KindPointerPointer;
@:eager typedef TFlagPointer_asInterface = go._internal.internal.abi.Abi_tflagpointer_asinterface.TFlagPointer_asInterface;
@:eager typedef TFlagPointerPointer = go._internal.internal.abi.Abi_tflagpointerpointer.TFlagPointerPointer;
@:eager typedef NameOffPointer_asInterface = go._internal.internal.abi.Abi_nameoffpointer_asinterface.NameOffPointer_asInterface;
@:eager typedef NameOffPointerPointer = go._internal.internal.abi.Abi_nameoffpointerpointer.NameOffPointerPointer;
@:eager typedef TypeOffPointer_asInterface = go._internal.internal.abi.Abi_typeoffpointer_asinterface.TypeOffPointer_asInterface;
@:eager typedef TypeOffPointerPointer = go._internal.internal.abi.Abi_typeoffpointerpointer.TypeOffPointerPointer;
@:eager typedef TextOffPointer_asInterface = go._internal.internal.abi.Abi_textoffpointer_asinterface.TextOffPointer_asInterface;
@:eager typedef TextOffPointerPointer = go._internal.internal.abi.Abi_textoffpointerpointer.TextOffPointerPointer;
@:eager typedef ChanDirPointer_asInterface = go._internal.internal.abi.Abi_chandirpointer_asinterface.ChanDirPointer_asInterface;
@:eager typedef ChanDirPointerPointer = go._internal.internal.abi.Abi_chandirpointerpointer.ChanDirPointerPointer;
class Abi {
    /**
        * CommonSize returns sizeof(Type) for a compilation target with a given ptrSize
        * @see https://pkg.go.dev/internal/abi/#CommonSize
    **/
    static public inline function commonSize(_ptrSize:go.GoInt):go.GoInt return go._internal.internal.abi.Abi_commonsize.commonSize(_ptrSize);
    /**
        * StructFieldSize returns sizeof(StructField) for a compilation target with a given ptrSize
        * @see https://pkg.go.dev/internal/abi/#StructFieldSize
    **/
    static public inline function structFieldSize(_ptrSize:go.GoInt):go.GoInt return go._internal.internal.abi.Abi_structfieldsize.structFieldSize(_ptrSize);
    /**
        * UncommonSize returns sizeof(UncommonType).  This currently does not depend on ptrSize.
        * This exported function is in an internal package, so it may change to depend on ptrSize in the future.
        * @see https://pkg.go.dev/internal/abi/#UncommonSize
    **/
    static public inline function uncommonSize():go.GoUInt64 return go._internal.internal.abi.Abi_uncommonsize.uncommonSize();
    /**
        * IMethodSize returns sizeof(IMethod) for a compilation target with a given ptrSize
        * @see https://pkg.go.dev/internal/abi/#IMethodSize
    **/
    static public inline function iMethodSize(_ptrSize:go.GoInt):go.GoInt return go._internal.internal.abi.Abi_imethodsize.iMethodSize(_ptrSize);
    /**
        * KindOff returns the offset of Type.Kind_ for a compilation target with a given ptrSize
        * @see https://pkg.go.dev/internal/abi/#KindOff
    **/
    static public inline function kindOff(_ptrSize:go.GoInt):go.GoInt return go._internal.internal.abi.Abi_kindoff.kindOff(_ptrSize);
    /**
        * SizeOff returns the offset of Type.Size_ for a compilation target with a given ptrSize
        * @see https://pkg.go.dev/internal/abi/#SizeOff
    **/
    static public inline function sizeOff(_ptrSize:go.GoInt):go.GoInt return go._internal.internal.abi.Abi_sizeoff.sizeOff(_ptrSize);
    /**
        * PtrBytes returns the offset of Type.PtrBytes for a compilation target with a given ptrSize
        * @see https://pkg.go.dev/internal/abi/#PtrBytesOff
    **/
    static public inline function ptrBytesOff(_ptrSize:go.GoInt):go.GoInt return go._internal.internal.abi.Abi_ptrbytesoff.ptrBytesOff(_ptrSize);
    /**
        * TFlagOff returns the offset of Type.TFlag for a compilation target with a given ptrSize
        * @see https://pkg.go.dev/internal/abi/#TFlagOff
    **/
    static public inline function tFlagOff(_ptrSize:go.GoInt):go.GoInt return go._internal.internal.abi.Abi_tflagoff.tFlagOff(_ptrSize);
    /**
        * NewOffset returns a new Offset with offset 0 and alignment 1.
        * @see https://pkg.go.dev/internal/abi/#NewOffset
    **/
    static public inline function newOffset(_ptrSize:go.GoUInt8, _twoWordAlignSlices:Bool):go._internal.internal.abi.Abi_offset.Offset return go._internal.internal.abi.Abi_newoffset.newOffset(_ptrSize, _twoWordAlignSlices);
    /**
        * InitializedOffset returns a new Offset with specified offset, alignment, pointer size, and slice alignment.
        * @see https://pkg.go.dev/internal/abi/#InitializedOffset
    **/
    static public inline function initializedOffset(_off:go.GoInt, _align:go.GoUInt8, _ptrSize:go.GoUInt8, _twoWordAlignSlices:Bool):go._internal.internal.abi.Abi_offset.Offset return go._internal.internal.abi.Abi_initializedoffset.initializedOffset(_off, _align, _ptrSize, _twoWordAlignSlices);
    /**
        * CommonOffset returns the Offset to the data after the common portion of type data structures.
        * @see https://pkg.go.dev/internal/abi/#CommonOffset
    **/
    static public inline function commonOffset(_ptrSize:go.GoInt, _twoWordAlignSlices:Bool):go._internal.internal.abi.Abi_offset.Offset return go._internal.internal.abi.Abi_commonoffset.commonOffset(_ptrSize, _twoWordAlignSlices);
    /**
        * FuncPCABI0 returns the entry PC of the function f, which must be a
        * direct reference of a function defined as ABI0. Otherwise it is a
        * compile-time error.
        * 
        * Implemented as a compile intrinsic.
        * @see https://pkg.go.dev/internal/abi/#FuncPCABI0
    **/
    static public inline function funcPCABI0(_f:go.AnyInterface):go.GoUIntptr return go._internal.internal.abi.Abi_funcpcabi0.funcPCABI0(_f);
    /**
        * FuncPCABIInternal returns the entry PC of the function f. If f is a
        * direct reference of a function, it must be defined as ABIInternal.
        * Otherwise it is a compile-time error. If f is not a direct reference
        * of a defined function, it assumes that f is a func value. Otherwise
        * the behavior is undefined.
        * 
        * Implemented as a compile intrinsic.
        * @see https://pkg.go.dev/internal/abi/#FuncPCABIInternal
    **/
    static public inline function funcPCABIInternal(_f:go.AnyInterface):go.GoUIntptr return go._internal.internal.abi.Abi_funcpcabiinternal.funcPCABIInternal(_f);
    /**
        
        * @see https://pkg.go.dev/internal/abi/#NewName
    **/
    static public inline function newName(_n:go.GoString, _tag:go.GoString, _exported:Bool, _embedded:Bool):go._internal.internal.abi.Abi_name.Name return go._internal.internal.abi.Abi_newname.newName(_n, _tag, _exported, _embedded);
}
