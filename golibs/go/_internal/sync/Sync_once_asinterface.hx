package go._internal.sync;
class Once_asInterface {
    @:keep
    public dynamic function _doSlow(_f:() -> Void):Void @:_0 __self__.value._doSlow(_f);
    @:keep
    public dynamic function do_(_f:() -> Void):Void @:_0 __self__.value.do_(_f);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_oncepointer.OncePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
