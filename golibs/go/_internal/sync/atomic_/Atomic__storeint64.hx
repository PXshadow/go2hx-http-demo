package go._internal.sync.atomic_;
function storeInt64(_addr:go.Pointer<go.GoInt64>, _val:go.GoInt64):Void {
        go.Go.globalMutex.acquire();
        _addr.value = _val;
        go.Go.globalMutex.release();
    }
