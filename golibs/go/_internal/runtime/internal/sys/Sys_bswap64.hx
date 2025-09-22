package go._internal.runtime.internal.sys;
function bswap64(_x:go.GoUInt64):go.GoUInt64 {
        var _c8 = ((71777214294589695i64 : go.GoUInt64) : go.GoUInt64);
        var _a = ((_x >> (8i64 : go.GoUInt64) : go.GoUInt64) & _c8 : go.GoUInt64);
        var _b = (((_x & _c8 : go.GoUInt64)) << (8i64 : go.GoUInt64) : go.GoUInt64);
        _x = (_a | _b : go.GoUInt64);
        var _c16 = ((281470681808895i64 : go.GoUInt64) : go.GoUInt64);
        _a = ((_x >> (16i64 : go.GoUInt64) : go.GoUInt64) & _c16 : go.GoUInt64);
        _b = (((_x & _c16 : go.GoUInt64)) << (16i64 : go.GoUInt64) : go.GoUInt64);
        _x = (_a | _b : go.GoUInt64);
        var _c32 = ((4294967295i64 : go.GoUInt64) : go.GoUInt64);
        _a = ((_x >> (32i64 : go.GoUInt64) : go.GoUInt64) & _c32 : go.GoUInt64);
        _b = (((_x & _c32 : go.GoUInt64)) << (32i64 : go.GoUInt64) : go.GoUInt64);
        _x = (_a | _b : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L178"
        return _x;
    }
