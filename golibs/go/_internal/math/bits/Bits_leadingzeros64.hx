package go._internal.math.bits;
function leadingZeros64(_x:go.GoUInt64):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L37"
        return ((64 : go.GoInt) - go._internal.math.bits.Bits_len64.len64(_x) : go.GoInt);
    }
