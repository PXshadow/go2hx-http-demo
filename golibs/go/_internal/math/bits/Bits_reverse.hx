package go._internal.math.bits;
function reverse(_x:go.GoUInt):go.GoUInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L227"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L228"
            return (go._internal.math.bits.Bits_reverse32.reverse32((_x : go.GoUInt32)) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L230"
        return (go._internal.math.bits.Bits_reverse64.reverse64((_x : go.GoUInt64)) : go.GoUInt);
    }
