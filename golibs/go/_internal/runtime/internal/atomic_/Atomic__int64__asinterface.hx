package go._internal.runtime.internal.atomic_;
class Int64__asInterface {
    @:keep
    public dynamic function add(_delta:go.GoInt64):go.GoInt64 return @:_0 __self__.value.add(_delta);
    @:keep
    public dynamic function swap(_new_:go.GoInt64):go.GoInt64 return @:_0 __self__.value.swap(_new_);
    @:keep
    public dynamic function compareAndSwap(_old:go.GoInt64, _new_:go.GoInt64):Bool return @:_0 __self__.value.compareAndSwap(_old, _new_);
    @:keep
    public dynamic function store(_value:go.GoInt64):Void @:_0 __self__.value.store(_value);
    @:keep
    public dynamic function load():go.GoInt64 return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.internal.atomic_.Atomic__int64_pointer.Int64_Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
