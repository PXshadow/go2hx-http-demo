package go._internal.reflect;
class T_rtype_asInterface {
    @:keep
    public dynamic function comparable_():Bool return @:_0 __self__.value.comparable_();
    @:keep
    public dynamic function convertibleTo(_u:go._internal.reflect.Reflect_type_.Type_):Bool return @:_0 __self__.value.convertibleTo(_u);
    @:keep
    public dynamic function assignableTo(_u:go._internal.reflect.Reflect_type_.Type_):Bool return @:_0 __self__.value.assignableTo(_u);
    @:keep
    public dynamic function implements_(_u:go._internal.reflect.Reflect_type_.Type_):Bool return @:_0 __self__.value.implements_(_u);
    @:keep
    public dynamic function isVariadic():Bool return @:_0 __self__.value.isVariadic();
    @:keep
    public dynamic function out(_i:go.GoInt):go._internal.reflect.Reflect_type_.Type_ return @:_0 __self__.value.out(_i);
    @:keep
    public dynamic function numOut():go.GoInt return @:_0 __self__.value.numOut();
    @:keep
    public dynamic function numIn():go.GoInt return @:_0 __self__.value.numIn();
    @:keep
    public dynamic function in_(_i:go.GoInt):go._internal.reflect.Reflect_type_.Type_ return @:_0 __self__.value.in_(_i);
    @:keep
    public dynamic function numField():go.GoInt return @:_0 __self__.value.numField();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    @:keep
    public dynamic function key():go._internal.reflect.Reflect_type_.Type_ return @:_0 __self__.value.key();
    @:keep
    public dynamic function fieldByNameFunc(_match:go.GoString -> Bool):{ var _0 : go._internal.reflect.Reflect_structfield.StructField; var _1 : Bool; } return @:_0 __self__.value.fieldByNameFunc(_match);
    @:keep
    public dynamic function fieldByName(_name:go.GoString):{ var _0 : go._internal.reflect.Reflect_structfield.StructField; var _1 : Bool; } return @:_0 __self__.value.fieldByName(_name);
    @:keep
    public dynamic function fieldByIndex(_index:go.Slice<go.GoInt>):go._internal.reflect.Reflect_structfield.StructField return @:_0 __self__.value.fieldByIndex(_index);
    @:keep
    public dynamic function field(_i:go.GoInt):go._internal.reflect.Reflect_structfield.StructField return @:_0 __self__.value.field(_i);
    @:keep
    public dynamic function elem():go._internal.reflect.Reflect_type_.Type_ return @:_0 __self__.value.elem();
    @:keep
    public dynamic function chanDir():go._internal.reflect.Reflect_chandir.ChanDir return @:_0 __self__.value.chanDir();
    @:keep
    public dynamic function name():go.GoString return @:_0 __self__.value.name();
    @:keep
    public dynamic function pkgPath():go.GoString return @:_0 __self__.value.pkgPath();
    @:keep
    public dynamic function methodByName(_name:go.GoString):{ var _0 : go._internal.reflect.Reflect_method.Method; var _1 : Bool; } return @:_0 __self__.value.methodByName(_name);
    @:keep
    public dynamic function method(_i:go.GoInt):go._internal.reflect.Reflect_method.Method return @:_0 __self__.value.method(_i);
    @:keep
    public dynamic function numMethod():go.GoInt return @:_0 __self__.value.numMethod();
    @:keep
    public dynamic function kind():go._internal.reflect.Reflect_kind.Kind return @:_0 __self__.value.kind();
    @:keep
    public dynamic function fieldAlign():go.GoInt return @:_0 __self__.value.fieldAlign();
    @:keep
    public dynamic function align():go.GoInt return @:_0 __self__.value.align();
    @:keep
    public dynamic function bits():go.GoInt return @:_0 __self__.value.bits();
    @:keep
    public dynamic function size():go.GoUIntptr return @:_0 __self__.value.size();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.reflect.Reflect_t_rtypepointer.T_rtypePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
