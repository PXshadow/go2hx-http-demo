package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_pinner_static_extension.Pinner_static_extension) @:using(go._internal.runtime.Runtime_pinner_static_extension.Pinner_static_extension) class Pinner {
    @:embedded
    public var _pinner : go.Ref<go._internal.runtime.Runtime_t_pinner.T_pinner> = (null : go.Ref<go._internal.runtime.Runtime_t_pinner.T_pinner>);
    public function new(?_pinner:go.Ref<go._internal.runtime.Runtime_t_pinner.T_pinner>) {
        if (_pinner != null) this._pinner = _pinner;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_pinner", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_pinnerdott_pinner.__type__godot_internaldotruntimedotRuntime_t_pinnerdotT_pinner }) }, optional : false }])));
    public function __copy__() {
        return new Pinner(_pinner);
    }
}
