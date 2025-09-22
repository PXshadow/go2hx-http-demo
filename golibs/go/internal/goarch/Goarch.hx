package go.internal.goarch;
/**
    
    
    
**/
var aMD64 : ArchFamilyType = 0i64;
/**
    
    
    
**/
var aRM : ArchFamilyType = 1i64;
/**
    
    
    
**/
var aRM64 : ArchFamilyType = 2i64;
/**
    
    
    
**/
var i386 : ArchFamilyType = 3i64;
/**
    
    
    
**/
var lOONG64 : ArchFamilyType = 4i64;
/**
    
    
    
**/
var mIPS : ArchFamilyType = 5i64;
/**
    
    
    
**/
var mIPS64 : ArchFamilyType = 6i64;
/**
    
    
    
**/
var pPC64 : ArchFamilyType = 7i64;
/**
    
    
    
**/
var rISCV64 : ArchFamilyType = 8i64;
/**
    
    
    
**/
var s390X : ArchFamilyType = 9i64;
/**
    
    
    
**/
var wASM : ArchFamilyType = 10i64;
/**
    * PtrSize is the size of a pointer in bytes - unsafe.Sizeof(uintptr(0)) but as an ideal constant.
    * It is also the size of the machine's native word size (that is, 4 on 32-bit systems, 8 on 64-bit).
    
    
**/
var ptrSize : go.GoUInt64 = 4i64;
/**
    * ArchFamily is the architecture family (AMD64, ARM, ...)
    
    
**/
var archFamily : ArchFamilyType = 10i64;
/**
    * BigEndian reports whether the architecture is big-endian.
    
    
**/
var bigEndian : Bool = false;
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
    
    
    
**/
var gOARCH : go.GoString = ("wasm" : go.GoString);
/**
    
    
    
**/
var is386 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isAmd64 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isAmd64p32 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isArm : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isArmbe : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isArm64 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isArm64be : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isLoong64 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isMips : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isMipsle : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isMips64 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isMips64le : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isMips64p32 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isMips64p32le : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isPpc : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isPpc64 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isPpc64le : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isRiscv : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isRiscv64 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isS390 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isS390x : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isSparc : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isSparc64 : go.GoUInt64 = 0i64;
/**
    
    
    
**/
var isWasm : go.GoUInt64 = 1i64;
/**
    
    * @see https://pkg.go.dev/internal/goarch/#ArchFamilyType
**/
@:eager typedef ArchFamilyType = go._internal.internal.goarch.Goarch_archfamilytype.ArchFamilyType;
@:eager typedef ArchFamilyType_asInterface = go._internal.internal.goarch.Goarch_archfamilytype_asinterface.ArchFamilyType_asInterface;
@:eager typedef ArchFamilyTypePointer = go._internal.internal.goarch.Goarch_archfamilytypepointer.ArchFamilyTypePointer;
@:eager typedef ArchFamilyTypePointer_asInterface = go._internal.internal.goarch.Goarch_archfamilytypepointer_asinterface.ArchFamilyTypePointer_asInterface;
@:eager typedef ArchFamilyTypePointerPointer = go._internal.internal.goarch.Goarch_archfamilytypepointerpointer.ArchFamilyTypePointerPointer;
/**
    * package goarch contains GOARCH-specific constants.
**/
class Goarch {

}
