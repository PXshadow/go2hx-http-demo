package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
var _unitMap : go.GoMap<go.GoString, go.GoUInt64> = ({
        final x = new go.GoMap.GoStringMap<go.GoUInt64>();
        x.__defaultValue__ = () -> (0 : go.GoUInt64);
        x.set(("ns" : go.GoString), ((1i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64));
x.set(("us" : go.GoString), ((1000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64));
x.set(("µs" : go.GoString), ((1000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64));
x.set(("μs" : go.GoString), ((1000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64));
x.set(("ms" : go.GoString), ((1000000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64));
x.set(("s" : go.GoString), ((1000000000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64));
x.set(("m" : go.GoString), ((60000000000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64));
x.set(("h" : go.GoString), ((3600000000000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64));
        x;
    } : go.GoMap<go.GoString, go.GoUInt64>);
