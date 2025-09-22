package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function constantTimeSelect(_v:go.GoInt, _x:go.GoInt, _y:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/constant_time.go#L29"
        return (((-1 ^ (_v - (1 : go.GoInt) : go.GoInt)) & _x : go.GoInt) | (((_v - (1 : go.GoInt) : go.GoInt)) & _y : go.GoInt) : go.GoInt);
    }
