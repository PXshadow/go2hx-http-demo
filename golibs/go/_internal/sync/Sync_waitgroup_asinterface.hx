package go._internal.sync;
class WaitGroup_asInterface {
    @:keep
    public dynamic function wait_():Void @:_0 __self__.value.wait_();
    @:keep
    public dynamic function done():Void @:_0 __self__.value.done();
    @:keep
    public dynamic function add(_delta:go.GoInt):Void @:_0 __self__.value.add(_delta);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_waitgrouppointer.WaitGroupPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
