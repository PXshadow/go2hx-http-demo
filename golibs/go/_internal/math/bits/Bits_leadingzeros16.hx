package go._internal.math.bits;
function leadingZeros16(_x:go.GoUInt16):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L31"
        return ((16 : go.GoInt) - go._internal.math.bits.Bits_len16.len16(_x) : go.GoInt);
    }
