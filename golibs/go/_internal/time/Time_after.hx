package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function after(_d:go._internal.time.Time_duration.Duration):go.Chan<go._internal.time.Time_time.Time> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L157"
        return go._internal.time.Time_newtimer.newTimer(_d).c;
    }
