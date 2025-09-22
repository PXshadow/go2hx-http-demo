package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_waitgroup_static_extension.WaitGroup_static_extension) @:using(go._internal.sync.Sync_waitgroup_static_extension.WaitGroup_static_extension) class WaitGroup {
    public var _noCopy : go._internal.sync.Sync_t_nocopy.T_noCopy = ({} : go._internal.sync.Sync_t_nocopy.T_noCopy);
    public var _state : go._internal.sync.atomic_.Atomic__uint64.Uint64 = ({} : go._internal.sync.atomic_.Atomic__uint64.Uint64);
    public var _sema : go.GoUInt32 = 0;
    @:local
    var counter : go.GoUInt = 0;
    @:local
    var mutex = #if target.threaded new sys.thread.Mutex() #else null #end;
    public function new(?_noCopy:go._internal.sync.Sync_t_nocopy.T_noCopy, ?_state:go._internal.sync.atomic_.Atomic__uint64.Uint64, ?_sema:go.GoUInt32, ?counter:go.GoUInt, ?mutex) {
        if (_noCopy != null) this._noCopy = _noCopy;
        if (_state != null) this._state = _state;
        if (_sema != null) this._sema = _sema;
        if (counter != null) this.counter = counter;
        if (mutex != null) this.mutex = mutex;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_noCopy", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_nocopydott_nocopy.__type__godot_internaldotsyncdotSync_t_nocopydotT_noCopy }, optional : false }, { name : "_state", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__uint64dotuint64.__type__godot_internaldotsyncdotatomic_dotAtomic__uint64dotUint64 }, optional : false }, { name : "_sema", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new WaitGroup(_noCopy, _state, _sema, counter, mutex);
    }
}
