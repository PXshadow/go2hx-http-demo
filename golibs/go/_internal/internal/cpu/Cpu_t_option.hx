package go._internal.internal.cpu;
@:structInit @:using(go._internal.internal.cpu.Cpu_t_option_static_extension.T_option_static_extension) @:using(go._internal.internal.cpu.Cpu_t_option_static_extension.T_option_static_extension) class T_option {
    public var name : go.GoString = "";
    public var feature : go.Pointer<Bool> = (null : go.Pointer<Bool>);
    public var specified : Bool = false;
    public var enable : Bool = false;
    public function new(?name:go.GoString, ?feature:go.Pointer<Bool>, ?specified:Bool, ?enable:Bool) {
        if (name != null) this.name = name;
        if (feature != null) this.feature = feature;
        if (specified != null) this.specified = specified;
        if (enable != null) this.enable = enable;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "name", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "feature", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.pointerType({ get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }) }, optional : false }, { name : "specified", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "enable", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_option(name, feature, specified, enable);
    }
}
