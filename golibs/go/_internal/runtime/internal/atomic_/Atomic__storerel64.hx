package go._internal.runtime.internal.atomic_;
function storeRel64(_ptr:go.Pointer<go.GoUInt64>, _val:go.GoUInt64):Void {
        _ptr.value = _val;
    }
