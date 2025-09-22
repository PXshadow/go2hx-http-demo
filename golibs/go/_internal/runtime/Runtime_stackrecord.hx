package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_stackrecord_static_extension.StackRecord_static_extension) @:using(go._internal.runtime.Runtime_stackrecord_static_extension.StackRecord_static_extension) class StackRecord {
    public var stack0 : go.GoArray<go.GoUIntptr> = new go.GoArray<go.GoUIntptr>(32, 32);
    public function new(?stack0:go.GoArray<go.GoUIntptr>) {
        if (stack0 != null) this.stack0 = stack0;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "stack0", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, 32) }, optional : false }])));
    public function __copy__() {
        return new StackRecord(stack0);
    }
}
