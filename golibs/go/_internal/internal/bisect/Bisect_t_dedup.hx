package go._internal.internal.bisect;
@:structInit @:using(go._internal.internal.bisect.Bisect_t_dedup_static_extension.T_dedup_static_extension) @:using(go._internal.internal.bisect.Bisect_t_dedup_static_extension.T_dedup_static_extension) class T_dedup {
    public var _recent : go.GoArray<go.GoArray<go.GoUInt64>> = new go.GoArray<go.GoArray<go.GoUInt64>>(128, 128, ...[for (i in 0 ... (128 > 128 ? 128 : 128 : go.GoInt).toBasic()) new go.GoArray<go.GoUInt64>(4, 4).__setNumber64__()]);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _m : go.GoMap<go.GoUInt64, Bool> = (null : go.GoMap<go.GoUInt64, Bool>);
    public function new(?_recent:go.GoArray<go.GoArray<go.GoUInt64>>, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_m:go.GoMap<go.GoUInt64, Bool>) {
        if (_recent != null) this._recent = _recent;
        if (_mu != null) this._mu = _mu;
        if (_m != null) this._m = _m;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_recent", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, 4) }, 128) }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_m", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }) }, optional : false }])));
    public function __copy__() {
        return new T_dedup(_recent, _mu, _m);
    }
}
