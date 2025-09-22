package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _absWeekday(_abs:go.GoUInt64):go._internal.time.Time_weekday.Weekday {
        var _sec = (((_abs + (86400i64 : go.GoUInt64) : go.GoUInt64)) % (604800i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L536"
        return (((_sec : go.GoInt) / (86400 : go.GoInt) : go.GoInt) : go._internal.time.Time_weekday.Weekday);
    }
