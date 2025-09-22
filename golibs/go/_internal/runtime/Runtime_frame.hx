package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_frame_static_extension.Frame_static_extension) @:using(go._internal.runtime.Runtime_frame_static_extension.Frame_static_extension) class Frame {
    public var pC : go.GoUIntptr = new go.GoUIntptr(0);
    public var func : go.Ref<go._internal.runtime.Runtime_func.Func> = (null : go.Ref<go._internal.runtime.Runtime_func.Func>);
    public var function_ : go.GoString = "";
    public var file : go.GoString = "";
    public var line : go.GoInt = 0;
    public var entry : go.GoUIntptr = new go.GoUIntptr(0);
    public function new(?pC:go.GoUIntptr, ?func:go.Ref<go._internal.runtime.Runtime_func.Func>, ?function_:go.GoString, ?file:go.GoString, ?line:go.GoInt, ?entry:go.GoUIntptr) {
        if (pC != null) this.pC = pC;
        if (func != null) this.func = func;
        if (function_ != null) this.function_ = function_;
        if (file != null) this.file = file;
        if (line != null) this.line = line;
        if (entry != null) this.entry = entry;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "pC", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "func", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_funcdotfunc.__type__godot_internaldotruntimedotRuntime_funcdotFunc }) }, optional : false }, { name : "function_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "file", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "line", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "entry", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }])));
    public function __copy__() {
        return new Frame(pC, func, function_, file, line, entry);
    }
}
