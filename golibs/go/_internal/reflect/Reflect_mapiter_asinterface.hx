package go._internal.reflect;
class MapIter_asInterface {
    @:keep
    public dynamic function reset(_v:go._internal.reflect.Reflect_value.Value):Void @:_0 __self__.value.reset(_v);
    @:keep
    public dynamic function next():Bool return @:_0 __self__.value.next();
    @:keep
    public dynamic function value():go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.value();
    @:keep
    public dynamic function key():go._internal.reflect.Reflect_value.Value return @:_0 __self__.value.key();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.reflect.Reflect_mapiterpointer.MapIterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
