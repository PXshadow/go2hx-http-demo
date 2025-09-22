package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
function _addChecked(_p:go._internal.unsafe.Unsafe.UnsafePointer, _x:go.GoUIntptr, _whySafe:go.GoString):go._internal.unsafe.Unsafe.UnsafePointer {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/abi/type.go#L227"
        return (new go.AnyInterface(((new go.GoUIntptr(_p) : go.GoUIntptr) + _x : go.GoUIntptr), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer);
    }
