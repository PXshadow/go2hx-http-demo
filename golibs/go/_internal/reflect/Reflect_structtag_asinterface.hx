package go._internal.reflect;
class StructTag_asInterface {
    @:keep
    public dynamic function lookup(_key:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } return @:_0 __self__.value.lookup(_key);
    @:keep
    public dynamic function get(_key:go.GoString):go.GoString return @:_0 __self__.value.get(_key);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.reflect.Reflect_structtagpointer.StructTagPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
