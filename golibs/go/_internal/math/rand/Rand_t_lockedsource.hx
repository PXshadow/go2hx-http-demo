package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:structInit @:using(go._internal.math.rand.Rand_t_lockedsource_static_extension.T_lockedSource_static_extension) @:using(go._internal.math.rand.Rand_t_lockedsource_static_extension.T_lockedSource_static_extension) class T_lockedSource {
    public var _lk : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _s : go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource> = (null : go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource>);
    public function new(?_lk:go._internal.sync.Sync_mutex.Mutex, ?_s:go.Ref<go._internal.math.rand.Rand_t_rngsource.T_rngSource>) {
        if (_lk != null) this._lk = _lk;
        if (_s != null) this._s = _s;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_lk", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotranddotrand_t_rngsourcedott_rngsource.__type__godot_internaldotmathdotranddotRand_t_rngsourcedotT_rngSource }) }, optional : false }])));
    public function __copy__() {
        return new T_lockedSource(_lk, _s);
    }
}
