package go._internal.math.bits;
function len(_x:go.GoUInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L303"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L304"
            return go._internal.math.bits.Bits_len32.len32((_x : go.GoUInt32));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L306"
        return go._internal.math.bits.Bits_len64.len64((_x : go.GoUInt64));
    }
