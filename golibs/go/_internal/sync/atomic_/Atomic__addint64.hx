package go._internal.sync.atomic_;
function addInt64(_addr:go.Pointer<go.GoInt64>, _delta:go.GoInt64):go.GoInt64 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _addr.value += _delta;
        go.Go.globalMutex.release();
        return value;
    }
