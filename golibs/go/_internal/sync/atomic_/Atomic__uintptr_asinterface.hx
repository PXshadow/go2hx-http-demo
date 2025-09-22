package go._internal.sync.atomic_;
class Uintptr_asInterface {
    @:keep
    public dynamic function add(_delta:go.GoUIntptr):go.GoUIntptr return @:_0 __self__.value.add(_delta);
    @:keep
    public dynamic function compareAndSwap(_old:go.GoUIntptr, _new_:go.GoUIntptr):Bool return @:_0 __self__.value.compareAndSwap(_old, _new_);
    @:keep
    public dynamic function swap(_new_:go.GoUIntptr):go.GoUIntptr return @:_0 __self__.value.swap(_new_);
    @:keep
    public dynamic function store(_val:go.GoUIntptr):Void @:_0 __self__.value.store(_val);
    @:keep
    public dynamic function load():go.GoUIntptr return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.sync.atomic_.Atomic__uintptrpointer.UintptrPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
