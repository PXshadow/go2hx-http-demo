package go._internal.math.bits;
function rotateLeft(_x:go.GoUInt, _k:go.GoInt):go.GoUInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L177"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L178"
            return (go._internal.math.bits.Bits_rotateleft32.rotateLeft32((_x : go.GoUInt32), _k) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L180"
        return (go._internal.math.bits.Bits_rotateleft64.rotateLeft64((_x : go.GoUInt64), _k) : go.GoUInt);
    }
