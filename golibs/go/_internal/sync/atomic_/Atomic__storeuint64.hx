package go._internal.sync.atomic_;
function storeUint64(_addr:go.Pointer<go.GoUInt64>, _val:go.GoUInt64):Void {
        go.Go.globalMutex.acquire();
        _addr.value = _val;
        go.Go.globalMutex.release();
    }
