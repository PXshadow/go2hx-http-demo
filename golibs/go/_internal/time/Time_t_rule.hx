package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.time.Time_t_rule_static_extension.T_rule_static_extension) @:using(go._internal.time.Time_t_rule_static_extension.T_rule_static_extension) class T_rule {
    public var _kind : go._internal.time.Time_t_rulekind.T_ruleKind = ((0 : go.GoInt) : go._internal.time.Time_t_rulekind.T_ruleKind);
    public var _day : go.GoInt = 0;
    public var _week : go.GoInt = 0;
    public var _mon : go.GoInt = 0;
    public var _time : go.GoInt = 0;
    public function new(?_kind:go._internal.time.Time_t_rulekind.T_ruleKind, ?_day:go.GoInt, ?_week:go.GoInt, ?_mon:go.GoInt, ?_time:go.GoInt) {
        if (_kind != null) this._kind = _kind;
        if (_day != null) this._day = _day;
        if (_week != null) this._week = _week;
        if (_mon != null) this._mon = _mon;
        if (_time != null) this._time = _time;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_kind", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_rulekinddott_rulekind.__type__godot_internaldottimedotTime_t_rulekinddotT_ruleKind }, optional : false }, { name : "_day", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_week", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_mon", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_time", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_rule(_kind, _day, _week, _mon, _time);
    }
}
