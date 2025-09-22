package go._internal.math.bits;
function leadingZeros8(_x:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L28"
        return ((8 : go.GoInt) - go._internal.math.bits.Bits_len8.len8(_x) : go.GoInt);
    }
