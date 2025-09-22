package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function _aligned(_dst:go.Pointer<go.GoUInt8>, _x:go.Pointer<go.GoUInt8>, _y:go.Pointer<go.GoUInt8>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L43"
        return (((((new go.GoUIntptr((new go.AnyInterface(_dst, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer)) : go.GoUIntptr) | (new go.GoUIntptr((new go.AnyInterface(_x, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer)) : go.GoUIntptr) : go.GoUIntptr) | (new go.GoUIntptr((new go.AnyInterface(_y, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer)) : go.GoUIntptr) : go.GoUIntptr)) & (new go.GoUIntptr(3) : go.GoUIntptr) : go.GoUIntptr) == ((new go.GoUIntptr(0) : go.GoUIntptr));
    }
