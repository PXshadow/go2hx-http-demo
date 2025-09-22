package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function afterFunc(_d:go._internal.time.Time_duration.Duration, _f:() -> Void):go.Ref<go._internal.time.Time_timer.Timer> {
        var _t = (go.Go.setRef(({ _r : ({ _when : go._internal.time.Time__when._when(_d), _f : go._internal.time.Time__gofunc._goFunc, _arg : new go.AnyInterface(_f, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }))) } : go._internal.time.Time_t_runtimetimer.T_runtimeTimer) } : go._internal.time.Time_timer.Timer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timerdottimer.__type__godot_internaldottimedotTime_timerdotTimer })) : go.Ref<go._internal.time.Time_timer.Timer>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L171"
        go._internal.time.Time__starttimer._startTimer((go.Go.setRef((@:checkr _t ?? throw "null pointer dereference")._r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_t_runtimetimerdott_runtimetimer.__type__godot_internaldottimedotTime_t_runtimetimerdotT_runtimeTimer })) : go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L172"
        return _t;
    }
