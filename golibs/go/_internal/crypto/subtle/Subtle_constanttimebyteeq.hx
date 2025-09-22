package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function constantTimeByteEq(_x:go.GoUInt8, _y:go.GoUInt8):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L33"
        return ((((((_x ^ _y : go.GoUInt8) : go.GoUInt32) - (1u32 : go.GoUInt32) : go.GoUInt32)) >> (31i64 : go.GoUInt64) : go.GoUInt32) : go.GoInt);
    }
