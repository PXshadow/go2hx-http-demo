package go._internal.runtime.internal.atomic_;
function casp1(_ptr:go.Pointer<go._internal.unsafe.Unsafe.UnsafePointer>, _old:go._internal.unsafe.Unsafe.UnsafePointer, _new_:go._internal.unsafe.Unsafe.UnsafePointer):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L258"
        if (_ptr.value == (_old)) {
            _ptr.value = _new_;
            //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L260"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L262"
        return false;
    }
