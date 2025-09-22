package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
@:structInit @:using(go._internal.internal.abi.Abi_regargs_static_extension.RegArgs_static_extension) @:using(go._internal.internal.abi.Abi_regargs_static_extension.RegArgs_static_extension) class RegArgs {
    public var ints : go.GoArray<go.GoUIntptr> = new go.GoArray<go.GoUIntptr>(0, 0);
    public var floats : go.GoArray<go.GoUInt64> = new go.GoArray<go.GoUInt64>(0, 0).__setNumber64__();
    public var ptrs : go.GoArray<go._internal.unsafe.Unsafe.UnsafePointer> = new go.GoArray<go._internal.unsafe.Unsafe.UnsafePointer>(0, 0);
    public var returnIsPtr : go._internal.internal.abi.Abi_intargregbitmap.IntArgRegBitmap = new go._internal.internal.abi.Abi_intargregbitmap.IntArgRegBitmap(0, 0, ...[for (i in 0 ... 0) (0 : go.GoUInt8)]);
    public function new(?ints:go.GoArray<go.GoUIntptr>, ?floats:go.GoArray<go.GoUInt64>, ?ptrs:go.GoArray<go._internal.unsafe.Unsafe.UnsafePointer>, ?returnIsPtr:go._internal.internal.abi.Abi_intargregbitmap.IntArgRegBitmap) {
        if (ints != null) this.ints = ints;
        if (floats != null) this.floats = floats;
        if (ptrs != null) this.ptrs = ptrs;
        if (returnIsPtr != null) this.returnIsPtr = returnIsPtr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "ints", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, 0) }, optional : false }, { name : "floats", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 0) }, optional : false }, { name : "ptrs", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, 0) }, optional : false }, { name : "returnIsPtr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotabidotabi_intargregbitmapdotintargregbitmap.__type__godot_internaldotinternaldotabidotAbi_intargregbitmapdotIntArgRegBitmap }, optional : false }])));
    public function __copy__() {
        return new RegArgs(ints, floats, ptrs, returnIsPtr);
    }
}
