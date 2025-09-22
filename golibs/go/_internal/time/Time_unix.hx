package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function unix(_sec:go.GoInt64, _nsec:go.GoInt64):go._internal.time.Time_time.Time {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1397"
        if (((_nsec < (0i64 : go.GoInt64) : Bool) || (_nsec >= (1000000000i64 : go.GoInt64) : Bool) : Bool)) {
            var _n = (_nsec / (1000000000i64 : go.GoInt64) : go.GoInt64);
            _sec = (_sec + (_n) : go.GoInt64);
            _nsec = (_nsec - ((_n * (1000000000i64 : go.GoInt64) : go.GoInt64)) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1401"
            if ((_nsec < (0i64 : go.GoInt64) : Bool)) {
                _nsec = (_nsec + ((1000000000i64 : go.GoInt64)) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1403"
                _sec--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1406"
        return go._internal.time.Time__unixtime._unixTime(_sec, (_nsec : go.GoInt32))?.__copy__();
    }
