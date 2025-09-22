package go._internal.sync.atomic_;
function addUint32(_addr:go.Pointer<go.GoUInt32>, _delta:go.GoUInt32):go.GoUInt32 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _addr.value += _delta;
        go.Go.globalMutex.release();
        return value;
    }
