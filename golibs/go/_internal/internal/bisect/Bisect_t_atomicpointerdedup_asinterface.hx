package go._internal.internal.bisect;
class T_atomicPointerDedup_asInterface {
    @:keep
    public dynamic function compareAndSwap(_old:go.Ref<go._internal.internal.bisect.Bisect_t_dedup.T_dedup>, _new_:go.Ref<go._internal.internal.bisect.Bisect_t_dedup.T_dedup>):Bool return @:_0 __self__.value.compareAndSwap(_old, _new_);
    @:keep
    public dynamic function load():go.Ref<go._internal.internal.bisect.Bisect_t_dedup.T_dedup> return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.bisect.Bisect_t_atomicpointerdeduppointer.T_atomicPointerDedupPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
