package go._internal.io;
import go._internal.errors.Errors;
@:structInit @:using(go._internal.io.Io_t_onceerror_static_extension.T_onceError_static_extension) @:using(go._internal.io.Io_t_onceerror_static_extension.T_onceError_static_extension) class T_onceError {
    @:embedded
    public var mutex : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _err : go.Error = (null : go.Error);
    public function new(?mutex:go._internal.sync.Sync_mutex.Mutex, ?_err:go.Error) {
        if (mutex != null) this.mutex = mutex;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "mutex", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public var lock(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_lock():() -> Void return @:check32 this.mutex.lock;
    public var tryLock(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_tryLock():() -> Bool return @:check32 this.mutex.tryLock;
    public var unlock(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_unlock():() -> Void return @:check32 this.mutex.unlock;
    public var _lockSlow(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__lockSlow():() -> Void return @:check32 this.mutex._lockSlow;
    public var _unlockSlow(get, never) : go.GoInt32 -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__unlockSlow():go.GoInt32 -> Void return @:check32 this.mutex._unlockSlow;
    public function __copy__() {
        return new T_onceError(mutex, _err);
    }
}
