package go._internal.sync;
@:keep @:allow(go._internal.sync.Sync.WaitGroup_asInterface) class WaitGroup_static_extension {
    @:keep
    @:tdfield
    static public function wait_( _wg:go.Ref<go._internal.sync.Sync_waitgroup.WaitGroup>):Void {
        #if target.threaded {
            while (true) {
                if (@:privateAccess !_wg.mutex.tryAcquire()) {
                    go._internal.internal.Async.tick();
                    std.Sys.sleep(0.001);
                    continue;
                };
                if (@:privateAccess _wg.counter <= 0) {
                    @:privateAccess _wg.mutex.release();
                    break;
                };
                @:privateAccess _wg.mutex.release();
                go._internal.internal.Async.tick();
                std.Sys.sleep(0.001);
            };
        } #else null #end;
    }
    @:keep
    @:tdfield
    static public function done( _wg:go.Ref<go._internal.sync.Sync_waitgroup.WaitGroup>):Void {
        #if target.threaded {
            @:privateAccess _wg.mutex.acquire();
            @:privateAccess _wg.counter--;
            if (@:privateAccess _wg.counter < 0) {
                @:privateAccess _wg.mutex.release();
                throw "sync: negative WaitGroup counter";
            };
            @:privateAccess _wg.mutex.release();
        } #else null #end;
    }
    @:keep
    @:tdfield
    static public function add( _wg:go.Ref<go._internal.sync.Sync_waitgroup.WaitGroup>, _delta:go.GoInt):Void {
        #if target.threaded {
            @:privateAccess _wg.mutex.acquire();
            @:privateAccess _wg.counter += _delta;
            @:privateAccess _wg.mutex.release();
        } #else null #end;
    }
}
