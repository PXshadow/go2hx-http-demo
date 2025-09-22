package go._internal.sync;
@:structInit @:using(go._internal.sync.Sync_t_poolchain_static_extension.T_poolChain_static_extension) @:using(go._internal.sync.Sync_t_poolchain_static_extension.T_poolChain_static_extension) class T_poolChain {
    public var _head : go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt> = (null : go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt>);
    public var _tail : go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt> = (null : go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt>);
    public function new(?_head:go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt>, ?_tail:go.Ref<go._internal.sync.Sync_t_poolchainelt.T_poolChainElt>) {
        if (_head != null) this._head = _head;
        if (_tail != null) this._tail = _tail;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_head", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_poolchaineltdott_poolchainelt.__type__godot_internaldotsyncdotSync_t_poolchaineltdotT_poolChainElt }) }, optional : false }, { name : "_tail", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_t_poolchaineltdott_poolchainelt.__type__godot_internaldotsyncdotSync_t_poolchaineltdotT_poolChainElt }) }, optional : false }])));
    public function __copy__() {
        return new T_poolChain(_head, _tail);
    }
}
