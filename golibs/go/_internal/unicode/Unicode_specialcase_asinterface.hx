package go._internal.unicode;
class SpecialCase_asInterface {
    @:keep
    public dynamic function toLower(_r:go.GoInt32):go.GoInt32 return @:_0 __self__.value.toLower(_r);
    @:keep
    public dynamic function toTitle(_r:go.GoInt32):go.GoInt32 return @:_0 __self__.value.toTitle(_r);
    @:keep
    public dynamic function toUpper(_r:go.GoInt32):go.GoInt32 return @:_0 __self__.value.toUpper(_r);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.unicode.Unicode_specialcasepointer.SpecialCasePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
