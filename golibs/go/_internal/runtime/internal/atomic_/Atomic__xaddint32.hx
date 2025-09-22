package go._internal.runtime.internal.atomic_;
function xaddint32(_ptr:go.Pointer<go.GoInt32>, _delta:go.GoInt32):go.GoInt32 {
        var _new_ = (_ptr.value + _delta : go.GoInt32);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L332"
        return _new_;
    }
