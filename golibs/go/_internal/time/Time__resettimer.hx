package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _resetTimer(_0:go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>, _1:go.GoInt64):Bool {
        final t = _0;
        final when = _1;
        final wasActive = t._status == 1;
        return wasActive;
    }
