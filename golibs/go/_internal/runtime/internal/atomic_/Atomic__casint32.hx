package go._internal.runtime.internal.atomic_;
function casint32(_ptr:go.Pointer<go.GoInt32>, _old:go.GoInt32, _new_:go.GoInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L228"
        if (_ptr.value == (_old)) {
            _ptr.value = _new_;
            //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L230"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L232"
        return false;
    }
