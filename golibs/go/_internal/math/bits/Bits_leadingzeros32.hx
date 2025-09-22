package go._internal.math.bits;
function leadingZeros32(_x:go.GoUInt32):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L34"
        return ((32 : go.GoInt) - go._internal.math.bits.Bits_len32.len32(_x) : go.GoInt);
    }
