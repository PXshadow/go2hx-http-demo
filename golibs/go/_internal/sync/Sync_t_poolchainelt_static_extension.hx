package go._internal.sync;
@:keep @:allow(go._internal.sync.Sync.T_poolChainElt_asInterface) class T_poolChainElt_static_extension {
    @:embedded
    @:embeddededffieldsffun
    public static function _unpack( __self__:go._internal.sync.Sync_t_poolchainelt.T_poolChainElt, _0:go.GoUInt64):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } return @:_5 __self__._unpack(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _pushHead( __self__:go._internal.sync.Sync_t_poolchainelt.T_poolChainElt, _0:go.AnyInterface):Bool return @:_5 __self__._pushHead(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function _popTail( __self__:go._internal.sync.Sync_t_poolchainelt.T_poolChainElt):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_5 __self__._popTail();
    @:embedded
    @:embeddededffieldsffun
    public static function _popHead( __self__:go._internal.sync.Sync_t_poolchainelt.T_poolChainElt):{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_5 __self__._popHead();
    @:embedded
    @:embeddededffieldsffun
    public static function _pack( __self__:go._internal.sync.Sync_t_poolchainelt.T_poolChainElt, _0:go.GoUInt32, _1:go.GoUInt32):go.GoUInt64 return @:_5 __self__._pack(_0, _1);
}
