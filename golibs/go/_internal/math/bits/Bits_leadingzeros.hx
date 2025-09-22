package go._internal.math.bits;
function leadingZeros(_x:go.GoUInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L25"
        return ((32 : go.GoInt) - go._internal.math.bits.Bits_len.len(_x) : go.GoInt);
    }
