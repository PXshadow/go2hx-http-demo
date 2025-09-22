package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:structInit @:using(go._internal.time.Time_ticker_static_extension.Ticker_static_extension) @:using(go._internal.time.Time_ticker_static_extension.Ticker_static_extension) class Ticker {
    public var c : go.Chan<go._internal.time.Time_time.Time> = (null : go.Chan<go._internal.time.Time_time.Time>);
    public var _r : go._internal.time.Time_t_runtimetimer.T_runtimeTimer = ({} : go._internal.time.Time_t_runtimetimer.T_runtimeTimer);
    public function new(?c:go.Chan<go._internal.time.Time_time.Time>, ?_r:go._internal.time.Time_t_runtimetimer.T_runtimeTimer) {
        if (c != null) this.c = c;
        if (_r != null) this._r = _r;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "c", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }) }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_runtimetimerdott_runtimetimer.__type__godot_internaldottimedotTime_t_runtimetimerdotT_runtimeTimer }, optional : false }])));
    public function __copy__() {
        return new Ticker(c, _r);
    }
}
