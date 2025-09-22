package go._internal.runtime.internal.atomic_;
function xadd(_ptr:go.Pointer<go.GoUInt32>, _delta:go.GoInt32):go.GoUInt32 {
        var _new_ = (_ptr.value + (_delta : go.GoUInt32) : go.GoUInt32);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L88"
        return _new_;
    }
