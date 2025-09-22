package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_poollocal_static_extension.T_poolLocal_static_extension) @:using(go._internal.sync.Sync_t_poollocal_static_extension.T_poolLocal_static_extension) class T_poolLocal {
    @:embedded
    public var _poolLocalInternal : go._internal.sync.Sync_t_poollocalinternal.T_poolLocalInternal = ({} : go._internal.sync.Sync_t_poollocalinternal.T_poolLocalInternal);
    public var _pad : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(112, 112).__setNumber32__();
    public function new(?_poolLocalInternal:go._internal.sync.Sync_t_poollocalinternal.T_poolLocalInternal, ?_pad:go.GoArray<go.GoUInt8>) {
        if (_poolLocalInternal != null) this._poolLocalInternal = _poolLocalInternal;
        if (_pad != null) this._pad = _pad;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_poolLocalInternal", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_poollocalinternaldott_poollocalinternal.__type__godot_internaldotsyncdotSync_t_poollocalinternaldotT_poolLocalInternal }, optional : false }, { name : "_pad", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 112) }, optional : false }])));
    public function __copy__() {
        return new T_poolLocal(_poolLocalInternal, _pad);
    }
}
