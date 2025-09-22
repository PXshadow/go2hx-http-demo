package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_once_static_extension.Once_static_extension) @:using(go._internal.sync.Sync_once_static_extension.Once_static_extension) class Once {
    public var _done : go.GoUInt32 = 0;
    public var _m : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public function new(?_done:go.GoUInt32, ?_m:go._internal.sync.Sync_mutex.Mutex) {
        if (_done != null) this._done = _done;
        if (_m != null) this._m = _m;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_done", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_m", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }])));
    public function __copy__() {
        return new Once(_done, _m);
    }
}
