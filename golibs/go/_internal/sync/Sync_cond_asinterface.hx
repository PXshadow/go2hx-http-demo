package go._internal.sync;
class Cond_asInterface {
    @:keep
    public dynamic function broadcast():Void @:_0 __self__.value.broadcast();
    @:keep
    public dynamic function signal():Void @:_0 __self__.value.signal();
    @:keep
    public dynamic function wait_():Void @:_0 __self__.value.wait_();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_condpointer.CondPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
