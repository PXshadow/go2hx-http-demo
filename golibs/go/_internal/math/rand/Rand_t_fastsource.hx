package go._internal.math.rand;
import go._internal.internal.godebug.Godebug;
import go._internal.math.Math;
@:structInit @:using(go._internal.math.rand.Rand_t_fastsource_static_extension.T_fastSource_static_extension) @:using(go._internal.math.rand.Rand_t_fastsource_static_extension.T_fastSource_static_extension) class T_fastSource {
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public function new(?_mu:go._internal.sync.Sync_mutex.Mutex) {
        if (_mu != null) this._mu = _mu;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }])));
    public function __copy__() {
        return new T_fastSource(_mu);
    }
}
