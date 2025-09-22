package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _when(_d:go._internal.time.Time_duration.Duration):go.GoInt64 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L29"
        if ((_d <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L30"
            return go._internal.time.Time__runtimenano._runtimeNano();
        };
        var _t = (go._internal.time.Time__runtimenano._runtimeNano() + (_d : go.GoInt64) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L33"
        if ((_t < (0i64 : go.GoInt64) : Bool)) {
            _t = (9223372036854775807i64 : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sleep.go#L38"
        return _t;
    }
