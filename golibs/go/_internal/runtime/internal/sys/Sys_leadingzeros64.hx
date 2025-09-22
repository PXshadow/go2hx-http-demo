package go._internal.runtime.internal.sys;
function leadingZeros64(_x:go.GoUInt64):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L153"
        return ((64 : go.GoInt) - go._internal.runtime.internal.sys.Sys_len64.len64(_x) : go.GoInt);
    }
