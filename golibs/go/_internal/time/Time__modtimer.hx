package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _modTimer(_t:go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>, _when:go.GoInt64, _period:go.GoInt64, _f:(go.AnyInterface, go.GoUIntptr) -> Void, _arg:go.AnyInterface, _seq:go.GoUIntptr):Void {
        go._internal.time.Time__stoptimer._stopTimer(_t);
        _t._when = _when;
        _t._period = _period;
        _t._f = _f;
        _t._arg = _arg;
        _t._seq = _seq;
        go._internal.time.Time__starttimer._startTimer(_t);
    }
