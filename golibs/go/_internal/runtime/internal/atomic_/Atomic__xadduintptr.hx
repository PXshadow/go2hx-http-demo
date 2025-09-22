package go._internal.runtime.internal.atomic_;
function xadduintptr(_ptr:go.Pointer<go.GoUIntptr>, _delta:go.GoUIntptr):go.GoUIntptr {
        var _new_ = (_ptr.value + _delta : go.GoUIntptr);
        _ptr.value = _new_;
        //"file:///C:/Users/conta/.go/go1.21.3/src/runtime/internal/atomic/atomic_wasm.go#L104"
        return _new_;
    }
