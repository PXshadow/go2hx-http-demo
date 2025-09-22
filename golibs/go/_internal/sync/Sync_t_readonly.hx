package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_readonly_static_extension.T_readOnly_static_extension) @:using(go._internal.sync.Sync_t_readonly_static_extension.T_readOnly_static_extension) class T_readOnly {
    public var _m : go.GoMap<go.AnyInterface, go.Ref<go._internal.sync.Sync_t_entry.T_entry>> = (null : go.GoMap<go.AnyInterface, go.Ref<go._internal.sync.Sync_t_entry.T_entry>>);
    public var _amended : Bool = false;
    public function new(?_m:go.GoMap<go.AnyInterface, go.Ref<go._internal.sync.Sync_t_entry.T_entry>>, ?_amended:Bool) {
        if (_m != null) this._m = _m;
        if (_amended != null) this._amended = _amended;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_m", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_entrydott_entry.__type__godot_internaldotsyncdotSync_t_entrydotT_entry }) }) }, optional : false }, { name : "_amended", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_readOnly(_m, _amended);
    }
}
