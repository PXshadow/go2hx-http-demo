package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function tick(_d:go._internal.time.Time_duration.Duration):go.Chan<go._internal.time.Time_time.Time> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L67"
        if ((_d <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L68"
            return (null : go.Chan<go._internal.time.Time_time.Time>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/tick.go#L70"
        return go._internal.time.Time_newticker.newTicker(_d).c;
    }
