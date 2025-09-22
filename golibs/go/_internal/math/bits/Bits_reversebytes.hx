package go._internal.math.bits;
function reverseBytes(_x:go.GoUInt):go.GoUInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L267"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L268"
            return (go._internal.math.bits.Bits_reversebytes32.reverseBytes32((_x : go.GoUInt32)) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L270"
        return (go._internal.math.bits.Bits_reversebytes64.reverseBytes64((_x : go.GoUInt64)) : go.GoUInt);
    }
