package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_traceframe_static_extension.T_traceFrame_static_extension) @:using(go._internal.runtime.Runtime_t_traceframe_static_extension.T_traceFrame_static_extension) class T_traceFrame {
    public var pC : go.GoUIntptr = new go.GoUIntptr(0);
    public function new(?pC:go.GoUIntptr) {
        if (pC != null) this.pC = pC;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "pC", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }])));
    public function __copy__() {
        return new T_traceFrame(pC);
    }
}
