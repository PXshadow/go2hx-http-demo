package go._internal.math.bits;
function trailingZeros(_x:go.GoUInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L60"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L61"
            return go._internal.math.bits.Bits_trailingzeros32.trailingZeros32((_x : go.GoUInt32));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L63"
        return go._internal.math.bits.Bits_trailingzeros64.trailingZeros64((_x : go.GoUInt64));
    }
