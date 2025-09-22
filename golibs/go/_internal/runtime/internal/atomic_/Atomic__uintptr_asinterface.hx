package go._internal.runtime.internal.atomic_;
class Uintptr_asInterface {
    @:keep
    public dynamic function add(_delta:go.GoUIntptr):go.GoUIntptr return @:_0 __self__.value.add(_delta);
    @:keep
    public dynamic function swap(_value:go.GoUIntptr):go.GoUIntptr return @:_0 __self__.value.swap(_value);
    @:keep
    public dynamic function compareAndSwap(_old:go.GoUIntptr, _new_:go.GoUIntptr):Bool return @:_0 __self__.value.compareAndSwap(_old, _new_);
    @:keep
    public dynamic function storeRelease(_value:go.GoUIntptr):Void @:_0 __self__.value.storeRelease(_value);
    @:keep
    public dynamic function store(_value:go.GoUIntptr):Void @:_0 __self__.value.store(_value);
    @:keep
    public dynamic function loadAcquire():go.GoUIntptr return @:_0 __self__.value.loadAcquire();
    @:keep
    public dynamic function load():go.GoUIntptr return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.internal.atomic_.Atomic__uintptrpointer.UintptrPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
