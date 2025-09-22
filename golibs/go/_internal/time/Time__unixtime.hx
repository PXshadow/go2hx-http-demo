package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _unixTime(_sec:go.GoInt64, _nsec:go.GoInt32):go._internal.time.Time_time.Time {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1124"
        return (new go._internal.time.Time_time.Time((_nsec : go.GoUInt64), (_sec + (62135596800i64 : go.GoInt64) : go.GoInt64), go._internal.time.Time_local.local) : go._internal.time.Time_time.Time);
    }
