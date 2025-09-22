package go._internal.runtime.internal.atomic_;
function xchguintptr(_ptr:go.Pointer<go.GoUIntptr>, _new_:go.GoUIntptr):go.GoUIntptr {
        var _old = (_ptr.value : go.GoUIntptr);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L144"
        return _old;
    }
