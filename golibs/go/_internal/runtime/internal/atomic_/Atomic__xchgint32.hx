package go._internal.runtime.internal.atomic_;
function xchgint32(_ptr:go.Pointer<go.GoInt32>, _new_:go.GoInt32):go.GoInt32 {
        var _old = (_ptr.value : go.GoInt32);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L128"
        return _old;
    }
