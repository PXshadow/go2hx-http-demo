package go._internal.internal.reflectlite;
class T_rtype_asInterface {
    @:keep
    public dynamic function comparable_():Bool return @:_0 __self__.value.comparable_();
    @:keep
    public dynamic function assignableTo(_u:go._internal.internal.reflectlite.Reflectlite_type_.Type_):Bool return @:_0 __self__.value.assignableTo(_u);
    @:keep
    public dynamic function implements_(_u:go._internal.internal.reflectlite.Reflectlite_type_.Type_):Bool return @:_0 __self__.value.implements_(_u);
    @:keep
    public dynamic function out(_i:go.GoInt):go._internal.internal.reflectlite.Reflectlite_type_.Type_ return @:_0 __self__.value.out(_i);
    @:keep
    public dynamic function numOut():go.GoInt return @:_0 __self__.value.numOut();
    @:keep
    public dynamic function numIn():go.GoInt return @:_0 __self__.value.numIn();
    @:keep
    public dynamic function numField():go.GoInt return @:_0 __self__.value.numField();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    @:keep
    public dynamic function key():go._internal.internal.reflectlite.Reflectlite_type_.Type_ return @:_0 __self__.value.key();
    @:keep
    public dynamic function in_(_i:go.GoInt):go._internal.internal.reflectlite.Reflectlite_type_.Type_ return @:_0 __self__.value.in_(_i);
    @:keep
    public dynamic function elem():go._internal.internal.reflectlite.Reflectlite_type_.Type_ return @:_0 __self__.value.elem();
    @:keep
    public dynamic function name():go.GoString return @:_0 __self__.value.name();
    @:keep
    public dynamic function pkgPath():go.GoString return @:_0 __self__.value.pkgPath();
    @:keep
    public dynamic function numMethod():go.GoInt return @:_0 __self__.value.numMethod();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function uncommon():go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:_0 __self__.value.uncommon();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function structType():go.Ref<go._internal.internal.abi.Abi_structtype.StructType> return @:_0 __self__.value.structType();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function size():go.GoUIntptr return @:_0 __self__.value.size();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function pointers():Bool return @:_0 __self__.value.pointers();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function mapType():go.Ref<go._internal.internal.abi.Abi_maptype.MapType> return @:_0 __self__.value.mapType();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function kind():go._internal.internal.abi.Abi_kind.Kind return @:_0 __self__.value.kind();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function isDirectIface():Bool return @:_0 __self__.value.isDirectIface();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function interfaceType():go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> return @:_0 __self__.value.interfaceType();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function ifaceIndir():Bool return @:_0 __self__.value.ifaceIndir();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function hasName():Bool return @:_0 __self__.value.hasName();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function gcSlice(_0:go.GoUIntptr, _1:go.GoUIntptr):go.Slice<go.GoUInt8> return @:_0 __self__.value.gcSlice(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function funcType():go.Ref<go._internal.internal.abi.Abi_functype.FuncType> return @:_0 __self__.value.funcType();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function fieldAlign():go.GoInt return @:_0 __self__.value.fieldAlign();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function exportedMethods():go.Slice<go._internal.internal.abi.Abi_method.Method> return @:_0 __self__.value.exportedMethods();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function common():go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:_0 __self__.value.common();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function chanDir():go._internal.internal.abi.Abi_chandir.ChanDir return @:_0 __self__.value.chanDir();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function arrayType():go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> return @:_0 __self__.value.arrayType();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function align():go.GoInt return @:_0 __self__.value.align();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.reflectlite.Reflectlite_t_rtypepointer.T_rtypePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
