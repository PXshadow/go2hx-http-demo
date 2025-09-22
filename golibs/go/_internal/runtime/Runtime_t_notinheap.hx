package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_notinheap_static_extension.T_notInHeap_static_extension) @:using(go._internal.runtime.Runtime_t_notinheap_static_extension.T_notInHeap_static_extension) class T_notInHeap {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new T_notInHeap();
    }
}
