package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function now():go._internal.time.Time_time.Time {
        var __tmp__ = go._internal.time.Time__now._now(), _sec:go.GoInt64 = __tmp__._0, _nsec:go.GoInt32 = __tmp__._1, _mono:go.GoInt64 = __tmp__._2;
        _mono = (_mono - (go._internal.time.Time__startnano._startNano) : go.GoInt64);
        _sec = (_sec + ((2682288000i64 : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1114"
        if (((_sec : go.GoUInt64) >> (33i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1118"
            return (new go._internal.time.Time_time.Time((_nsec : go.GoUInt64), (_sec + (59453308800i64 : go.GoInt64) : go.GoInt64), go._internal.time.Time_local.local) : go._internal.time.Time_time.Time);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1120"
        return (new go._internal.time.Time_time.Time((((-9223372036854775808i64 : go.GoUInt64) | ((_sec : go.GoUInt64) << (30i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) | (_nsec : go.GoUInt64) : go.GoUInt64), _mono, go._internal.time.Time_local.local) : go._internal.time.Time_time.Time);
    }
