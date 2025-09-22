package go._internal.runtime.internal.atomic_;
function xadd64(_ptr:go.Pointer<go.GoUInt64>, _delta:go.GoInt64):go.GoUInt64 {
        var _new_ = (_ptr.value + (_delta : go.GoUInt64) : go.GoUInt64);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L96"
        return _new_;
    }
