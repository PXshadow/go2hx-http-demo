package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function constantTimeLessOrEq(_x:go.GoInt, _y:go.GoInt):go.GoInt {
        var _x32 = (_x : go.GoInt32);
        var _y32 = (_y : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L61"
        return (((((((_x32 - _y32 : go.GoInt32) - (1 : go.GoInt32) : go.GoInt32)) >> (31i64 : go.GoUInt64) : go.GoInt32)) & (1 : go.GoInt32) : go.GoInt32) : go.GoInt);
    }
