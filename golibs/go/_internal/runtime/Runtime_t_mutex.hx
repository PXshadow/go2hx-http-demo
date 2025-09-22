package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_mutex_static_extension.T_mutex_static_extension) @:using(go._internal.runtime.Runtime_t_mutex_static_extension.T_mutex_static_extension) class T_mutex {
    @:embedded
    public var _lockRankStruct : go._internal.runtime.Runtime_t_lockrankstruct.T_lockRankStruct = ({} : go._internal.runtime.Runtime_t_lockrankstruct.T_lockRankStruct);
    public function new(?_lockRankStruct:go._internal.runtime.Runtime_t_lockrankstruct.T_lockRankStruct) {
        if (_lockRankStruct != null) this._lockRankStruct = _lockRankStruct;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_lockRankStruct", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_lockrankstructdott_lockrankstruct.__type__godot_internaldotruntimedotRuntime_t_lockrankstructdotT_lockRankStruct }, optional : false }])));
    public function __copy__() {
        return new T_mutex(_lockRankStruct);
    }
}
