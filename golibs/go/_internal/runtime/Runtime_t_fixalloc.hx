package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_fixalloc_static_extension.T_fixalloc_static_extension) @:using(go._internal.runtime.Runtime_t_fixalloc_static_extension.T_fixalloc_static_extension) class T_fixalloc {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new T_fixalloc();
    }
}
