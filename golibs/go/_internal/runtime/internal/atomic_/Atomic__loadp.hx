package go._internal.runtime.internal.atomic_;
function loadp(_ptr:go._internal.unsafe.Unsafe.UnsafePointer):go._internal.unsafe.Unsafe.UnsafePointer {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L50"
        return (_ptr.__convert__(go._internal.internal.reflect.GoType.invalidType) : go.Pointer<go._internal.unsafe.Unsafe.UnsafePointer>).value;
    }
