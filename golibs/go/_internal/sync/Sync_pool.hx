package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_pool_static_extension.Pool_static_extension) @:using(go._internal.sync.Sync_pool_static_extension.Pool_static_extension) class Pool {
    public var _noCopy : go._internal.sync.Sync_t_nocopy.T_noCopy = ({} : go._internal.sync.Sync_t_nocopy.T_noCopy);
    public var _local : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public var _localSize : go.GoUIntptr = new go.GoUIntptr(0);
    public var _victim : go._internal.unsafe.Unsafe.UnsafePointer = @:default_value_kind null;
    public var _victimSize : go.GoUIntptr = new go.GoUIntptr(0);
    public var new_ : () -> go.AnyInterface = null;
    @:local
    var pool = #if target.threaded new sys.thread.Deque<go.AnyInterface>() #else new Array<go.AnyInterface>() #end;
    public function new(?_noCopy:go._internal.sync.Sync_t_nocopy.T_noCopy, ?_local:go._internal.unsafe.Unsafe.UnsafePointer, ?_localSize:go.GoUIntptr, ?_victim:go._internal.unsafe.Unsafe.UnsafePointer, ?_victimSize:go.GoUIntptr, ?new_:() -> go.AnyInterface, ?pool) {
        if (_noCopy != null) this._noCopy = _noCopy;
        if (_local != null) this._local = _local;
        if (_localSize != null) this._localSize = _localSize;
        if (_victim != null) this._victim = _victim;
        if (_victimSize != null) this._victimSize = _victimSize;
        if (new_ != null) this.new_ = new_;
        if (pool != null) this.pool = pool;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_noCopy", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_nocopydott_nocopy.__type__godot_internaldotsyncdotSync_t_nocopydotT_noCopy }, optional : false }, { name : "_local", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }, { name : "_localSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "_victim", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(unsafepointer_kind) }, optional : false }, { name : "_victimSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uintptr_kind) }, optional : false }, { name : "new_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [go._internal.internal.reflect.GoType.interfaceType(true, [])] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new Pool(_noCopy, _local, _localSize, _victim, _victimSize, new_, pool);
    }
}
