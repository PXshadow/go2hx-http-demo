package go._internal.sync.atomic_;
function loadUint64(_addr:go.Pointer<go.GoUInt64>):go.GoUInt64 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _addr.value;
        go.Go.globalMutex.release();
        return value;
    }
