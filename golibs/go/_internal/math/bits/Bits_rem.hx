package go._internal.math.bits;
function rem(_hi:go.GoUInt, _lo:go.GoUInt, _y:go.GoUInt):go.GoUInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L574"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L575"
            return (go._internal.math.bits.Bits_rem32.rem32((_hi : go.GoUInt32), (_lo : go.GoUInt32), (_y : go.GoUInt32)) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L577"
        return (go._internal.math.bits.Bits_rem64.rem64((_hi : go.GoUInt64), (_lo : go.GoUInt64), (_y : go.GoUInt64)) : go.GoUInt);
    }
