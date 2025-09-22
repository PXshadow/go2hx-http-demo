package go._internal.runtime.internal.atomic_;
function xchgint64(_ptr:go.Pointer<go.GoInt64>, _new_:go.GoInt64):go.GoInt64 {
        var _old = (_ptr.value : go.GoInt64);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L136"
        return _old;
    }
