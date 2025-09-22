package go._internal.math.bits;
function trailingZeros32(_x:go.GoUInt32):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L82"
        if (_x == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L83"
            return (32 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L86"
        return (go._internal.math.bits.Bits__debruijn32tab._deBruijn32tab[(((((_x & -_x : go.GoUInt32)) * (125613361u32 : go.GoUInt32) : go.GoUInt32) >> (27i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoInt);
    }
