package go._internal.sync;
class Mutex_asInterface {
    @:keep
    public dynamic function _unlockSlow(_new_:go.GoInt32):Void @:_0 __self__.value._unlockSlow(_new_);
    @:keep
    public dynamic function unlock():Void @:_0 __self__.value.unlock();
    @:keep
    public dynamic function _lockSlow():Void @:_0 __self__.value._lockSlow();
    @:keep
    public dynamic function tryLock():Bool return @:_0 __self__.value.tryLock();
    @:keep
    public dynamic function lock():Void @:_0 __self__.value.lock();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.Sync_mutexpointer.MutexPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
