package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_funcinfo_static_extension.T_funcInfo_static_extension) @:using(go._internal.runtime.Runtime_t_funcinfo_static_extension.T_funcInfo_static_extension) class T_funcInfo {
    @:embedded
    public var __func : go.Ref<go._internal.runtime.Runtime_t__func.T__func> = (null : go.Ref<go._internal.runtime.Runtime_t__func.T__func>);
    public function new(?__func:go.Ref<go._internal.runtime.Runtime_t__func.T__func>) {
        if (__func != null) this.__func = __func;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__func", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t__funcdott__func.__type__godot_internaldotruntimedotRuntime_t__funcdotT__func }) }, optional : false }])));
    public function __copy__() {
        return new T_funcInfo(__func);
    }
}
