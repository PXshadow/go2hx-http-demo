package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _startTimer(_0:go.Ref<go._internal.time.Time_t_runtimetimer.T_runtimeTimer>):Void {
        final t:Dynamic = _0;
        t._status = 1;
        var diff = (t._when - go._internal.time.Time__runtimenano._runtimeNano()) / (1000 * 1000);
        if (diff > 1 << 31 - 1) return;
        if (diff < 0) diff = 0;
        final d = (diff : go.GoInt).toBasic() + 1;
        final timer = new haxe.Timer(d);
        timer.run = function() {
            timer.stop();
            t._status = 0;
            if (t._period != (0 : go.GoInt64)) {
                t._when += t._period;
                go._internal.time.Time__starttimer._startTimer(t);
            };
            go.Go.routine(function() {
                t._f(t._arg, new go.GoUIntptr(0));
            });
        };
        t._pp = new go.GoUIntptr(timer);
    }
