package go._internal.runtime.internal.atomic_;
function cas(_ptr:go.Pointer<go.GoUInt32>, _old:go.GoUInt32, _new_:go.GoUInt32):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L248"
        if (_ptr.value == (_old)) {
            _ptr.value = _new_;
            //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L250"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L252"
        return false;
    }
