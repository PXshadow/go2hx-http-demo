package go._internal.runtime.internal.sys;
function leadingZeros8(_x:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L156"
        return ((8 : go.GoInt) - go._internal.runtime.internal.sys.Sys_len8.len8(_x) : go.GoInt);
    }
