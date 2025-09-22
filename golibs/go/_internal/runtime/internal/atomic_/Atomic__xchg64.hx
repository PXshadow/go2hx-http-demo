package go._internal.runtime.internal.atomic_;
function xchg64(_ptr:go.Pointer<go.GoUInt64>, _new_:go.GoUInt64):go.GoUInt64 {
        var _old = (_ptr.value : go.GoUInt64);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L120"
        return _old;
    }
