package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function kindOff(_ptrSize:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L28"
        return (((2 : go.GoInt) * _ptrSize : go.GoInt) + (7 : go.GoInt) : go.GoInt);
    }
