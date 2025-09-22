package go._internal.crypto.subtle;
import go._internal.unsafe.Unsafe;
function _words(_x:go.Slice<go.GoUInt8>):go.Slice<go.GoUIntptr> {
        var _n = ((new go.GoUIntptr((_x.length)) : go.GoUIntptr) / (new go.GoUIntptr(4) : go.GoUIntptr) : go.GoUIntptr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L50"
        if (_n == ((new go.GoUIntptr(0) : go.GoUIntptr))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L53"
            return (null : go.Slice<go.GoUIntptr>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/subtle/xor_generic.go#L55"
        return go._internal.unsafe.Unsafe_slice.slice(((new go.AnyInterface(go.Go.pointer(_x[(0 : go.GoInt)]), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(unsafepointer_kind))) : go._internal.unsafe.Unsafe.UnsafePointer).__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Pointer<go.GoUIntptr>), _n);
    }
