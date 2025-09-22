package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_poolchainelt_static_extension.T_poolChainElt_static_extension) @:using(go._internal.sync.Sync_t_poolchainelt_static_extension.T_poolChainElt_static_extension) class T_poolChainElt {
    @:embedded
    public var _poolDequeue : go._internal.sync.Sync_t_pooldequeue.T_poolDequeue = ({} : go._internal.sync.Sync_t_pooldequeue.T_poolDequeue);
    public var _next : go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt> = (null : go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt>);
    public var _prev : go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt> = (null : go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt>);
    public function new(?_poolDequeue:go._internal.sync.Sync_t_pooldequeue.T_poolDequeue, ?_next:go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt>, ?_prev:go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt>) {
        if (_poolDequeue != null) this._poolDequeue = _poolDequeue;
        if (_next != null) this._next = _next;
        if (_prev != null) this._prev = _prev;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_poolDequeue", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_pooldequeuedott_pooldequeue.__type__godot_internaldotsyncdotSync_t_pooldequeuedotT_poolDequeue }, optional : false }, { name : "_next", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_poolchaineltdott_poolchainelt.__type__godot_internaldotsyncdotSync_t_poolchaineltdotT_poolChainElt }) }, optional : false }, { name : "_prev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_poolchaineltdott_poolchainelt.__type__godot_internaldotsyncdotSync_t_poolchaineltdotT_poolChainElt }) }, optional : false }])));
    public var _pack(get, never) : (go.GoUInt32, go.GoUInt32) -> go.GoUInt64;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__pack():(go.GoUInt32, go.GoUInt32) -> go.GoUInt64 return @:check32 this._poolDequeue._pack;
    public var _popHead(get, never) : () -> { var _0 : go.AnyInterface; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__popHead():() -> { var _0 : go.AnyInterface; var _1 : Bool; } return @:check32 this._poolDequeue._popHead;
    public var _popTail(get, never) : () -> { var _0 : go.AnyInterface; var _1 : Bool; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__popTail():() -> { var _0 : go.AnyInterface; var _1 : Bool; } return @:check32 this._poolDequeue._popTail;
    public var _pushHead(get, never) : go.AnyInterface -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__pushHead():go.AnyInterface -> Bool return @:check32 this._poolDequeue._pushHead;
    public var _unpack(get, never) : go.GoUInt64 -> { var _0 : go.GoUInt32; var _1 : go.GoUInt32; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__unpack():go.GoUInt64 -> { var _0 : go.GoUInt32; var _1 : go.GoUInt32; } return @:check32 this._poolDequeue._unpack;
    public function __copy__() {
        return new T_poolChainElt(_poolDequeue, _next, _prev);
    }
}
