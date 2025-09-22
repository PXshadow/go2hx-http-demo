package go._internal.internal.singleflight;
@:structInit @:using(go._internal.internal.singleflight.Singleflight_group_static_extension.Group_static_extension) @:using(go._internal.internal.singleflight.Singleflight_group_static_extension.Group_static_extension) class Group {
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _m : go.GoMap<go.GoString, go.Ref<go._internal.internal.singleflight.Singleflight_t_call.T_call>> = (null : go.GoMap<go.GoString, go.Ref<go._internal.internal.singleflight.Singleflight_t_call.T_call>>);
    public function new(?_mu:go._internal.sync.Sync_mutex.Mutex, ?_m:go.GoMap<go.GoString, go.Ref<go._internal.internal.singleflight.Singleflight_t_call.T_call>>) {
        if (_mu != null) this._mu = _mu;
        if (_m != null) this._m = _m;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_m", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotsingleflightdotsingleflight_t_calldott_call.__type__godot_internaldotinternaldotsingleflightdotSingleflight_t_calldotT_call }) }) }, optional : false }])));
    public function __copy__() {
        return new Group(_mu, _m);
    }
}
