package go._internal.math.bits;
function trailingZeros16(_x:go.GoUInt16):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L73"
        if (_x == ((0 : go.GoUInt16))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L74"
            return (16 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L77"
        return (go._internal.math.bits.Bits__debruijn32tab._deBruijn32tab[(((((_x & -_x : go.GoUInt16) : go.GoUInt32) * (125613361u32 : go.GoUInt32) : go.GoUInt32) >> (27i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt)] : go.GoInt);
    }
