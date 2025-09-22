package go._internal.reflect;
@:structInit @:using(go._internal.reflect.Reflect_t_nonemptyinterface_static_extension.T_nonEmptyInterface_static_extension) @:using(go._internal.reflect.Reflect_t_nonemptyinterface_static_extension.T_nonEmptyInterface_static_extension) class T_nonEmptyInterface {
    public function new() {}
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([])));
    public function __copy__() {
        return new T_nonEmptyInterface();
    }
}
