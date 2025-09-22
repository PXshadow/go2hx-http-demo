package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_memprofilerecord_static_extension.MemProfileRecord_static_extension) @:using(go._internal.runtime.Runtime_memprofilerecord_static_extension.MemProfileRecord_static_extension) class MemProfileRecord {
    public var allocBytes : go.GoInt64 = 0;
    public var freeBytes : go.GoInt64 = 0;
    public var allocObjects : go.GoInt64 = 0;
    public var freeObjects : go.GoInt64 = 0;
    public var stack0 : go.GoArray<go.GoUIntptr> = new go.GoArray<go.GoUIntptr>(32, 32);
    public function new(?allocBytes:go.GoInt64, ?freeBytes:go.GoInt64, ?allocObjects:go.GoInt64, ?freeObjects:go.GoInt64, ?stack0:go.GoArray<go.GoUIntptr>) {
        if (allocBytes != null) this.allocBytes = allocBytes;
        if (freeBytes != null) this.freeBytes = freeBytes;
        if (allocObjects != null) this.allocObjects = allocObjects;
        if (freeObjects != null) this.freeObjects = freeObjects;
        if (stack0 != null) this.stack0 = stack0;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "allocBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "freeBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "allocObjects", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "freeObjects", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "stack0", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, 32) }, optional : false }])));
    public function __copy__() {
        return new MemProfileRecord(allocBytes, freeBytes, allocObjects, freeObjects, stack0);
    }
}
