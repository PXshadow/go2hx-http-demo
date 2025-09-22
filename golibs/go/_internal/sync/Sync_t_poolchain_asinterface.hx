package go._internal.sync;
class T_poolChain_asInterface {
    @:keep
    public dynamic function _popTail():{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value._popTail();
    @:keep
    public dynamic function _popHead():{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value._popHead();
    @:keep
    public dynamic function _pushHead(_val:go.AnyInterface):Void @:_0 __self__.value._pushHead(_val);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_t_poolchainpointer.T_poolChainPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
