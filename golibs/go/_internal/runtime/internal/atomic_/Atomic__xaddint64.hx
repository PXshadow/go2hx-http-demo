package go._internal.runtime.internal.atomic_;
function xaddint64(_ptr:go.Pointer<go.GoInt64>, _delta:go.GoInt64):go.GoInt64 {
        var _new_ = (_ptr.value + _delta : go.GoInt64);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L340"
        return _new_;
    }
