package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_cpustatsaggregate_static_extension.T_cpuStatsAggregate_static_extension) @:using(go._internal.runtime.Runtime_t_cpustatsaggregate_static_extension.T_cpuStatsAggregate_static_extension) class T_cpuStatsAggregate {
    @:embedded
    public var _cpuStats : go._internal.runtime.Runtime_t_cpustats.T_cpuStats = ({} : go._internal.runtime.Runtime_t_cpustats.T_cpuStats);
    public function new(?_cpuStats:go._internal.runtime.Runtime_t_cpustats.T_cpuStats) {
        if (_cpuStats != null) this._cpuStats = _cpuStats;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cpuStats", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_cpustatsdott_cpustats.__type__godot_internaldotruntimedotRuntime_t_cpustatsdotT_cpuStats }, optional : false }])));
    public function __copy__() {
        return new T_cpuStatsAggregate(_cpuStats);
    }
}
