package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
class Offset_asInterface {
    @:keep
    public dynamic function plusUncommon():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.plusUncommon();
    @:keep
    public dynamic function offset():go.GoUInt64 return @:_0 __self__.value.offset();
    @:keep
    public dynamic function interface_():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.interface_();
    @:keep
    public dynamic function string():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.string();
    @:keep
    public dynamic function slice():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.slice();
    @:keep
    public dynamic function p():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.p();
    @:keep
    public dynamic function d64():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.d64();
    @:keep
    public dynamic function d32():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.d32();
    @:keep
    public dynamic function d16():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.d16();
    @:keep
    public dynamic function d8():go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.d8();
    @:keep
    public dynamic function _plus(_x:go.GoUInt64):go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value._plus(_x);
    @:keep
    public dynamic function align(_a:go.GoUInt8):go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value.align(_a);
    @:keep
    public dynamic function _align_(_a:go.GoUInt8):go._internal.internal.abi.Abi_offset.Offset return @:_0 __self__.value._align_(_a);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.abi.Abi_offsetpointer.OffsetPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
