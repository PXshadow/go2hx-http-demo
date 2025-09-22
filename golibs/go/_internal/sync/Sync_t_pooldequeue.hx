package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_pooldequeue_static_extension.T_poolDequeue_static_extension) @:using(go._internal.sync.Sync_t_pooldequeue_static_extension.T_poolDequeue_static_extension) class T_poolDequeue {
    public var _headTail : go.GoUInt64 = 0;
    public var _vals : go.Slice<go._internal.sync.Sync_t_eface.T_eface> = (null : go.Slice<go._internal.sync.Sync_t_eface.T_eface>);
    public function new(?_headTail:go.GoUInt64, ?_vals:go.Slice<go._internal.sync.Sync_t_eface.T_eface>) {
        if (_headTail != null) this._headTail = _headTail;
        if (_vals != null) this._vals = _vals;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_headTail", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint64_kind) }, optional : false }, { name : "_vals", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_efacedott_eface.__type__godot_internaldotsyncdotSync_t_efacedotT_eface }) }, optional : false }])));
    public function __copy__() {
        return new T_poolDequeue(_headTail, _vals);
    }
}
