package go._internal.sync;
@:keep @:allow(go._internal.sync.Sync.Cond_asInterface) class Cond_static_extension {
    @:keep
    @:tdfield
    static public function broadcast( _c:go.Ref<go._internal.sync.Sync_cond.Cond>):Void {
        @:privateAccess #if target.threaded _c.cond.broadcast() #else null #end;
    }
    @:keep
    @:tdfield
    static public function signal( _c:go.Ref<go._internal.sync.Sync_cond.Cond>):Void {
        @:privateAccess #if target.threaded _c.cond.signal() #else null #end;
    }
    @:keep
    @:tdfield
    static public function wait_( _c:go.Ref<go._internal.sync.Sync_cond.Cond>):Void {
        _c.l.unlock();
        @:privateAccess #if target.threaded _c.cond.wait() #else null #end;
        _c.l.lock();
    }
}
