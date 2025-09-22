package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function since(_t:go._internal.time.Time_time.Time):go._internal.time.Time_duration.Duration {
        var _now:go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L913"
        if ((_t._wall & (-9223372036854775808i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            _now = (new go._internal.time.Time_time.Time((-9223372036854775808i64 : go.GoUInt64), (go._internal.time.Time__runtimenano._runtimeNano() - go._internal.time.Time__startnano._startNano : go.GoInt64), null) : go._internal.time.Time_time.Time);
        } else {
            _now = go._internal.time.Time_now.now()?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L919"
        return _now.sub(_t?.__copy__());
    }
