package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function commonSize(_ptrSize:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/compiletype.go#L15"
        return ((((4 : go.GoInt) * _ptrSize : go.GoInt) + (8 : go.GoInt) : go.GoInt) + (8 : go.GoInt) : go.GoInt);
    }
