package go._internal.runtime.internal.atomic_;
function casint64(_ptr:go.Pointer<go.GoInt64>, _old:go.GoInt64, _new_:go.GoInt64):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L238"
        if (_ptr.value == (_old)) {
            _ptr.value = _new_;
            //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L240"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L242"
        return false;
    }
