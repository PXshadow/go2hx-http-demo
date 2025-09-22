package go._internal.runtime.internal.sys;
function bswap32(_x:go.GoUInt32):go.GoUInt32 {
        var _c8 = ((16711935u32 : go.GoUInt32) : go.GoUInt32);
        var _a = ((_x >> (8i64 : go.GoUInt64) : go.GoUInt32) & _c8 : go.GoUInt32);
        var _b = (((_x & _c8 : go.GoUInt32)) << (8i64 : go.GoUInt64) : go.GoUInt32);
        _x = (_a | _b : go.GoUInt32);
        var _c16 = ((65535u32 : go.GoUInt32) : go.GoUInt32);
        _a = ((_x >> (16i64 : go.GoUInt64) : go.GoUInt32) & _c16 : go.GoUInt32);
        _b = (((_x & _c16 : go.GoUInt32)) << (16i64 : go.GoUInt64) : go.GoUInt32);
        _x = (_a | _b : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L192"
        return _x;
    }
