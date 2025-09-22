package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _stopTimer(_0:go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>):Bool {
        final t = _0;
        if (t._pp != new go.GoUIntptr(0)) {
            final timer:haxe.Timer = t._pp.toDynamic();
            timer.stop();
        };
        final wasActive = t._status == 1;
        t._status = 0;
        return wasActive;
    }
