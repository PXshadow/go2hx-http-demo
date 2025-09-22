package go._internal.runtime.internal.sys;
function trailingZeros64(_x:go.GoUInt64):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L54"
        if (_x == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L55"
            return (64 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L68"
        return (go._internal.runtime.internal.sys.Sys__debruijn64tab._deBruijn64tab[(((((_x & -_x : go.GoUInt64)) * (285870213051353865i64 : go.GoUInt64) : go.GoUInt64) >> (58i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)] : go.GoInt);
    }
