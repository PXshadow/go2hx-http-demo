package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
class Type__asInterface {
    @:keep
    public dynamic function key():go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:_0 __self__.value.key();
    @:keep
    public dynamic function numMethod():go.GoInt return @:_0 __self__.value.numMethod();
    @:keep
    public dynamic function exportedMethods():go.Slice<go._internal.internal.abi.Abi_method.Method> return @:_0 __self__.value.exportedMethods();
    @:keep
    public dynamic function fieldAlign():go.GoInt return @:_0 __self__.value.fieldAlign();
    @:keep
    public dynamic function align():go.GoInt return @:_0 __self__.value.align();
    @:keep
    public dynamic function size():go.GoUIntptr return @:_0 __self__.value.size();
    @:keep
    public dynamic function interfaceType():go.Ref<go._internal.internal.abi.Abi_interfacetype.InterfaceType> return @:_0 __self__.value.interfaceType();
    @:keep
    public dynamic function funcType():go.Ref<go._internal.internal.abi.Abi_functype.FuncType> return @:_0 __self__.value.funcType();
    @:keep
    public dynamic function arrayType():go.Ref<go._internal.internal.abi.Abi_arraytype.ArrayType> return @:_0 __self__.value.arrayType();
    @:keep
    public dynamic function mapType():go.Ref<go._internal.internal.abi.Abi_maptype.MapType> return @:_0 __self__.value.mapType();
    @:keep
    public dynamic function structType():go.Ref<go._internal.internal.abi.Abi_structtype.StructType> return @:_0 __self__.value.structType();
    @:keep
    public dynamic function elem():go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:_0 __self__.value.elem();
    @:keep
    public dynamic function uncommon():go.Ref<go._internal.internal.abi.Abi_uncommontype.UncommonType> return @:_0 __self__.value.uncommon();
    @:keep
    public dynamic function chanDir():go._internal.internal.abi.Abi_chandir.ChanDir return @:_0 __self__.value.chanDir();
    @:keep
    public dynamic function common():go.Ref<go._internal.internal.abi.Abi_type_.Type_> return @:_0 __self__.value.common();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    @:keep
    public dynamic function gcSlice(_begin:go.GoUIntptr, _end:go.GoUIntptr):go.Slice<go.GoUInt8> return @:_0 __self__.value.gcSlice(_begin, _end);
    @:keep
    public dynamic function isDirectIface():Bool return @:_0 __self__.value.isDirectIface();
    @:keep
    public dynamic function ifaceIndir():Bool return @:_0 __self__.value.ifaceIndir();
    @:keep
    public dynamic function pointers():Bool return @:_0 __self__.value.pointers();
    @:keep
    public dynamic function hasName():Bool return @:_0 __self__.value.hasName();
    @:keep
    public dynamic function kind():go._internal.internal.abi.Abi_kind.Kind return @:_0 __self__.value.kind();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.abi.Abi_type_pointer.Type_Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
