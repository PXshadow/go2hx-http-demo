package go._internal.math.bits;
function reverseBytes16(_x:go.GoUInt16):go.GoUInt16 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L277"
        return ((_x >> (8i64 : go.GoUInt64) : go.GoUInt16) | (_x << (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt16);
    }
