package go._internal.runtime.internal.atomic_;
function and(_ptr:go.Pointer<go.GoUInt32>, _val:go.GoUInt32):Void {
        _ptr.value = (_ptr.value & _val : go.GoUInt32);
    }
