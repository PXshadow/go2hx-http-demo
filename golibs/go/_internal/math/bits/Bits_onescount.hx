package go._internal.math.bits;
function onesCount(_x:go.GoUInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L118"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L119"
            return go._internal.math.bits.Bits_onescount32.onesCount32((_x : go.GoUInt32));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L121"
        return go._internal.math.bits.Bits_onescount64.onesCount64((_x : go.GoUInt64));
    }
