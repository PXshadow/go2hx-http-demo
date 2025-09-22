package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.Ticker_asInterface) class Ticker_static_extension {
    @:keep
    @:tdfield
    static public function reset( _t:go.Ref<go._internal.time.Time_ticker.Ticker>, _d:go._internal.time.Time_duration.Duration):Void {
        @:recv var _t:go.Ref<go._internal.time.Time_ticker.Ticker> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L52"
        if ((_d <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L53"
            throw new go.AnyInterface(("non-positive interval for Ticker.Reset" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L55"
        if ((@:checkr _t ?? throw "null pointer dereference")._r._f == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L56"
            throw new go.AnyInterface(("time: Reset called on uninitialized Ticker" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L58"
        go._internal.time.Time__modtimer._modTimer((go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_runtimetimerdott_runtimetimer.__type__godot_internaldottimedotTime_t_runtimetimerdotT_runtimeTimer })) : go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>), go._internal.time.Time__when._when(_d), (_d : go.GoInt64), (@:checkr _t ?? throw "null pointer dereference")._r._f, (@:checkr _t ?? throw "null pointer dereference")._r._arg, (@:checkr _t ?? throw "null pointer dereference")._r._seq);
    }
    @:keep
    @:tdfield
    static public function stop( _t:go.Ref<go._internal.time.Time_ticker.Ticker>):Void {
        @:recv var _t:go.Ref<go._internal.time.Time_ticker.Ticker> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L45"
        go._internal.time.Time__stoptimer._stopTimer((go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_runtimetimerdott_runtimetimer.__type__godot_internaldottimedotTime_t_runtimetimerdotT_runtimeTimer })) : go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>));
    }
}
