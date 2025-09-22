package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function unixMicro(_usec:go.GoInt64):go._internal.time.Time_time.Time {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1418"
        return go._internal.time.Time_unix.unix((_usec / (1000000i64 : go.GoInt64) : go.GoInt64), (((_usec % (1000000i64 : go.GoInt64) : go.GoInt64)) * (1000i64 : go.GoInt64) : go.GoInt64))?.__copy__();
    }
