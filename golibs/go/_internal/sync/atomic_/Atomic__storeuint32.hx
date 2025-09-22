package go._internal.sync.atomic_;
function storeUint32(_addr:go.Pointer<go.GoUInt32>, _val:go.GoUInt32):Void {
        go.Go.globalMutex.acquire();
        _addr.value = _val;
        go.Go.globalMutex.release();
    }
