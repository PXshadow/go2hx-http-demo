package go._internal.math.bits;
function reverse64(_x:go.GoUInt64):go.GoUInt64 {
        {};
        _x = (((_x >> (1i64 : go.GoUInt64) : go.GoUInt64) & (6148914691236517205i64 : go.GoUInt64) : go.GoUInt64) | ((_x & (6148914691236517205i64 : go.GoUInt64) : go.GoUInt64) << (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        _x = (((_x >> (2i64 : go.GoUInt64) : go.GoUInt64) & (3689348814741910323i64 : go.GoUInt64) : go.GoUInt64) | ((_x & (3689348814741910323i64 : go.GoUInt64) : go.GoUInt64) << (2i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        _x = (((_x >> (4i64 : go.GoUInt64) : go.GoUInt64) & (1085102592571150095i64 : go.GoUInt64) : go.GoUInt64) | ((_x & (1085102592571150095i64 : go.GoUInt64) : go.GoUInt64) << (4i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L258"
        return go._internal.math.bits.Bits_reversebytes64.reverseBytes64(_x);
    }
