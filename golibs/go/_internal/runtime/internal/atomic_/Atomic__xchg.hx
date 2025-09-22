package go._internal.runtime.internal.atomic_;
function xchg(_ptr:go.Pointer<go.GoUInt32>, _new_:go.GoUInt32):go.GoUInt32 {
        var _old = (_ptr.value : go.GoUInt32);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L112"
        return _old;
    }
