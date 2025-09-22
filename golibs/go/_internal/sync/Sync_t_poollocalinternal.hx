package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_poollocalinternal_static_extension.T_poolLocalInternal_static_extension) @:using(go._internal.sync.Sync_t_poollocalinternal_static_extension.T_poolLocalInternal_static_extension) class T_poolLocalInternal {
    public var _private : go.AnyInterface = (null : go.AnyInterface);
    public var _shared : go._internal.sync.Sync_t_poolchain.T_poolChain = ({} : go._internal.sync.Sync_t_poolchain.T_poolChain);
    public function new(?_private:go.AnyInterface, ?_shared:go._internal.sync.Sync_t_poolchain.T_poolChain) {
        if (_private != null) this._private = _private;
        if (_shared != null) this._shared = _shared;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_private", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "_shared", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_poolchaindott_poolchain.__type__godot_internaldotsyncdotSync_t_poolchaindotT_poolChain }, optional : false }])));
    public function __copy__() {
        return new T_poolLocalInternal(_private, _shared);
    }
}
