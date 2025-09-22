package go._internal.runtime;
@:structInit @:using(go._internal.runtime.Runtime_t_heapstatsaggregate_static_extension.T_heapStatsAggregate_static_extension) @:using(go._internal.runtime.Runtime_t_heapstatsaggregate_static_extension.T_heapStatsAggregate_static_extension) class T_heapStatsAggregate {
    @:embedded
    public var _heapStatsDelta : go._internal.runtime.Runtime_t_heapstatsdelta.T_heapStatsDelta = ({} : go._internal.runtime.Runtime_t_heapstatsdelta.T_heapStatsDelta);
    public function new(?_heapStatsDelta:go._internal.runtime.Runtime_t_heapstatsdelta.T_heapStatsDelta) {
        if (_heapStatsDelta != null) this._heapStatsDelta = _heapStatsDelta;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_heapStatsDelta", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotruntimedotruntime_t_heapstatsdeltadott_heapstatsdelta.__type__godot_internaldotruntimedotRuntime_t_heapstatsdeltadotT_heapStatsDelta }, optional : false }])));
    public function __copy__() {
        return new T_heapStatsAggregate(_heapStatsDelta);
    }
}
