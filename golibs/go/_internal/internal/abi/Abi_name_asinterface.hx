package go._internal.internal.abi;
import go._internal.unsafe.Unsafe;
class Name_asInterface {
    @:keep
    public dynamic function tag():go.GoString return @:_0 __self__.value.tag();
    @:keep
    public dynamic function name():go.GoString return @:_0 __self__.value.name();
    @:keep
    public dynamic function isBlank():Bool return @:_0 __self__.value.isBlank();
    @:keep
    public dynamic function readVarint(_off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; } return @:_0 __self__.value.readVarint(_off);
    @:keep
    public dynamic function isEmbedded():Bool return @:_0 __self__.value.isEmbedded();
    @:keep
    public dynamic function hasTag():Bool return @:_0 __self__.value.hasTag();
    @:keep
    public dynamic function isExported():Bool return @:_0 __self__.value.isExported();
    @:keep
    public dynamic function data(_off:go.GoInt):go.Pointer<go.GoUInt8> return @:_0 __self__.value.data(_off);
    @:keep
    public dynamic function dataChecked(_off:go.GoInt, _whySafe:go.GoString):go.Pointer<go.GoUInt8> return @:_0 __self__.value.dataChecked(_off, _whySafe);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.internal.abi.Abi_namepointer.NamePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
