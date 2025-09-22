package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _lessThanHalf(_x:go._internal.time.Time_duration.Duration, _y:go._internal.time.Time_duration.Duration):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L809"
        return (((_x : go.GoUInt64) + (_x : go.GoUInt64) : go.GoUInt64) < (_y : go.GoUInt64) : Bool);
    }
