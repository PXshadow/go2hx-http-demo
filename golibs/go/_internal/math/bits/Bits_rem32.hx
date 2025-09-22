package go._internal.math.bits;
function rem32(_hi:go.GoUInt32, _lo:go.GoUInt32, _y:go.GoUInt32):go.GoUInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/bits/bits.go#L584"
        return ((((((_hi : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64) | (_lo : go.GoUInt64) : go.GoUInt64)) % (_y : go.GoUInt64) : go.GoUInt64) : go.GoUInt32);
    }
