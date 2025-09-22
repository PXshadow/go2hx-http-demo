package go._internal.runtime.internal.atomic_;
class UnsafePointer_asInterface {
    @:keep
    public dynamic function compareAndSwap(_old:go._internal.unsafe.Unsafe.UnsafePointer, _new_:go._internal.unsafe.Unsafe.UnsafePointer):Bool return @:_0 __self__.value.compareAndSwap(_old, _new_);
    @:keep
    public dynamic function compareAndSwapNoWB(_old:go._internal.unsafe.Unsafe.UnsafePointer, _new_:go._internal.unsafe.Unsafe.UnsafePointer):Bool return @:_0 __self__.value.compareAndSwapNoWB(_old, _new_);
    @:keep
    public dynamic function store(_value:go._internal.unsafe.Unsafe.UnsafePointer):Void @:_0 __self__.value.store(_value);
    @:keep
    public dynamic function storeNoWB(_value:go._internal.unsafe.Unsafe.UnsafePointer):Void @:_0 __self__.value.storeNoWB(_value);
    @:keep
    public dynamic function load():go._internal.unsafe.Unsafe.UnsafePointer return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.internal.atomic_.Atomic__unsafepointerpointer.UnsafePointerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
