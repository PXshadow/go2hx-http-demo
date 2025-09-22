package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _sendTime(_c:go.AnyInterface, _seq:go.GoUIntptr):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L144"
        {
            var __select__ = true;
            var __c__0 = (go.Go.typeAssert(_c, go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime })) : go.Chan<go._internal.time.Time_time.Time>);
            while (__select__) {
                if ((go.Go.typeAssert(_c, go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime })) : go.Chan<go._internal.time.Time_time.Time>) != null && __c__0.__isSend__(true)) {
                    __select__ = false;
                    {
                        __c__0.__send__(go._internal.time.Time_now.now()?.__copy__());
                        {};
                    };
                } else {
                    __select__ = false;
                    {};
                };
                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                go._internal.internal.Async.tick();
            };
            __c__0.__reset__();
        };
    }
