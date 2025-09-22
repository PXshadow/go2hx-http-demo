package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function constantTimeEq(_x:go.GoInt32, _y:go.GoInt32):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L38"
        return (((((((_x ^ _y : go.GoInt32) : go.GoUInt32) : go.GoUInt64) - (1i64 : go.GoUInt64) : go.GoUInt64)) >> (63i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt);
    }
