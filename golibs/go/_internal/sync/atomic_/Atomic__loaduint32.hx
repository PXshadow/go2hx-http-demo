package go._internal.sync.atomic_;
function loadUint32(_addr:go.Pointer<go.GoUInt32>):go.GoUInt32 {
        go.Go.globalMutex.acquire();
        final value = @:privateAccess _addr.value;
        go.Go.globalMutex.release();
        return value;
    }
