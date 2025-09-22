package go._internal.sync;
class T_poolDequeue_asInterface {
    @:keep
    public dynamic function _popTail():{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value._popTail();
    @:keep
    public dynamic function _popHead():{ var _0 : go.AnyInterface; var _1 : Bool; } return @:_0 __self__.value._popHead();
    @:keep
    public dynamic function _pushHead(_val:go.AnyInterface):Bool return @:_0 __self__.value._pushHead(_val);
    @:keep
    public dynamic function _pack(_head:go.GoUInt32, _tail:go.GoUInt32):go.GoUInt64 return @:_0 __self__.value._pack(_head, _tail);
    @:keep
    public dynamic function _unpack(_ptrs:go.GoUInt64):{ var _0 : go.GoUInt32; var _1 : go.GoUInt32; } return @:_0 __self__.value._unpack(_ptrs);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_t_pooldequeuepointer.T_poolDequeuePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
