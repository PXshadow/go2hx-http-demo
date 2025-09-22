package go._internal.math.bits;
function reverseBytes32(_x:go.GoUInt32):go.GoUInt32 {
        {};
        _x = (((_x >> (8i64 : go.GoUInt64) : go.GoUInt32) & (16711935u32 : go.GoUInt32) : go.GoUInt32) | ((_x & (16711935u32 : go.GoUInt32) : go.GoUInt32) << (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L286"
        return ((_x >> (16i64 : go.GoUInt64) : go.GoUInt32) | (_x << (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt32);
    }
