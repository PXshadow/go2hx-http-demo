package go._internal.sync.atomic_;
function addUint64(_addr:go.Pointer<go.GoUInt64>, _delta:go.GoUInt64):go.GoUInt64 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _addr.value += _delta;
        go.Go.globalMutex.release();
        return value;
    }
