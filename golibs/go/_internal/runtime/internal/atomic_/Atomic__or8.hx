package go._internal.runtime.internal.atomic_;
function or8(_ptr:go.Pointer<go.GoUInt8>, _val:go.GoUInt8):Void {
        _ptr.value = (_ptr.value | _val : go.GoUInt8);
    }
