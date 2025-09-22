package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _get2(_b:go.Slice<go.GoUInt8>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L393"
        if (((_b.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L394"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L396"
        return ((_b[(0 : go.GoInt)] : go.GoInt) | ((_b[(1 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) : go.GoInt);
    }
