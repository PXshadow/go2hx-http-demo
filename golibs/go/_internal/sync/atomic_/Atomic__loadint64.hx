package go._internal.sync.atomic_;
function loadInt64(_addr:go.Pointer<go.GoInt64>):go.GoInt64 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _addr.value;
        go.Go.globalMutex.release();
        return value;
    }
