package go._internal.runtime.internal.sys;
function onesCount64(_x:go.GoUInt64):go.GoInt {
        {};
        _x = (((_x >> (1i64 : go.GoUInt64) : go.GoUInt64) & (6148914691236517205i64 : go.GoUInt64) : go.GoUInt64) + (_x & (6148914691236517205i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        _x = (((_x >> (2i64 : go.GoUInt64) : go.GoUInt64) & (3689348814741910323i64 : go.GoUInt64) : go.GoUInt64) + (_x & (3689348814741910323i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        _x = ((((_x >> (4i64 : go.GoUInt64) : go.GoUInt64) + _x : go.GoUInt64)) & (1085102592571150095i64 : go.GoUInt64) : go.GoUInt64);
        _x = (_x + ((_x >> (8i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _x = (_x + ((_x >> (16i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _x = (_x + ((_x >> (32i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L149"
        return ((_x : go.GoInt) & (127 : go.GoInt) : go.GoInt);
    }
