package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _get4(_b:go.Slice<go.GoUInt8>):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L385"
        if (((_b.length) < (4 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L386"
            return (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L388"
        return ((((_b[(0 : go.GoInt)] : go.GoInt) | ((_b[(1 : go.GoInt)] : go.GoInt) << (8i64 : go.GoUInt64) : go.GoInt) : go.GoInt) | ((_b[(2 : go.GoInt)] : go.GoInt) << (16i64 : go.GoUInt64) : go.GoInt) : go.GoInt) | ((_b[(3 : go.GoInt)] : go.GoInt) << (24i64 : go.GoUInt64) : go.GoInt) : go.GoInt);
    }
