package go._internal.sync;
class T_poolChainElt_asInterface {
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _unpack(_0:go.GoUInt64):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } return @:_0 __self__.value._unpack(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _pushHead(_0:go.AnyInterface):Bool return @:_0 __self__.value._pushHead(_0);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _popTail():{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value._popTail();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _popHead():{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value._popHead();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function _pack(_0:go.GoUInt32, _1:go.GoUInt32):go.GoUInt64 return @:_0 __self__.value._pack(_0, _1);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_t_poolchaineltpointer.T_poolChainEltPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
