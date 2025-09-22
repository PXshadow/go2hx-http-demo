package go._internal.runtime.internal.sys;
function len64(_x:go.GoUInt64):go.GoInt {
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L100"
        if ((_x >= (4294967296i64 : go.GoUInt64) : Bool)) {
            _x = (_x >> ((32i64 : go.GoUInt64)) : go.GoUInt64);
            _n = (32 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L104"
        if ((_x >= (65536i64 : go.GoUInt64) : Bool)) {
            _x = (_x >> ((16i64 : go.GoUInt64)) : go.GoUInt64);
            _n = (_n + ((16 : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L108"
        if ((_x >= (256i64 : go.GoUInt64) : Bool)) {
            _x = (_x >> ((8i64 : go.GoUInt64)) : go.GoUInt64);
            _n = (_n + ((8 : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/sys/intrinsics.go#L112"
        return _n = (_n + ((go.Go.str(0,
1,
2,
2,
3,
3,
3,
3,
4,
4,
4,
4,
4,
4,
4,
4,
5,
5,
5,
5,
5,
5,
5,
5,
5,
5,
5,
5,
5,
5,
5,
5,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
6,
"\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x07\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08\x08") : go.GoString)[(_x : go.GoInt)] : go.GoInt) : go.GoInt);
    }
