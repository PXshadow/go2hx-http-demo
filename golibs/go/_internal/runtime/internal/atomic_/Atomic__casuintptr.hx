package go._internal.runtime.internal.atomic_;
function casuintptr(_ptr:go.Pointer<go.GoUIntptr>, _old:go.GoUIntptr, _new_:go.GoUIntptr):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L268"
        if (_ptr.value == (_old)) {
            _ptr.value = _new_;
            //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L270"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L272"
        return false;
    }
