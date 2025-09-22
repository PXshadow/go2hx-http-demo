package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_map__static_extension.Map__static_extension) @:using(go._internal.sync.Sync_map__static_extension.Map__static_extension) class Map_ {
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _read : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.sync.Sync_t_readonly.T_readOnly> = ({} : go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.sync.Sync_t_readonly.T_readOnly>);
    public var _dirty : go.GoMap<go.AnyInterface, go.Ref<go._internal.sync.Sync_t_entry.T_entry>> = (null : go.GoMap<go.AnyInterface, go.Ref<go._internal.sync.Sync_t_entry.T_entry>>);
    public var _misses : go.GoInt = 0;
    @:local
    var map = {
        final m = new go.GoMap.GoAnyInterfaceMap<go.AnyInterface>();
        m.__defaultValue__ = () -> null;
        m;
    };
    public function new(?_mu:go._internal.sync.Sync_mutex.Mutex, ?_read:go._internal.sync.atomic_.Atomic__pointer_.Pointer_<go._internal.sync.Sync_t_readonly.T_readOnly>, ?_dirty:go.GoMap<go.AnyInterface, go.Ref<go._internal.sync.Sync_t_entry.T_entry>>, ?_misses:go.GoInt, ?map) {
        if (_mu != null) this._mu = _mu;
        if (_read != null) this._read = _read;
        if (_dirty != null) this._dirty = _dirty;
        if (_misses != null) this._misses = _misses;
        if (map != null) this.map = map;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_read", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__pointer_dotpointer_.__type__godot_internaldotsyncdotatomic_dotAtomic__pointer_dotPointer_ }, optional : false }, { name : "_dirty", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_entrydott_entry.__type__godot_internaldotsyncdotSync_t_entrydotT_entry }) }) }, optional : false }, { name : "_misses", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new Map_(_mu, _read, _dirty, _misses, map);
    }
}
