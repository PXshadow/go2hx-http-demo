package go._internal.sync;
function newCond(_l:go._internal.sync.Sync_locker.Locker):go.Ref<go._internal.sync.Sync_cond.Cond> {
        return { l : _l };
    }
