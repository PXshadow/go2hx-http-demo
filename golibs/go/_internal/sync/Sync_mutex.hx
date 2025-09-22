package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_mutex_static_extension.Mutex_static_extension) @:using(go._internal.sync.Sync_mutex_static_extension.Mutex_static_extension) class Mutex {
    public var _state : go.GoInt32 = 0;
    public var _sema : go.GoUInt32 = 0;
    @:local
    var mutex = #if target.threaded new sys.thread.Semaphore(1) #else null #end;
    public function new(?_state:go.GoInt32, ?_sema:go.GoUInt32, ?mutex) {
        if (_state != null) this._state = _state;
        if (_sema != null) this._sema = _sema;
        if (mutex != null) this.mutex = mutex;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_state", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false }, { name : "_sema", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new Mutex(_state, _sema, mutex);
    }
}
