package go._internal.math.bits;
function reverseBytes64(_x:go.GoUInt64):go.GoUInt64 {
        {};
        _x = (((_x >> (8i64 : go.GoUInt64) : go.GoUInt64) & (71777214294589695i64 : go.GoUInt64) : go.GoUInt64) | ((_x & (71777214294589695i64 : go.GoUInt64) : go.GoUInt64) << (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        _x = (((_x >> (16i64 : go.GoUInt64) : go.GoUInt64) & (281470681808895i64 : go.GoUInt64) : go.GoUInt64) | ((_x & (281470681808895i64 : go.GoUInt64) : go.GoUInt64) << (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L296"
        return ((_x >> (32i64 : go.GoUInt64) : go.GoUInt64) | (_x << (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
    }
