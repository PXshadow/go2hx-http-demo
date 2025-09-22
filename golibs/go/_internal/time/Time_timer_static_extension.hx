package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.Timer_asInterface) class Timer_static_extension {
    @:keep
    @:tdfield
    static public function reset( _t:go.Ref<go._internal.time.Time_timer.Timer>, _d:go._internal.time.Time_duration.Duration):Bool {
        @:recv var _t:go.Ref<go._internal.time.Time_timer.Timer> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L135"
        if ((@:checkr _t ?? throw "null pointer dereference")._r._f == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L136"
            throw new go.AnyInterface(("time: Reset called on uninitialized Timer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _w = (go._internal.time.Time__when._when(_d) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L139"
        return go._internal.time.Time__resettimer._resetTimer((go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_runtimetimerdott_runtimetimer.__type__godot_internaldottimedotTime_t_runtimetimerdotT_runtimeTimer })) : go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>), _w);
    }
    @:keep
    @:tdfield
    static public function stop( _t:go.Ref<go._internal.time.Time_timer.Timer>):Bool {
        @:recv var _t:go.Ref<go._internal.time.Time_timer.Timer> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L78"
        if ((@:checkr _t ?? throw "null pointer dereference")._r._f == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L79"
            throw new go.AnyInterface(("time: Stop called on uninitialized Timer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L81"
        return go._internal.time.Time__stoptimer._stopTimer((go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_runtimetimerdott_runtimetimer.__type__godot_internaldottimedotTime_t_runtimetimerdotT_runtimeTimer })) : go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>));
    }
}
