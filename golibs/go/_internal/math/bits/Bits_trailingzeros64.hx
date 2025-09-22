package go._internal.math.bits;
function trailingZeros64(_x:go.GoUInt64):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L91"
        if (_x == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L92"
            return (64 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L105"
        return (go._internal.math.bits.Bits__debruijn64tab._deBruijn64tab[(((((_x & -_x : go.GoUInt64)) * (285870213051353865i64 : go.GoUInt64) : go.GoUInt64) >> (58i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt)] : go.GoInt);
    }
