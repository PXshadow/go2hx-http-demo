package go._internal.sync;
class Pool_asInterface {
    @:keep
    public dynamic function _pinSlow():{ var _0 : go.Ref<go._internal.sync.Sync_t_poollocal.T_poolLocal>; var _1 : go.GoInt; } return @:_0 __self__.value._pinSlow();
    @:keep
    public dynamic function _pin():{ var _0 : go.Ref<go._internal.sync.Sync_t_poollocal.T_poolLocal>; var _1 : go.GoInt; } return @:_0 __self__.value._pin();
    @:keep
    public dynamic function _getSlow(_pid:go.GoInt):go.AnyInterface return @:_0 __self__.value._getSlow(_pid);
    @:keep
    public dynamic function get():go.AnyInterface return @:_0 __self__.value.get();
    @:keep
    public dynamic function put(_x:go.AnyInterface):Void @:_0 __self__.value.put(_x);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_poolpointer.PoolPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
