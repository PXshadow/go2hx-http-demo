package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_liveuserarenachunk_static_extension.T_liveUserArenaChunk_static_extension) @:using(go._internal.runtime.Runtime_t_liveuserarenachunk_static_extension.T_liveUserArenaChunk_static_extension) class T_liveUserArenaChunk {
    @:embedded
    public var _mspan : go.Ref<go._internal.runtime.Runtime_t_mspan.T_mspan> = (null : go.Ref<go._internal.runtime.Runtime_t_mspan.T_mspan>);
    public function new(?_mspan:go.Ref<go._internal.runtime.Runtime_t_mspan.T_mspan>) {
        if (_mspan != null) this._mspan = _mspan;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mspan", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_mspandott_mspan.__type__godot_internaldotruntimedotRuntime_t_mspandotT_mspan }) }, optional : false }])));
    public function __copy__() {
        return new T_liveUserArenaChunk(_mspan);
    }
}
