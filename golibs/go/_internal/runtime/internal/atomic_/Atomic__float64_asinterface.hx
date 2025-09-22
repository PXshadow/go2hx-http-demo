package go._internal.runtime.internal.atomic_;
class Float64_asInterface {
    @:keep
    public dynamic function store(_value:go.GoFloat64):Void @:_0 __self__.value.store(_value);
    @:keep
    public dynamic function load():go.GoFloat64 return @:_0 __self__.value.load();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.runtime.internal.atomic_.Atomic__float64pointer.Float64Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
